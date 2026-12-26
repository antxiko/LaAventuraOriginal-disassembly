# Under the hood

## Rebuilding the tapes

The tapes are not distributed. With yours in the root as `avoriginal_a.tsx` (50,835 bytes, sha1 `234c648167a0862a1197ef05949eb21f67cc1f64`) and `avoriginal_b.tsx` (54,312 bytes, sha1 `c419ddf592b385b70adf62f29c41024c4d5bd639`):

    make              # trace, listings, the tapes assembled byte for byte, and checks
    make test         # the tests of the listing
    make test_juego   # the tests of the game, with both solutions (they need gcc and an MSX BIOS)
    make imagenes     # the screens (needs PIL)
    make gif          # the scenes
    make web          # the pages, with Jekyll

`make verify` reassembles the eleven listings, builds both sides from them and compares them in full with the originals.

To play by typing orders from the command line: `python tools/partida.py a "SUR" "SALIDAS"`.

## The figures

| | |
|---|---|
| bytes in the eleven listings | 87,005 |
| of which, code | 8,054 |
| and data, named | 78,951 |
| unidentified bytes | 0 |
| instructions | 4,046 |
| commented instructions | 1,605 (39.7%) |
| routines and labels | 628 |

It has not been tested on a real MSX. The comments in the listings are in Spanish.

## The listings

| | What it is |
|---|---|
| `interprete.asm` | the program: the DAAD interpreter |
| `aventura_a.asm`, `aventura_b.asm` | each part: vocabulary, texts, connections, objects and orders, **with everything written alongside** |
| `dibujos_a.asm`, `dibujos_b.asm` | the pictures, order by order |
| `portada.asm` | the loading screen |
| `ranuras.asm` | finds where the RAM is |
| `sube_datos_a.asm`, `sube_datos_b.asm`, `sube_dibujos_a.asm`, `sube_dibujos_b.asm` | take each file to its place; the first two [fall short](THE-BROKEN-TAPE.html) |

| In `interprete.asm` | |
|---|---|
| `describe` (0xB132) | describing a place |
| `turno` (0xB19C) | one turn |
| `ejecuta_proceso` (0xB22F) | running a process |
| `orden_siguiente` (0xB27D) | running an order |
| `pesa_con_lo_de_dentro` (0xBAE4) | what an object weighs, with its contents |
| `lista_objetos` (0xBC0D) | listing objects |
| `lee_orden` (0xBCBD) | understanding what the player types |
| `busca_palabra` (0xBE6D) | looking up a word |
| `al_azar` (0xBF58) | chance |
| `escribe_texto` (0xBFCC) | writing a text |
| `edita_linea` (0xC027) | asking for a line |
| `pon_ventana` (0xC2EA) | changing window |
| `dibuja_letra` (0xC5CF) | drawing a letter |
| `graba` (0xC804) | saving the game |
| `carga` (0xC866) | loading it |
| `pinta_dibujo` (0xC95F) | painting a picture |
| `rellena` (0xCCDE) | filling |
| `recta` (0xCE71) | a straight line |

## How it is made

- **The program knows nothing about caves or dwarfs.** It is DAAD, the system Aventuras AD used to make its games for several computers. It reads a database and obeys it: with another one, it plays another game.
- **The logic is tables**: 252 rows in part one and 352 in part two. Each row says which verb and noun it is for, and what to do.

| An example, from `aventura_b.asm` | |
|---|---|
| `FEE FIE: AT 78; MESSAGE 50; CREATE 24; DONE` | in place 78, if you say FEE FIE: message 50 comes out and object 24, the egg, appears |

- **The texts are compressed**: 128 bits of text that come up a lot take a single byte each. And with their bits inverted, so nothing on the tape can be read.
- **The pictures are instructions**, not images: point, line, fill, colour, and calling another picture. That is how 49 of them fit in part one and 108 in part two. Many are pieces shared by several screens.

![a screen being drawn](imagenes/se_dibuja.gif)

- **Letters six pixels wide**, so that 42 fit on a line. Each one straddles two character cells.
- **The line you type is stored on top of the start-up code**, which is no longer needed (0xCF1B).
- **Maluva, the pirate and the random hints** come from a roll of a die from 1 to 100.
- **There is no sound.**
