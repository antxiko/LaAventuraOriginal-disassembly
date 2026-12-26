# The broken tape

**Part two of La Aventura Original for the MSX cannot be finished.** It is not a bad copy: the fault is in the program that loads the tape, and every tape we have looked at has it.

## What is missing

Each part of the game is a database. At its end there is a table that says where each *process* starts, which is the name for the groups of rules. Once it is loaded, a 29-byte program copies it into place. And it copies too little:

| | Part one | Part two |
|---|---|---|
| bytes it takes | 13,966 | 20,103 |
| bytes copied | 13,965 | 20,099 |
| lost | **1** | **4** |
| processes affected | number 16 | numbers 19 and 20 |

Only the first of those bytes is left on the tape. Where the others would go, the copying program has already begun. The sum is there to see in `sube_datos_b.asm`: `ld bc,04e83h`, and it should be 0x4E87.

## What stops working

**Part two.** Process 20 is **DAR**, to give. Without it the game does nothing and says nothing. So you cannot pay the troll on the bridge or give the tortilla to the bear, and if you do not cross there is no silver chain. Thirteen treasures at most, and you need fourteen.

Process 19 holds the dragon's boasts, and they never come out: neither "¡Serás un buen bocata!" (you will make a fine sandwich!) nor "Chorreando espesa baba avanza bamboleante hacia tí" (dribbling thick slime, it lurches towards you).

**Part one.** It can be finished, but SALIDAS (ways out) always answers "No hay ninguna salida" (there is no way out). It should say, for instance, "the possible ways out are North, South, East and In".

## How we know

- The lost processes **are on the tape**, complete. What is missing is their address. Looking for them, we find number 16 at 0x3762, number 19 at 0x4E99 and number 20 at 0x4F2B.
- We have played the tape as it is, putting zeros and then other values in the missing bytes. The troll never takes the treasure (`tests/test_juego.py`).
- With the table complete, the game can be played from beginning to end.
- There is a disk version going around that somebody fixed. It corrects those same bytes, with those same values.

## How to mend it

In an emulator, once part two is loaded, it is enough to write this into memory:

| Address | Values |
|---|---|
| 0x4F83 | 99 4E 2B 4F |

And in part one, 37 at 0x378D. The screens and the solution on this site were made that way.

## A byte that changes

The interpreter is the same on both sides, except for one byte. On side B of the tape we used (the v0.8.1b TSX), the instruction at 0xC15C writes to flag 50 instead of 49. The other copies we have seen carry the right value, so it looks like an error in that copy. We have not seen it do anything while playing.
