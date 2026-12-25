#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Ultima II'
EDITOR = 'Origin Systems / Pony Canyon'
ANIO = 1989
REPOSITORIO = 'https://github.com/antxiko/Ultima2-disassembly'
SHA1 = 'd38c55ec4d9e7c704f579cf1cbc1d3330d657d07'
TAM = 210545
CODIGO = 90118
DATOS = 120427
RUTINAS = 3988
INSTRUCCIONES = 46218
COMENTARIOS = 21776


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Ultima II</em> es un juego de Richard Garriott y Origin Systems, en la versi&oacute;n de Pony Canyon, para MSX. '
       'Todos los derechos sobre el juego siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y '
       'documentaci&oacute;n, y la imagen del original no se distribuye.',
 'en': '<em>Ultima II</em> is a Richard Garriott and Origin Systems, in the Pony Canyon version game for the MSX. All rights in '
       'the game remain with their holders. This is preservation, study and documentation work, and the image of the original is '
       'not distributed.'}

PORTADA = {'es': {'titulo': 'Ultima II (MSX2) - desensamblado comentado',
        'claim': 'El segundo Ultima, en japon&eacute;s y para MSX2: cinco &eacute;pocas, nueve planetas y una hechicera que ha '
                 'roto el tiempo. Aqu&iacute; est&aacute;n <b>todos los mapas</b>, <b>todos los textos traducidos</b> y la '
                 'partida acabada. Y sus secretos: <b>tres claves ocultas</b>, una regla del combustible que el juego no cuenta '
                 'y <b>un pueblo con gente al que no se puede entrar</b>.',
        'ficha': ['&copy; 1982 <b>Richard A. Garriott</b>',
                  '<b>Origin Systems</b>',
                  'presentado por <b>Pony Canyon</b>',
                  '<b>MSX2</b>, un disquete',
                  'Volcado <b>d38c55ec...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos del disquete</b> o de '
                 '<b>ejecutarlo</b> en un emulador nuestro. Donde hemos tocado algo para ense&ntilde;arlo, est&aacute; dicho.'},
 'en': {'titulo': 'Ultima II (MSX2) - commented disassembly',
        'claim': 'The second Ultima, in Japanese and for the MSX2: five ages, nine planets and an enchantress who has broken '
                 'time. Here are <b>all the maps</b>, <b>every text translated</b> and the game finished. And its secrets: '
                 '<b>three hidden passwords</b>, a rule about fuel that the game does not tell and <b>a village with people that '
                 'nobody can enter</b>.',
        'ficha': ['&copy; 1982 <b>Richard A. Garriott</b>',
                  '<b>Origin Systems</b>',
                  'presented by <b>Pony Canyon</b>',
                  '<b>MSX2</b>, one disk',
                  'Dump <b>d38c55ec...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the disk's own "
                 'data</b> or from <b>running it</b> on an emulator of ours. Where we changed something to show it, it says so.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'what it is about, the character and the controls',
   'de qu&eacute; va, el personaje y los controles'),
  ('THE-AGES.html',
   'LAS-EPOCAS.html',
   'The ages',
   'Las &eacute;pocas',
   'the five maps and the doors of time',
   'los cinco mapas y las puertas del tiempo'),
  ('THE-PLANETS.html',
   'LOS-PLANETAS.html',
   'The planets',
   'Los planetas',
   'how to travel in space and the nine maps',
   'c&oacute;mo se viaja por el espacio y los nueve mapas'),
  ('TOWNS-AND-CASTLES.html',
   'PUEBLOS-Y-CASTILLOS.html',
   'Towns and castles',
   'Pueblos y castillos',
   'the sixteen plans and what everyone says',
   'los diecis&eacute;is planos y lo que dice cada cual'),
  ('TOWERS-AND-DUNGEONS.html',
   'TORRES-Y-MAZMORRAS.html',
   'Towers and dungeons',
   'Torres y mazmorras',
   'seven plans of sixteen floors and their monsters',
   'siete planos de diecis&eacute;is pisos y sus monstruos'),
  ('PEOPLE-AND-MONSTERS.html',
   'GENTE-Y-MONSTRUOS.html',
   'People and monsters',
   'Gente y monstruos',
   'all twenty-three, Minax included',
   'los veintitr&eacute;s, con Minax'),
  ('THE-RULES.html',
   'LAS-REGLAS.html',
   'The rules',
   'Las reglas',
   'hits, prices, weapons, spells and objects',
   'golpes, precios, armas, hechizos y objetos'),
  ('THE-SOLUTION.html',
   'LA-SOLUCION.html',
   'The solution',
   'La soluci&oacute;n',
   'from power-up to the credits',
   'de encender a los cr&eacute;ditos'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the title, the letters and the ending',
   'el t&iacute;tulo, las letras y el final'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'ten tunes and nine noises',
   'diez m&uacute;sicas y nueve ruidos'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'all 798, translated', 'los 798, traducidos')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the passwords, the closed village and the useless clues',
   'las claves, el pueblo cerrado y las pistas que no valen')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the five programs, who made it and the copies',
   'los cinco programas, qui&eacute;n lo hizo y las copias')]]

VIEJAS = {}

LOGOTIPO = 'titulo.png'
