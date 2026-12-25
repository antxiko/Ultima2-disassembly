# Por dentro

## Rehacer el disquete

La imagen no se distribuye. Con la tuya en la raíz como `ultima2.dsk` (737.280 bytes, sha1 `d38c55ec4d9e7c704f579cf1cbc1d3330d657d07`):

    make comprueba    # el sha256 del volcado
    make              # los listados, el disquete rehecho byte a byte y las comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y las ROM de un MSX2 japonés)
    make web          # las páginas, con Jekyll

El sistema, MSXDOS.SYS, es de Microsoft y ASCII: no está desensamblado.

## Cinco programas que se pasan el turno

| | |
|---|---|
| COMMAND | la presentación |
| GEN | el menú y el personaje |
| OUT | el mundo, los pueblos y el espacio |
| DNG | las torres y las mazmorras |
| END | el final |

Cada uno se carga encima del anterior, y **la partida viaja escondida en la memoria de vídeo**. Están escritos en C.

## Las cifras

| | |
|---|---|
| bytes de los cinco | 210.545 |
| de ellos, código | 90.118 |
| y datos, con nombre | 120.427 |
| bytes sin identificar | 0 |
| instrucciones | 46.218 |
| instrucciones comentadas | 21.776 (47,1 %) |
| rutinas y etiquetas | 3.988 |

Las diez músicas van en un sexto listado, solo de datos. La mayoría de los comentarios los pone un programa nuestro, que traduce las instrucciones a sentencias de C. Las explicaciones a mano están en las cabeceras de las rutinas.

Lo que hemos comparado con el juego en marcha, y sale igual: el título, los dibujos del final, **227 ventanas** de los mundos, **3.811** de pueblos y castillos y **412 vistas** de torres y mazmorras. Todo está medido en nuestro emulador, no en un MSX2.

**Más de la mitad del código es el de [Ultima I](https://antxiko.github.io/Ultima1-disassembly/es/)**: la biblioteca de C, el dibujo, la música y la presentación. Las reglas son otras.

## La protección

Un sector del disquete lleva escrito **«Ultima II MSX2»**. El primer programa lo lee y, según lo que encuentre, **se cambia a sí mismo una instrucción**. Con un solo bit distinto, el juego no arranca.

## Lo que se quedó en el disquete

En los huecos sin dueño queda **una versión anterior** del programa principal. En lo que se puede comparar, solo cambia una palabra: al no poder con un arma decía «tu sensibilidad» (*binkansa*), y lo corrigieron por «tu agilidad» (*kibinsa*).

## Quién lo hizo

Según el disquete: © 1982 **Richard A. Garriott**. La versión para MSX, de **DeskTop** con **Super Station**, producida por **Newtopia planning** y presentada por **Pony Canyon**.

| | |
|---|---|
| Dirección | Kunihiko Kagawa |
| Coordinación | Koji Ichikawa, Y. Kawashima |
| Dirección del programa | JF2AJA / K. Mizuno |
| Programa | JH1NRR / T. Tsujioka, Miyo-C / H. Miyoshi, K. Takeuchi |
| Dibujos | Mari Miyazawa |
| Música | Takeshi Yasuda |
| Diseño | Hideki Haruta |

En los créditos, Lord British sale como «Load British».

**De qué año es:** la copia que circula lleva 1987 en el nombre, pero los ficheros del juego son de entre **diciembre de 1988 y agosto de 1989**. Por eso aquí ponemos 1989.

## Las tres copias que circulan

El juego es el mismo en las tres. Solo cambian **las partidas guardadas** y sus fechas. La `[a]` conserva una de 1989 que en la nuestra se perdió: es la más cercana al original.
