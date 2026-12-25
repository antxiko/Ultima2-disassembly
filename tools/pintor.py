#!/usr/bin/env python3
"""Las pantallas del juego, dibujadas desde los ficheros del disco con lo que hacen sus rutinas (las direcciones, en cada funcion).

Un lienzo son 512 x 212 puntos, un byte por punto. tools/coteja.py las compara, punto por punto, con la VRAM del juego.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

ANCHO, ALTO = 512, 212


class Lienzo:
    def __init__(self, an=ANCHO, al=ALTO, fondo=0):
        self.an, self.al, self.b = an, al, bytearray([fondo]) * (an * al)

    def punto(self, x, y, c):
        if 0 <= x < self.an and 0 <= y < self.al:
            self.b[y * self.an + x] = c

    def linea(self, x1, y1, x2, y2, c):
        """La orden LINE del V9938."""
        nx, ny = abs(x2 - x1), abs(y2 - y1)
        ix, iy = 1 if x2 >= x1 else -1, 1 if y2 >= y1 else -1
        may = ny > nx
        if may:
            nx, ny = ny, nx
        e, x, y = (nx - 1) >> 1, x1, y1
        for _ in range(nx + 1):
            self.punto(x, y, c)
            if may:
                y += iy
                if e < ny:
                    e += nx
                    x += ix
            else:
                x += ix
                if e < ny:
                    e += nx
                    y += iy
            e -= ny

    def rellena(self, x1, y1, x2, y2, c):
        for y in range(y1, y2 + 1):
            self.b[y * self.an + x1:y * self.an + x2 + 1] = bytes([c]) * (x2 - x1 + 1)

    def pega(self, d, x, y, transparente=False):
        an, al, b = d
        for j in range(al):
            f = b[j * an:j * an + an]
            p = (y + j) * self.an + x
            if transparente:
                for i, c in enumerate(f):
                    if c:
                        self.b[p + i] = c
            else:
                self.b[p:p + an] = f

    def trozo(self, x, y, an, al):
        return b"".join(bytes(self.b[(y + j) * self.an + x:(y + j) * self.an + x + an]) for j in range(al))

    def imagen(self, paleta, escala=(1, 1)):
        from PIL import Image
        i = Image.new("P", (self.an, self.al))
        i.putpalette([c for x in F.rgb(paleta) for c in x])
        i.putdata(bytes(self.b))
        i = i.convert("RGB")
        return i.resize((self.an * escala[0], self.al * escala[1]), 0) if escala != (1, 1) else i


# ---------------------------------------------------------------- la presentacion (COMMAND.COM)
# ---------------------------------------------------------------- la presentacion
def descomprime(b, total):
    """Dos bytes iguales llevan detras cuantos son en total; 0 es 256 (descomprime_titulo, COMMAND 0x6A4E)."""
    o, ant, i = bytearray(), b[0], 1
    while len(o) < total and i < len(b):
        c = b[i]
        i += 1
        if c != ant:
            o.append(ant)
        else:
            if i >= len(b):
                break
            o += bytes([ant]) * (b[i] or 256)
            i += 1
            if i >= len(b):
                break
            c = b[i]
            i += 1
        ant = c
    return bytes(o[:total])


def titulo(trozos=0):
    """TITLE2.BIN descomprimido y los primeros trozos de TITLE2.DIF encima (pinta_trozo, COMMAND 0x6BD4)."""
    l = Lienzo()
    d = F.cuatro_bits(descomprime(F.fichero("TITLE2.BIN"), ANCHO // 2 * ALTO))
    l.b[:len(d)] = d
    d = F.fichero("TITLE2.DIF")
    for x, y, an, al, p in trozos_del_titulo()[:trozos]:
        l.pega((an, al, F.cuatro_bits(d[p:p + an // 2 * al])), x, y)
    return l


def trozos_del_titulo():
    d, p, r = F.fichero("TITLE2.DIF"), 0, []
    while p < len(d):
        x, y, an, al = (d[p + 2 * k] | d[p + 2 * k + 1] << 8 for k in range(4))
        r.append((x, y, an, al, p + 8))
        p += 8 + an // 2 * al
    assert p == len(d)
    return r


def origen(c=1):
    """El logotipo de Origin, ORIGIN.BIN: 89 filas de 42 bytes, un bit por punto, donde lo deja funde_logotipo (88, 2)."""
    b, l = F.fichero("ORIGIN.BIN"), Lienzo()
    for y in range(89):
        for x in range(336):
            if b[y * 42 + x // 8] >> (7 - x % 8) & 1:
                l.punto(88 + x, 2 + y, c)
    return l


# ---------------------------------------------------------------- el mundo y los sitios
def pon_casilla(l, t, f, x, y):
    """pinta_casilla (OUT 0x8927): el terreno, y encima la figura. La costa, de 100 en adelante, va sobre el agua."""
    if t >= 100:
        l.pega(F.casilla(0), x, y)
        l.pega(F.casilla(t), x, y, True)
    else:
        l.pega(F.casilla(t), x, y)
    if f:
        l.pega(F.casilla(f), x, y, True)


def plano(n, gente=(), x0=0, y0=0, an=64, al=64):
    """Un mapa entero, a su tamano: 24 x 16 puntos por casilla. gente: [(x, y, dibujo)]."""
    m, l = F.mapa(n), Lienzo(an * 24, al * 16)
    g = {(x, y): c for x, y, c in gente}
    for y in range(al):
        for x in range(an):
            pon_casilla(l, m[y0 + y][x0 + x], g.get((x0 + x, y0 + y)), x * 24, y * 16)
    return l


# ---------------------------------------------------------------- las torres y las mazmorras
XE = F.palabras("dng", "esquinas_x", 9)
YE = F.palabras("dng", "esquinas_y", 9)
RUMBO = {1: (-1, 0), 2: (1, 0), 3: (0, -1), 4: (0, 1)}


def figura(l, n, dist, c=7):
    """pinta_figura (DNG 0x7541): hasta la 14, los dibujos de 48 x 32 de DG.BIN, cada punto repetido; de la 15 a la 18, a lineas."""
    e = min(max(dist, 1), 4)
    b = F.fichero("DNG.COM")
    if n < 15:
        z = 5 - e
        x0, y0 = F.palabra("dng", 0x750D + 4 * z), F.palabra("dng", 0x750F + 4 * z)
        d = F.bicho(n)[2]
        for j in range(32 * z):
            for i in range(48 * z):
                if d[j // z * 48 + i // z]:                            # se copia con TIMP: el color 0 no se pinta
                    l.punto(x0 + i, y0 + j, d[j // z * 48 + i // z])
        return
    a = F.palabra("dng", 0x7509 + 2 * (n - 15))
    s8 = lambda v: v - 256 if v > 127 else v                           # noqa: E731
    base, ult = b[0x7505 + e - 1 - 0x100], None
    while b[a - 0x100] != 0x7F:
        nuevo = b[a - 0x100] == 0x7E
        a += nuevo
        x, y = 256 + (s8(b[a - 0x100]) >> e - 1), (s8(b[a - 0xFF]) >> e - 1) + base & 255
        a += 2
        if nuevo:
            l.punto(x, y, c)
        else:
            l.linea(ult[0], ult[1], x, y, c)
        ult = (x, y)


class Pasillo:
    """pinta_pasillo (DNG 0x4432): lo que se ve desde (x, y) hacia el rumbo; p es el piso, 16 x 16."""

    def __init__(self, p, x, y, rumbo, bichos=()):
        self.p, self.x, self.y, self.r, self.bichos, self.l = p, x, y, RUMBO[rumbo], bichos, Lienzo()

    def c(self, x, y):
        return self.p[y & 15][x & 15]

    def raya(self, d, der):
        x = 483 - XE[d] if der else 28 + XE[d]
        self.l.linea(x, YE[d] + 8, x, 151 - YE[d], 7)

    def lado(self, d, t, der):
        l, sx = self.l, (lambda x: 511 - x) if der else (lambda x: x)
        a, b = 28 + XE[d], 28 + XE[d + 1]
        if not t & 128:                                                # hueco: se ve la pared del fondo
            self.raya(d, der)
            self.raya(d + 1, der)
            l.linea(sx(a), YE[d + 1] + 8, sx(b), YE[d + 1] + 8, 7)
            l.linea(sx(a), 151 - YE[d + 1], sx(b), 151 - YE[d + 1], 7)
            return
        l.linea(sx(a), YE[d] + 8, sx(b), YE[d + 1] + 8, 7)
        l.linea(sx(a), 151 - YE[d], sx(b), 151 - YE[d + 1], 7)
        if t & 224 == 192 and d <= 3:                                  # una puerta
            dx, dy = abs(XE[d] - XE[d + 1]) // 4, abs(YE[d] - YE[d + 1]) // 4
            v = [(a + dx, 151 - YE[d] - dy), (a + dx, YE[d] + 8 + 4 * dy), (b - dx, YE[d + 1] + 8 + 2 * dy), (b - dx, 151 - YE[d + 1] + dy)]
            for p, q in zip(v, v[1:]):
                l.linea(sx(p[0]), p[1], sx(q[0]), q[1], 7)

    def pinta(self):
        l, (dx, dy), hasta = self.l, self.r, -1
        for d in range(5):
            x, y = self.x + dx * d, self.y + dy * d
            t = self.c(x, y)
            if t & 128:
                l.linea(28 + XE[d], YE[d] + 8, 483 - XE[d], YE[d] + 8, 7)
                l.linea(28 + XE[d], 151 - YE[d], 483 - XE[d], 151 - YE[d], 7)
                self.raya(d, False)
                self.raya(d, True)
                if t & 224 != 192:
                    break
                v = [(28 + XE[d + 1], 151 - YE[d]), (28 + XE[d + 1], YE[d + 1] + 8), (483 - XE[d + 1], YE[d + 1] + 8), (483 - XE[d + 1], 151 - YE[d])]
                for p, q in zip(v, v[1:]):
                    l.linea(*p, *q, 7)
                continue
            hasta = d
            if t & 32:
                figura(l, 16, d + 1)
                figura(l, 17, d + 1)
            if t & 16:
                figura(l, 15, d + 1)
                figura(l, 17, d + 1)
            self.lado(d, self.c(x + dy, y - dx), False)
            self.lado(d, self.c(x - dy, y + dx), True)
        for d in range(hasta, -1, -1):
            x, y = self.x + dx * d & 63, self.y + dy * d & 63
            if self.c(x, y) == 64:
                figura(l, 7, d + 1)
            for a, b, c in self.bichos:
                if (a, b) == (x, y):
                    figura(l, c, d)
        return l
