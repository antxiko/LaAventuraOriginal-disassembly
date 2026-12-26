# La cinta rota

**La segunda parte de La Aventura Original para MSX no se puede acabar.** No es una copia mala: el fallo está en el programa que carga la cinta, y lo llevan igual todas las cintas que hemos mirado.

## Qué falta

Cada parte del juego es una base de datos. Al final de ella va una tabla que dice dónde empieza cada *proceso*, que es como se llaman los grupos de reglas. Después de cargarla, un programa de 29 bytes la copia a su sitio. Y copia de menos:

| | Primera parte | Segunda parte |
|---|---|---|
| bytes que ocupa | 13.966 | 20.103 |
| bytes que se copian | 13.965 | 20.099 |
| se pierden | **1** | **4** |
| procesos afectados | el 16 | el 19 y el 20 |

En la cinta solo queda el primero de esos bytes. Donde irían los demás está ya el programa que copia. En `sube_datos_b.asm` se ve la cuenta: `ld bc,04e83h`, y tendría que ser 0x4E87.

## Qué deja de funcionar

**Segunda parte.** El proceso 20 es **DAR**. Sin él, el juego no hace nada ni contesta. Así que no se puede pagar al troll del puente ni dar la tortilla al oso, y sin cruzar no hay cadena de plata. Trece tesoros como mucho, y hacen falta catorce.

El proceso 19 son las bravatas del dragón, y no salen: ni "¡Serás un buen bocata!" ni "Chorreando espesa baba avanza bamboleante hacia tí".

**Primera parte.** Se acaba, pero SALIDAS contesta siempre "No hay ninguna salida". Tendría que decir, por ejemplo, "Las salidas posibles son Norte, Sur, Este y Entrar".

## Cómo lo sabemos

- Los procesos perdidos **sí están en la cinta**, enteros. Lo que falta es la dirección. Buscándolos salen el 16 en 0x3762, el 19 en 0x4E99 y el 20 en 0x4F2B.
- Hemos jugado la cinta tal cual, poniendo ceros y luego otros valores en los bytes que faltan. El troll no coge el tesoro en ningún caso (`tests/test_juego.py`).
- Con la tabla completa, el juego se acaba de principio a fin.
- Por internet circula una versión en disco arreglada por alguien. Corrige esos mismos bytes, con esos mismos valores.

## Cómo arreglarlo

En un emulador, con la segunda parte ya cargada, basta con escribir en la memoria:

| Dirección | Valores |
|---|---|
| 0x4F83 | 99 4E 2B 4F |

Y en la primera, 37 en 0x378D. Las pantallas y la solución de esta web están hechas así.

## Un byte que cambia

El intérprete es el mismo en las dos caras, menos un byte. En la cara B de la cinta que usamos (la TSX v0.8.1b), la instrucción de 0xC15C guarda en la marca 50 en vez de en la 49. Las otras copias que hemos visto traen el valor bueno, así que parece un error de esa copia. No le hemos visto efecto al jugar.
