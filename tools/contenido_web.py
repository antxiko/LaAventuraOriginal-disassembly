#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'La Aventura Original'
EDITOR = 'Dinamic'
ANIO = 1989
REPOSITORIO = 'https://github.com/antxiko/LaAventuraOriginal-disassembly'
SHA1 = '234c648167a0862a1197ef05949eb21f67cc1f64'
TAM = 87005
CODIGO = 8054
DATOS = 78951
RUTINAS = 628
INSTRUCCIONES = 4046
COMENTARIOS = 1607


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>La Aventura Original</em> es un juego de Aventuras AD y Dinamic de 1989 para MSX. Todos los derechos sobre el juego '
       'siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>La Aventura Original</em> is a 1989 Aventuras AD / Dinamic game for the MSX. All rights in the game remain with '
       'their holders. This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'La Aventura Original - desensamblado comentado',
        'claim': 'La primera aventura de texto de la historia, contada por Aventuras AD. Aqu&iacute; est&aacute; <b>el mapa de '
                 'las dos partes para moverse por &eacute;l</b>, con sus 76 pantallas y sus textos, y <b>la soluci&oacute;n '
                 'entera</b>. Y un hallazgo: <b>la cinta original no se pod&iacute;a acabar</b>, porque le faltan cuatro bytes. '
                 'Adem&aacute;s, un retrato que el juego lleva dentro y no ense&ntilde;a nunca.',
        'ficha': ['Aventuras AD / Dinamic - <b>1989</b>',
                  'programa de <b>Manuel Gonz&aacute;lez</b>',
                  'direcci&oacute;n de <b>Andr&eacute;s Samudio</b>',
                  'dibujos de <b>Carlos Marqu&eacute;s</b>',
                  'cinta de <b>dos caras</b>',
                  '<b>MSX</b>, 64 KB',
                  '<b>2 partes</b>, con clave',
                  'Volcado <b>234c6481...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada pantalla la dibuja <b>el propio juego</b>, ejecutado '
                 'en un emulador nuestro, llev&aacute;ndolo a cada localidad.'},
 'en': {'titulo': 'La Aventura Original - commented disassembly',
        'claim': 'The first text adventure ever, retold by Aventuras AD. Here is <b>a map of both parts to move around</b>, with '
                 'its 76 screens and their texts translated, and <b>the whole solution</b>. And a discovery: <b>the original '
                 'tape could not be finished</b>, because four bytes are missing. Plus a portrait that the game carries inside '
                 'and never shows.',
        'ficha': ['Aventuras AD / Dinamic - <b>1989</b>',
                  'program by <b>Manuel Gonz&aacute;lez</b>',
                  'directed by <b>Andr&eacute;s Samudio</b>',
                  'pictures by <b>Carlos Marqu&eacute;s</b>',
                  '<b>two-sided</b> tape',
                  '<b>MSX</b>, 64 KB',
                  '<b>2 parts</b>, with a password',
                  'Dump <b>234c6481...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every screen is drawn by <b>the game itself</b>, '
                 'run on an emulator of ours and taken to each place.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'where it comes from, how to talk to it and all its objects',
   'de d&oacute;nde viene, c&oacute;mo se le habla y todos sus objetos'),
  ('PART-ONE.html',
   'PRIMERA-PARTE.html',
   'Part one',
   'Primera parte',
   'the map to move around, with all its screens',
   'el mapa para moverse, con todas sus pantallas'),
  ('PART-TWO.html',
   'SEGUNDA-PARTE.html',
   'Part two',
   'Segunda parte',
   'the map to move around, with all its screens',
   'el mapa para moverse, con todas sus pantallas'),
  ('THE-SOLUTION.html',
   'LA-SOLUCION.html',
   'The solution',
   'La soluci&oacute;n',
   'both parts, step by step, and the four passwords',
   'las dos partes, paso a paso, y las cuatro claves')],
 [('THE-BROKEN-TAPE.html',
   'LA-CINTA-ROTA.html',
   'The broken tape',
   'La cinta rota',
   'the four missing bytes that keep you from finishing it',
   'los cuatro bytes que faltan y no dejan acabarla'),
  ('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the hidden portrait, the magic words and the pirate',
   'el retrato escondido, las palabras m&aacute;gicas y el pirata')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'DAAD, a program that plays any adventure',
   'DAAD, un programa que juega cualquier aventura')]]

VIEJAS = {}

LOGOTIPO = 'rotulo.png'
