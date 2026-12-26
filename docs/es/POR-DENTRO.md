# Por dentro

## Rehacer las cintas

Las cintas no se distribuyen. Con las tuyas en la raíz como `avoriginal_a.tsx` (50.835 bytes, sha1 `234c648167a0862a1197ef05949eb21f67cc1f64`) y `avoriginal_b.tsx` (54.312 bytes, sha1 `c419ddf592b385b70adf62f29c41024c4d5bd639`):

    make              # trazado, listados, las cintas montadas byte a byte y comprobaciones
    make test         # las pruebas del listado
    make test_juego   # las pruebas del juego, con las dos soluciones (necesitan gcc y una BIOS de MSX)
    make imagenes     # las pantallas (necesita PIL)
    make gif          # las escenas
    make web          # las páginas, con Jekyll

`make verify` reensambla los once listados, monta con ellos las dos caras y las compara enteras con las originales.

Para jugar escribiendo órdenes desde la línea de comandos: `python tools/partida.py a "SUR" "SALIDAS"`.

## Las cifras

| | |
|---|---|
| bytes en los once listados | 87.005 |
| de ellos, código | 8.054 |
| y datos, con nombre | 78.951 |
| bytes sin identificar | 0 |
| instrucciones | 4.046 |
| instrucciones comentadas | 1.605 (39,7 %) |
| rutinas y etiquetas | 628 |

No se ha probado en un MSX de verdad.

## Los listados

| | Qué es |
|---|---|
| `interprete.asm` | el programa: el intérprete DAAD |
| `aventura_a.asm`, `aventura_b.asm` | cada parte: vocabulario, textos, conexiones, objetos y órdenes, **con todo escrito al lado** |
| `dibujos_a.asm`, `dibujos_b.asm` | los dibujos, orden a orden |
| `portada.asm` | la pantalla de carga |
| `ranuras.asm` | busca dónde está la RAM |
| `sube_datos_a.asm`, `sube_datos_b.asm`, `sube_dibujos_a.asm`, `sube_dibujos_b.asm` | llevan cada fichero a su sitio; los dos primeros, [cortos](LA-CINTA-ROTA.html) |

| En `interprete.asm` | |
|---|---|
| `describe` (0xB132) | describir una localidad |
| `turno` (0xB19C) | un turno |
| `ejecuta_proceso` (0xB22F) | ejecutar un proceso |
| `orden_siguiente` (0xB27D) | ejecutar una orden |
| `pesa_con_lo_de_dentro` (0xBAE4) | lo que pesa un objeto, con lo de dentro |
| `lista_objetos` (0xBC0D) | listar objetos |
| `lee_orden` (0xBCBD) | entender lo que escribe el jugador |
| `busca_palabra` (0xBE6D) | buscar una palabra |
| `al_azar` (0xBF58) | el azar |
| `escribe_texto` (0xBFCC) | escribir un texto |
| `edita_linea` (0xC027) | pedir una línea |
| `pon_ventana` (0xC2EA) | cambiar de ventana |
| `dibuja_letra` (0xC5CF) | dibujar una letra |
| `graba` (0xC804) | grabar la partida |
| `carga` (0xC866) | cargarla |
| `pinta_dibujo` (0xC95F) | pintar un dibujo |
| `rellena` (0xCCDE) | rellenar |
| `recta` (0xCE71) | una recta |

## Cómo está hecho

- **El programa no sabe nada de cuevas ni de enanos.** Es DAAD, el sistema con que Aventuras AD hacía sus juegos para varios ordenadores. Lee una base de datos y la obedece: con otra, juega a otra cosa.
- **La lógica son tablas**: 252 filas en la primera parte y 352 en la segunda. Cada fila dice para qué verbo y qué nombre vale, y qué hacer.

| Un ejemplo, de `aventura_b.asm` | |
|---|---|
| `FEE FIE: AT 78; MESSAGE 50; CREATE 24; DONE` | en la localidad 78, si dices FEE FIE: sale el mensaje 50 y aparece el objeto 24, el huevo |

- **Los textos van comprimidos**: 128 trozos de letras que se repiten mucho ocupan un solo byte cada uno. Y con los bits al revés, así que en la cinta no se lee nada.
- **Los dibujos son instrucciones**, no imágenes: punto, línea, rellenar, color, y llamar a otro dibujo. Por eso caben 49 en la primera parte y 108 en la segunda. Muchos son trozos que comparten varias pantallas.

![una pantalla dibujándose](../imagenes/se_dibuja.gif)

- **Letras de seis puntos de ancho**, para que quepan 42 por línea. Cada una cae a caballo entre dos casillas.
- **La línea que escribes se guarda encima del arranque**: ese código ya no hace falta (0xCF1B).
- **La frase de Maluva, el pirata y las pistas al azar** salen de un dado del 1 al 100.
- **No hay sonido.**
