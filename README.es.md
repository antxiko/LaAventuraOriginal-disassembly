# La Aventura Original - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **La Aventura Original** (Aventuras AD / Dinamic, 1989) para MSX, una cinta de dos caras.

- **100 %** del binario explicado: 8.054 bytes de código y 78.951 de datos con nombre; ni un byte sin asignar.
- **39,7 %** de las instrucciones comentadas, 628 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- **El mapa de cada parte, para moverse por él** con todas las pantallas: [PRIMERA PARTE](https://antxiko.github.io/LaAventuraOriginal-disassembly/es/PRIMERA-PARTE.html) y [SEGUNDA PARTE](https://antxiko.github.io/LaAventuraOriginal-disassembly/es/SEGUNDA-PARTE.html).
- **La cinta original no se puede acabar**: faltan cuatro bytes. Por qué, y cómo se arregla: [LA CINTA ROTA](docs/es/LA-CINTA-ROTA.md).
- La solución entera, jugada orden a orden por los tests: [LA SOLUCIÓN](docs/es/LA-SOLUCION.md).
- Cada imagen sale de ejecutar la cinta en nuestro propio emulador.

La web: <https://antxiko.github.io/LaAventuraOriginal-disassembly/es/>
(en inglés: <https://antxiko.github.io/LaAventuraOriginal-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `avoriginal_a.tsx` (sha1 `234c6481...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
