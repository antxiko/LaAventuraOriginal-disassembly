#!/usr/bin/env python3
"""Que trozo de la cinta es cada listado, y donde se ejecuta o se usa.

Cada cara son cinco ficheros BIN. Los de la base de datos y los dibujos llevan detras el programa que los pone en su sitio, que el cargador arranca con USR.
El interprete se carga donde se usa, y es el mismo en las dos caras menos un byte (DISTINTOS).
"""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
# listado: (cara, fichero, desde, cuantos bytes, direccion donde se usa, que es)
MODULOS = {
    "portada": ("a", "13_a0", 0, 7272, 0x9E98, "la pantalla de carga y el programa que la ensena"),
    "ranuras": ("a", "15_a1", 0, 160, 0x9000, "busca donde esta la RAM"),
    "interprete": ("a", "21_A4", 0, 8386, 0xB000, "el interprete DAAD"),
    "aventura_a": ("a", "17_a2", 0, 0x368D, 0x0100, "la base de datos de la primera parte"),
    "aventura_b": ("b", "13_a2", 0, 0x4E83, 0x0100, "la base de datos de la segunda parte"),
    "dibujos_a": ("a", "19_A3", 0, 0x4D66, 0x629A, "los dibujos de la primera parte"),
    "dibujos_b": ("b", "15_A3", 0, 0x431D, 0x6CE3, "los dibujos de la segunda parte"),
    "sube_datos_a": ("a", "17_a2", 0x368D, 32, 0xB88D, "lleva la base de datos a su sitio (primera parte)"),
    "sube_datos_b": ("b", "13_a2", 0x4E83, 32, 0xD083, "lleva la base de datos a su sitio (segunda parte)"),
    "sube_dibujos_a": ("a", "19_A3", 0x4D66, 32, 0xCD66, "lleva los dibujos a su sitio (primera parte)"),
    "sube_dibujos_b": ("b", "15_A3", 0x431D, 32, 0xC31D, "lleva los dibujos a su sitio (segunda parte)"),
}
CODIGO = [m for m in MODULOS if m.split("_")[0] not in ("aventura", "dibujos")]
DATOS = [m for m in MODULOS if m not in CODIGO]
# cada fichero de cada cara, con los listados que lo hacen
FICHEROS = {
    "a": [("13_a0", ["portada"]), ("15_a1", ["ranuras"]), ("17_a2", ["aventura_a", "sube_datos_a"]), ("19_A3", ["dibujos_a", "sube_dibujos_a"]), ("21_A4", ["interprete"])],
    "b": [("09_a0", ["portada"]), ("11_a1", ["ranuras"]), ("13_a2", ["aventura_b", "sube_datos_b"]), ("15_A3", ["dibujos_b", "sube_dibujos_b"]), ("17_A4", ["interprete"])]}
# lo que no llega a su sitio porque el traslado copia de menos: {proceso: donde esta de verdad}
PERDIDOS = {"a": {16: 0x3762}, "b": {19: 0x4E99, 20: 0x4F2B}}
# (posicion, lo que hay en la cara A, lo que hay en la B)
DISTINTOS = {"17_A4": [(0x115D, 0xE0, 0xE1)]}


def lee(*p):
    with open(os.path.join(*p), "rb") as f:
        return f.read()


def cuerpo(cara, f):
    return lee(W, "cinta_" + cara, f + ".bin")[6:]


def crudo(m):
    c, f, d, n, _o, _q = MODULOS[m]
    if isinstance(f, tuple):
        return b"".join(cuerpo(c, x)[d:d + k] for x, k in zip(f, n))
    return cuerpo(c, f)[d:d + n]


def org(m):
    return MODULOS[m][4]


def tam(m):
    n = MODULOS[m][3]
    return sum(n) if isinstance(n, tuple) else n


if __name__ == "__main__":
    import sys
    if sys.argv[1] == "prepara":
        for m in MODULOS:
            b = crudo(m)
            assert len(b) == tam(m), (m, len(b), tam(m))
            with open(os.path.join(W, m + ".raw"), "wb") as f:
                f.write(b)
    elif sys.argv[1] == "org":
        print("0x%04X" % org(sys.argv[2]))
    elif sys.argv[1] == "tam":
        print(tam(sys.argv[2]))
    elif sys.argv[1] == "titulo":
        print("LA AVENTURA ORIGINAL - MSX (Dinamic) - " + MODULOS[sys.argv[2]][5])
