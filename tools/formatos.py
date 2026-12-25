#!/usr/bin/env python3
"""Los datos del disco, leidos como los lee el juego: dibujos, letras, mapas, gente, frases. Sin nada mas que Python.

Un dibujo es (ancho, alto, bytes), un byte por punto con su color de 0 a 15.
"""
import functools
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco as D  # noqa: E402
import letras  # noqa: E402
import programas as P  # noqa: E402

_d = {}
SITIOS = ("mundo", "pueblo", "ciudad", "castillo", "torre", "mazmorra")
TIERRAS = ("Leyendas", "9.000.000 a. C.", "1423 a. C.", "2008", "2112", "Mercurio", "Venus", "Marte", "Júpiter", "Saturno", "Urano", "Neptuno", "Plutón", "planeta X")


def fichero(n):
    if n not in _d:
        _d[n] = D.abre().lee(n)
    return _d[n]


def dir_de(prog, nombre):
    """Donde esta una tabla de un programa, por su nombre en el listado (.mano o .notes)."""
    for ext in (".mano", ".notes"):
        with open(P.ruta("src", prog + ext), encoding="utf-8") as f:
            for ln in f:
                q = ln.split()
                if len(q) > 3 and q[0] == "D" and q[3] == nombre:
                    return int(q[1], 16)
    raise KeyError((prog, nombre))


def bytes_de(prog, a, n):
    return fichero(prog.upper() + ".COM")[a - 0x100:a - 0x100 + n]


def palabra(prog, a):
    b = bytes_de(prog, a, 2)
    return b[0] | b[1] << 8


@functools.lru_cache(None)
def palabras(prog, nombre, n):
    a = dir_de(prog, nombre)
    return [palabra(prog, a + 2 * i) for i in range(n)]


def con_signo(v):
    return v - 0x10000 if v & 0x8000 else v


def vuelta(b):
    """Lo que hace pon_texto (OUT 0x89E8): cambia hiragana por katakana y al reves; una arroba lo quita y lo pone, y no se escribe."""
    o, quieto = bytearray(), False
    for c in b:
        if c == 0x40:
            quieto = not quieto
        elif quieto or c < 0xA6 or c == 0xB0 or c >= 0xDE:
            o.append(c)
        else:
            o.append(c ^ 0x20)
    return bytes(o)


def crudo(prog, a):
    b = fichero(prog.upper() + ".COM")
    return b[a - 0x100:b.index(b"\0", a - 0x100)]


def texto(prog, a):
    return letras.lee(crudo(prog, a) if prog == "command" else vuelta(crudo(prog, a)))


def textos(prog, nombre, n):
    return [texto(prog, a) for a in palabras(prog, nombre, n)]


# ---------------------------------------------------------------- colores
def paleta():
    """Los 16 colores de la presentacion (COMMAND.COM, 0x73B3): (rojo, verde, azul) de 0 a 7. Los ocho ultimos son negros."""
    return [(v >> 4 & 7, v >> 8 & 7, v & 7) for v in palabras("command", "paleta", 16)]


def paleta_en(prog, a):
    """Una paleta como se manda al puerto 0x9A: rojo y azul en un byte, y el verde en el otro."""
    b = bytes_de(prog, a, 32)
    return [(b[2 * i] >> 4 & 7, b[2 * i + 1] & 7, b[2 * i] & 7) for i in range(16)]


