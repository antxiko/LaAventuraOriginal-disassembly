"""El juego ejecutado (tools/maquina.py), comparado con lo que dicen los listados. Hace falta la BIOS de un MSX1."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import imagenes  # noqa: E402
import mapa  # noqa: E402
import modulos  # noqa: E402
import solucion  # noqa: E402
from maquina import Maquina  # noqa: E402
from partida import OBJETOS, Juego  # noqa: E402


class Carga(unittest.TestCase):
    def test_las_dos_cintas(self):
        """RUN"CAS:" deja en la memoria la base de datos, los dibujos y el interprete de los listados."""
        for c in "ab":
            g = Maquina().carga(c)
            for m in ("aventura_" + c, "dibujos_" + c):
                o = modulos.org(m)
                self.assertEqual(bytes(g.mem[o:o + modulos.tam(m)]), modulos.crudo(m), m)
            i = bytearray(modulos.crudo("interprete"))
            if c == "b":
                a, _x, v = modulos.DISTINTOS["17_A4"][0]
                i[a] = v
            self.assertEqual(bytes(g.mem[0xB00A:0xB000 + len(i)]), bytes(i[10:]))


class Solucion(unittest.TestCase):
    def test_primera_parte(self):
        """Se acaba, y con la linterna encendida y la botella llena la clave es TIMACUS."""
        _j, r = solucion.juega("a")
        self.assertEqual((r[-1][1], len(r) - 1), (30, len(solucion.ordenes("a"))))
        self.assertIn("CLAVE DE ACCESO: TIMACUS", r[-1][2])

    def test_segunda_parte(self):
        """Con la tabla de procesos entera, se acaba con los catorce tesoros."""
        _j, r = solucion.juega("b")
        self.assertIn("MAESTRO AVENTURERO", r[-1][2])
        self.assertIn("SON TUYOS", [t for o, _l, t in r if o == "DEJAR ESMERALDA"][0])


class Claves(unittest.TestCase):
    def test_las_cuatro(self):
        """La linterna y la botella que se llevan al entrar deciden la clave, y la clave las devuelve igual."""
        for clave, tiene in (("TIMACUS", (0, 5)), ("WHALKIRA", (2, 4)), ("BATRACCIO", (2, 5)), ("GUACHARO", (0, 4))):
            j = Juego("a")
            for o in (1, 3, 6, *tiene):
                j.pon_objeto(o, 254)
            j.pon_marca(14, 3), j.pon_marca(11, 255), j.pon_marca(38, 26)
            self.assertIn("CLAVE DE ACCESO: " + clave, j.orden("ENTRAR"))
            j = Juego("b")
            j.orden(clave)
            self.assertEqual((j.marca(38), [o for o in (0, 2, 4, 5) if j.g.mem[OBJETOS + o] == 254]), (3, sorted(tiene)))

    def test_otra_clave(self):
        j = Juego("b")
        self.assertIn("No te equivoques", j.orden("NADAR"))
        self.assertNotEqual(j.marca(38), 3)


class LaTablaCortada(unittest.TestCase):
    """Lo que pasa con la cinta tal cual, haya lo que haya en los bytes de la tabla de procesos que no llegan."""

    def test_salidas(self):
        for v in (0, 0xFF):
            self.assertIn("No hay ninguna salida", Juego("a", entera=False, sucia=v).orden("SALIDAS"))
        self.assertIn("Norte, Sur, Este y Entrar", Juego("a").orden("SALIDAS"))

    def test_dar(self):
        """El troll no coge el tesoro, y no se pasa el puente."""
        for entera, v, sitio in ((False, 0, 74), (False, 0xFF, 74), (True, 0, 75)):
            j = Juego("b", entera=entera, sucia=v)
            j.orden("TIMACUS")
            j.pon_objeto(17, 254), j.pon_marca(38, 74)
            self.assertEqual("Pasa aventurero cobardica" in j.orden("DAR DIAMANTE AL TROLL"), entera)
            j.orden("CRUZAR PUENTE")
            self.assertEqual(j.marca(38), sitio)


class Mapa(unittest.TestCase):
    def test_los_textos_son_los_del_juego(self):
        for c in "ab":
            j = imagenes.empieza(c)
            m = j.g.guarda()
            for s in mapa.sitios(c):
                j.g.vuelve(m)
                j.pon_objeto(0, 254)
                j.a(s["n"])
                j.hasta_linea()
                self.assertTrue("".join(j.texto.split()).startswith("".join(s["texto_es"].split())), (c, s["n"]))


class Secretos(unittest.TestCase):
    def test_ad(self):
        for c in "ab":
            self.assertIn("Tim Gilberts (some bugs)", imagenes.empieza(c).orden("AD"))

    def test_el_dibujo_que_no_sale(self):
        """El 101 de la segunda parte pinta algo, y ningun dibujo ni ninguna orden lo pide."""
        j = imagenes.empieza("b")
        self.assertGreater((imagenes.suelto(j, j.g.guarda(), 101, (140, 64)) > 1).sum(), 300)


if __name__ == "__main__":
    unittest.main()
