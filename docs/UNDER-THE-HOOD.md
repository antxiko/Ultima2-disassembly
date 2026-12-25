# Under the hood

## Rebuilding the disk

The image is not distributed. With yours in the root as `ultima2.dsk` (737,280 bytes, sha1 `d38c55ec4d9e7c704f579cf1cbc1d3330d657d07`):

    make comprueba    # the sha256 of the dump
    make              # the listings, the disk rebuilt byte for byte and the checks
    make test         # the tests (the ones on the game need gcc and the ROMs of a Japanese MSX2)
    make web          # the pages, with Jekyll

The system, MSXDOS.SYS, belongs to Microsoft and ASCII: it is not disassembled.

## Five programs that hand over to one another

| | |
|---|---|
| COMMAND | the opening |
| GEN | the menu and the character |
| OUT | the world, the towns and space |
| DNG | the towers and the dungeons |
| END | the ending |

Each is loaded on top of the one before, and **the game travels hidden in video memory**. They are written in C.

## The figures

| | |
|---|---|
| bytes in the five | 210,545 |
| of them, code | 90,118 |
| and data, with a name | 120,427 |
| unidentified bytes | 0 |
| instructions | 46,218 |
| commented instructions | 21,776 (47.1%) |
| routines and labels | 3,988 |

The ten tunes are in a sixth listing, data only. Most of the comments are written by a program of ours, which turns the instructions into C statements. The explanations by hand are in the headers of the routines.

What we have compared with the game running, and is the same: the title, the pictures of the ending, **227 views** of the worlds, **3,811** of towns and castles and **412 views** of towers and dungeons. Everything is measured on our emulator, not on an MSX2.

**More than half of the code is that of [Ultima I](https://antxiko.github.io/Ultima1-disassembly/)**: the C library, the drawing, the music and the opening. The rules are others.

## The protection

One sector of the disk has **"Ultima II MSX2"** written in it. The first program reads it and, depending on what it finds, **changes one of its own instructions**. With a single bit different, the game does not start.

## What was left on the disk

In the gaps that belong to nobody there is **an earlier version** of the main program. In what can be compared, only one word changes: when you could not handle a weapon it said "your sensitivity" (*binkansa*), and they corrected it to "your agility" (*kibinsa*).

## Who made it

According to the disk: © 1982 **Richard A. Garriott**. The MSX version, by **DeskTop** with **Super Station**, produced by **Newtopia planning** and presented by **Pony Canyon**.

| | |
|---|---|
| Direction | Kunihiko Kagawa |
| Coordination | Koji Ichikawa, Y. Kawashima |
| Program direction | JF2AJA / K. Mizuno |
| Program | JH1NRR / T. Tsujioka, Miyo-C / H. Miyoshi, K. Takeuchi |
| Pictures | Mari Miyazawa |
| Music | Takeshi Yasuda |
| Design | Hideki Haruta |

In the credits, Lord British appears as "Load British".

**What year it is from:** the copy that goes around has 1987 in its name, but the game's files are from between **December 1988 and August 1989**. That is why we put 1989 here.

## The three copies that go around

The game is the same in all three. Only **the saved games** and their dates change. The `[a]` keeps one from 1989 that was lost in ours: it is the closest to the original.
