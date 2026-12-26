# La Aventura Original - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **La Aventura Original** (Aventuras AD / Dinamic, 1989) for the MSX, a two-sided tape.

- **100 %** of the binary explained: 8,054 bytes of code and 78,951 of named data; not one byte unassigned.
- **39.7 %** of the instructions commented, 628 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- **A map of each part to move around**, with every screen: [PART ONE](https://antxiko.github.io/LaAventuraOriginal-disassembly/PART-ONE.html) and [PART TWO](https://antxiko.github.io/LaAventuraOriginal-disassembly/PART-TWO.html).
- **The original tape cannot be finished**: four bytes are missing. Why, and how to mend it: [THE BROKEN TAPE](docs/THE-BROKEN-TAPE.md).
- The whole solution, played order by order by the tests: [THE SOLUTION](docs/THE-SOLUTION.md).
- Every picture comes from running the tape on our own emulator.

The site: <https://antxiko.github.io/LaAventuraOriginal-disassembly/>
(in Spanish: <https://antxiko.github.io/LaAventuraOriginal-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `avoriginal_a.tsx` (sha1 `234c6481...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
