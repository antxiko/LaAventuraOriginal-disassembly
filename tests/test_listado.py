"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import glob
import hashlib
import json
import os
import re
import shutil
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import aventura as A  # noqa: E402
import mapa  # noqa: E402
import modulos  # noqa: E402
import monta_cintas  # noqa: E402

BD = {c: A.Daad(A.memoria([(modulos.crudo("aventura_" + c), 0x100), (modulos.crudo("dibujos_" + c), modulos.org("dibujos_" + c))]), {"corrige": modulos.PERDIDOS[c]}) for c in "ab"}


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_las_cintas_se_montan(self):
        """Con los once trozos salen las dos cintas. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in modulos.MODULOS:
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(modulos.crudo(m))
            for c, h in monta_cintas.sumas().items():
                self.assertEqual(hashlib.sha256(monta_cintas.monta(c, d)).hexdigest(), h)
        finally:
            shutil.rmtree(d)

    def test_casi_el_mismo_interprete(self):
        """La pantalla de carga y el buscador de RAM son iguales en las dos caras; el interprete, menos un byte."""
        for fa, fb in (("13_a0", "09_a0"), ("15_a1", "11_a1")):
            self.assertEqual(modulos.cuerpo("a", fa), modulos.cuerpo("b", fb))
        x, y = modulos.cuerpo("a", "21_A4"), modulos.cuerpo("b", "17_A4")
        self.assertEqual([(k, p, q) for k, (p, q) in enumerate(zip(x, y)) if p != q], modulos.DISTINTOS["17_A4"])

    def test_la_tabla_cortada(self):
        """El traslado copia uno y cuatro bytes menos de los que ocupa la tabla de procesos."""
        for c, faltan in (("a", 1), ("b", 4)):
            d = BD[c]
            self.assertEqual(d.p["procesos"] + 2 * d.n_pro - (0x100 + modulos.tam("aventura_" + c)), faltan)
            self.assertEqual(d.p["fin"], d.p["procesos"] + 2 * d.n_pro)
        self.assertEqual([x["que"][0][0] for x in BD["b"].ordenes() if x["tabla"] == 20][:2], ["AT", "AT"])


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m in modulos.CODIGO:
            org, hecho = modulos.org(m), bytearray(modulos.tam(m))
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[a - org:b - org] = b"\1" * (b - a)
            self.assertEqual(hecho.count(0), 0, m)

    def test_los_datos_con_nombre(self):
        """En la base de datos no queda ni un byte sin saber que es; en los dibujos, cinco sueltos."""
        for c in "ab":
            self.assertNotIn("DATA_resto", lee("src", "aventura_%s.asm" % c))
            self.assertEqual(len(re.findall("DATA_resto", lee("src", "dibujos_%s.asm" % c))), 3)

    def test_rutinas_con_nombre(self):
        for m in modulos.CODIGO:
            self.assertEqual(re.findall(r"\tcall (L_[0-9A-Fa-f]{4})", lee("src", m + ".asm")), [], m)

    def test_comentarios(self):
        t = lee("src", "interprete.asm")
        n = [x for x in t.splitlines() if re.match(r"^\t.*;[0-9a-f]{4}", x)]
        self.assertGreater(len(n), 3700)
        self.assertGreater(sum(x.count(";") > 1 for x in n) / len(n), 0.38)

    def test_segunda_linea(self):
        for m in modulos.MODULOS:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; LA AVENTURA ORIGINAL - MSX \(Dinamic\) - ")


class Aventura(unittest.TestCase):
    def test_cifras(self):
        self.assertEqual([(d.n_loc, d.n_obj, d.n_men, d.n_sis, d.n_pro) for d in BD.values()], [(49, 9, 140, 63, 17), (109, 30, 163, 63, 21)])
        self.assertEqual([len(d.vocabulario()) for d in BD.values()], [236, 251])
        for d in BD.values():
            d.ordenes()
            self.assertEqual(d.mal, [])

    def test_las_claves(self):
        """Las cuatro que da la primera parte son las cuatro que entiende la segunda."""
        t = BD["a"].tabla("t_mensajes", BD["a"].n_men)
        da = {t[n].split("{14}")[1].split("{15}")[0][:5] for n in (48, 49, 50, 51)}
        v = {w for w, n, c in BD["b"].vocabulario() if c == "verbo" and 41 <= n <= 44}
        self.assertEqual(da - v, set())

    def test_los_catorce_tesoros(self):
        """Del 16 al 29: en la segunda parte la fila que da el final los cuenta en el recolector."""
        f = [x["que"] for x in BD["b"].ordenes() if ("EQ", [121, 14]) in x["que"]]
        self.assertEqual(len(f), 1)
        self.assertIn(("GT", [51, 15]), f[0])
        self.assertEqual(BD["b"].n_obj - 16, 14)

    def test_los_dibujos(self):
        self.assertEqual([len(d.dibujos()) for d in BD.values()], [49, 108])


class Mapa(unittest.TestCase):
    def test_estan_todas(self):
        """En el mapa estan todas las localidades que tienen texto, menos la de la muerte."""
        for c, sobra in (("a", set()), ("b", {92})):
            t = BD[c].tabla("t_localidades", BD[c].n_loc)
            self.assertEqual({n for n in t if t[n].strip()} - sobra - {s["n"] for s in mapa.sitios(c)}, set())

    def test_todo_traducido_y_con_pantalla(self):
        for c in "ab":
            for s in mapa.sitios(c):
                self.assertTrue(s["texto_en"] and s["nombre_en"], (c, s["n"]))
                self.assertTrue(os.path.exists(os.path.join(RAIZ, "docs", "imagenes", "loc_%s_%02d.png" % (c, s["n"]))), (c, s["n"]))

    def test_las_salidas(self):
        """Las salidas del mapa llevan a localidades que estan en el."""
        for c in "ab":
            ns = {s["n"] for s in mapa.sitios(c)}
            self.assertTrue(all(x["a"] in ns for s in mapa.sitios(c) for x in s["salidas"]))


class Entrega(unittest.TestCase):
    def test_sin_restos_de_otros_juegos(self):
        malo = re.compile("phoenix|west ?bank|buggy|quijote|hardest|jabato|fideo|\\bconsol(a|e)\\b", re.I)
        for f in glob.glob(os.path.join(RAIZ, "tools", "*.py")) + glob.glob(os.path.join(RAIZ, "tools", "*.c")) + glob.glob(os.path.join(RAIZ, "src", "*")) + \
                [os.path.join(RAIZ, "Makefile")]:
            with open(f, encoding="utf-8") as h:
                self.assertIsNone(malo.search(h.read()), f)


if __name__ == "__main__":
    unittest.main()
