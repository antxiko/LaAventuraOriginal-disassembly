#!/usr/bin/env python3
"""La pantalla de carga, los titulos y el dibujo de cada localidad, pintados por el propio juego (tools/partida.py): se escribe la localidad en su marca y
se le manda describirla. Uso: imagenes.py carpeta"""
import os
import sys

import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import modulos  # noqa: E402
import pantalla  # noqa: E402
import partida as P  # noqa: E402

ALTO = 112                                                       # las 14 filas de arriba son del dibujo; lo demas, del texto
CLAVE = "TIMACUS"
# los sitios por los que se anda; los otros numeros no se pisan, o son el titulo, las muertes y los finales
SITIOS = {"a": [*range(3, 27), 28], "b": [3, 4, 5, *range(7, 13), *range(14, 26), 38, 39, 40, 41, 49, 50, 51, 53, 54, 55, 56, 60, *range(64, 69), 70, *range(72, 79), 84, 88, 89, 90, 91]}

# los demas dibujos: numero, como se llama y, si es un trozo, donde empieza
SUELTOS = {"a": {29: ("muerte", None), 47: ("reja_sin_candado", None), 48: ("reja_abierta", None)},
           "b": {43: ("maluva", None), 82: ("dragon", None), 101: ("escondido", (140, 64)), 106: ("salida", None)}}


def empieza(cara):
    j = P.Juego(cara)
    if cara == "b":
        j.orden(CLAVE)
    return j


def sacar(j, m, n):
    """Las 14 filas de arriba en la localidad n, con lo que pinta el proceso 1."""
    g = j.g
    g.vuelve(m)
    for v in (0, 0x2000):                                        # sin el dibujo de antes: algunos no llegan a los lados
        g.vram[v:v + ALTO * 32] = bytes(ALTO * 32)
    j.pon_objeto(0, 254)                                         # con la linterna encendida
    j.a(n)
    j.hasta_linea(para=(0xB19C,))                                # detras del proceso 1
    return g.indices()[:ALTO].copy()


def suelto(j, m, n, desde=None):
    """El dibujo n, pintado con la rutina de la orden PICTURE. desde=(x, y): si es un trozo de los que se llaman desde otro, el punto donde empieza."""
    g = j.g
    g.vuelve(m)
    for v in (0, 0x2000):
        g.vram[v:v + ALTO * 32] = bytes(ALTO * 32)
    if desde:                                                    # el dibujo 100 esta vacio: se hace que lleve hasta alli y llame al n
        t, sitio = g.w(0xAFF1) + 200, g.w(0xAFEF)
        g.pon(t, [sitio & 255, sitio >> 8])
        g.pon(sitio, [0, *desde, 3, n, 7])
        g.pon(g.w(0xAFF3) + 600, [128, 224, 0, 0, 14, 42])
        n = 100
    z = g.z
    z.sp = g.w(0xCFB5)
    z.ix = P.MARCAS
    g.mem[P.MARCAS - 4] |= 0x80
    g.llama(0xC95F, de=n)                                       # pinta_dibujo
    return g.indices()[:ALTO].copy()


def dibujito(cara, n):
    """El dibujo que va detras del nombre del objeto n: dos o tres letras de la mitad alta de la letra, de 6 por 8 puntos cada una."""
    d = P.base(cara)
    t, le = d.tabla("t_objetos", d.n_obj)[n].split("{14}\x7f")[1].split("{15}")[0], d.w(0xAFF7)
    o = np.ones((10, 6 * len(t) + 2), np.uint8)
    for k, c in enumerate(t):
        for y in range(8):
            for x in range(6):
                if d.m[le + 8 * (ord(c) + 128) + y] & 0x80 >> x:
                    o[y + 1, 6 * k + x + 1] = 15
    return o


def guarda(i, f, escala=2):
    pantalla.a_imagen(i, escala).save(f)


def main(d):
    os.makedirs(d, exist_ok=True)
    for c in "ab":
        j = P.Juego(c, titulo=2 if c == "a" else 0)
        guarda(j.g.indices(), os.path.join(d, "titulo_%s.png" % c))
        if c == "a":
            b = modulos.crudo("portada")
            z = b[0xA000 - 0x9E98:0xB800 - 0x9E98]
            at, tab = b[0xB800 - 0x9E98:0xBB00 - 0x9E98], b[0x9F80 - 0x9E98:0xA000 - 0x9E98]
            o = np.zeros((192, 256), np.uint8)
            for y in range(192):
                for x in range(32):
                    p = z[(y & 0xC0) << 5 | (y & 7) << 8 | (y & 0x38) << 2 | x]
                    k = tab[at[(y >> 3) * 32 + x] & 0x7F]
                    for q in range(8):
                        o[y, 8 * x + q] = k >> 4 if p & 0x80 >> q else k & 15
            guarda(np.where(o == 0, 1, o), os.path.join(d, "carga.png"))
        j = empieza(c)
        m = j.g.guarda()
        for n in SITIOS[c]:
            i = sacar(j, m, n)
            guarda(i, os.path.join(d, "loc_%s_%02d.png" % (c, n)))
        for n, (f, desde) in SUELTOS[c].items():
            guarda(suelto(j, m, n, desde), os.path.join(d, f + ".png"))
        for n in range(P.base(c).n_obj) if c == "b" else (8,):   # los ocho primeros son los mismos
            guarda(dibujito(c, n), os.path.join(d, "obj_%s_%02d.png" % (c, n)), 4)
    print(len(os.listdir(d)), "imagenes en", d)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes")
