#!/usr/bin/env python3
"""Juega entera la solucion de cada parte (src/solucion_*.txt) y dice, orden a orden, donde esta el jugador y que contesta el juego.

El juego echa dados: las ordenes contra Maluva se intercalan cuando sale. Uso: solucion.py a|b [orden desde la que ensenar]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from partida import Juego, OBJETOS  # noqa: E402

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def ordenes(cara):
    with open(os.path.join(RAIZ, "src", "solucion_%s.txt" % cara), encoding="utf-8") as f:
        return [x.strip() for x in f if x.strip() and not x.startswith("#")]


def defiende(j):
    """Maluva sale al azar y tira su hacha: se coge, y cuando vuelve se le tira a el. Devuelve lo que se ha hecho, como juega()."""
    r = []
    while j.cara == "b" and not j.reinicios and j.marca(118) in (1, 2) and (j.marca(118) == 2 or j.g.mem[OBJETOS + 14] == j.marca(38)):
        o = "TIRAR HACHA" if j.g.mem[OBJETOS + 14] == 254 else "COGER HACHA"
        t = j.orden(o)
        r.append((o, j.marca(38), t.rstrip("> ")))
    return r


def juega(cara, cada=None):
    """[(orden, localidad, texto)]; cada(juego, orden) se llama despues de cada una."""
    j = Juego(cara)
    r = [("", j.marca(38), " ".join(j.texto.split()))]
    for o in ordenes(cara):
        t = j.orden(o)
        r.append((o, j.marca(38), t.rstrip("> ")))
        r += defiende(j)
        if cada:
            cada(j, o)
        if j.reinicios:
            break
    return j, r


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    d = int(sys.argv[2]) if len(sys.argv) > 2 else 0
    for i, (o, l, t) in enumerate(juega(sys.argv[1])[1]):
        if i >= d:
            print("%3d %-34s [%2d] %s" % (i, o, l, t))