def rgb(p):
    return [tuple(c * 255 // 7 for c in x) for x in p]


# ---------------------------------------------------------------- dibujos
def cuatro_bits(b):
    o = bytearray()
    for x in b:
        o += bytes((x >> 4, x & 15))
    return bytes(o)


MEDIDAS = {"MSXTILES.BIN": (384, 128), "SKULL.BIN": (122, 103), "DG.BIN": (384, 96)}     # las da GEN.COM al cargarlos (carga_dibujos, 0x35E6)


@functools.lru_cache(None)
def dibujo(n):
    an, al = MEDIDAS[n]
    return an, al, cuatro_bits(fichero(n)[:an // 2 * al])


def recorta(d, x, y, an, al):
    w, _, b = d
    return an, al, b"".join(b[(y + j) * w + x:(y + j) * w + x + an] for j in range(al))


@functools.lru_cache(None)
def casilla(n):
    """Los 128 dibujos de 24 x 16 (copia_dibujo, OUT 0x895D)."""
    return recorta(dibujo("MSXTILES.BIN"), n % 16 * 24, n // 16 * 16, 24, 16)


@functools.lru_cache(None)
def bicho(n):
    """Los 15 de las torres y las mazmorras, de 48 x 32 (pinta_figura, DNG 0x7541)."""
    return recorta(dibujo("DG.BIN"), n % 8 * 48, n // 8 * 32, 48, 32)


def escena(n):
    """Los cuatro dibujos del final, de 256 x 128, en la pagina de arriba (U2MEND22.PIC); el marco, en U2MEND12.PIC."""
    b = cuatro_bits(fichero("U2MEND22.PIC"))
    return recorta((512, 256, b), n % 2 * 256, n // 2 * 128, 256, 128)


# ---------------------------------------------------------------- mapas
def numero_de_mapa(tierra, sitio):
    """OUT 0x70F8. tierra: 0 a 4, las epocas; de 5 a 13, de Mercurio al planeta X."""
    return con_signo(palabra("out", dir_de("out", "mapas_de_cada_sitio") + 12 * tierra + 2 * sitio))


@functools.lru_cache(None)
def mapa(n):
    """Los 41 mapas de 64 x 64 (MAP.DAT): [fila][columna]. Los de las torres y mazmorras son 16 pisos de 16 x 16."""
    b = fichero("MAP.DAT")[n * 4096:n * 4096 + 4096]
    return [list(b[y * 64:y * 64 + 64]) for y in range(64)]


def piso(n, k):
    b = fichero("MAP.DAT")[n * 4096 + k * 256:n * 4096 + k * 256 + 256]
    return [list(b[y * 16:y * 16 + 16]) for y in range(16)]


def donde_esta(n):
    """[(tierra, sitio)] que usan el mapa n."""
    return [(t, s) for t in range(14) for s in range(6) if numero_de_mapa(t, s) == n]


def cosas(n):
    """[(x, y, vida, clase, conducta)] de un pueblo, ciudad o castillo, y de las Leyendas (HEAP.DAT)."""
    b = fichero("HEAP.DAT")[n * 512:n * 512 + 512]
    r = []
    for i in range(0, 512, 8):
        x, y, v, v2, c, q = b[i:i + 6]
        if c:
            r.append((x, y, v | v2 << 8, c, q))
    return r


@functools.lru_cache(None)
def frases(n):
    """Las del sitio n, descifradas (lee_textos, OUT 0x71CB): cada byte, invertido y mas 0x68. Se numeran desde 1: la conducta 128 + n la dice."""
    b = bytes(((c ^ 0xFF) + 0x68) & 0xFF for c in fichero("HEAP19.DAT")[n * 400:n * 400 + 400])
    return b.split(b"\0")


VEHICULOS = {46: "caballo", 47: "fragata", 48: "avion", 49: "lanzadera"}


def puertas(epoca):
    """Las cuatro posiciones de la puerta del tiempo en cada epoca, y a donde lleva cada una (OUT 0x6785 y 0x689A)."""
    x, y = bytes_de("out", 0x675D, 20), bytes_de("out", 0x6771, 20)
    return [(x[epoca * 4 + i], y[epoca * 4 + i], i if i < epoca else i + 1) for i in range(4)]


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    for n in range(41):
        print(n, [(TIERRAS[t], SITIOS[s]) for t, s in donde_esta(n)])
    for e in range(5):
        print(TIERRAS[e], puertas(e))
