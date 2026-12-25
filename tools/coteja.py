#!/usr/bin/env python3
"""Juega la partida entera con sus teclas (tools/partidas.json) y, por el camino, compara la pantalla con la que se dibuja desde el disco.

    coteja.py [cada]      mira una de cada tantas teclas (4)
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import maquina as M  # noqa: E402
import partida as P  # noqa: E402
import pintor as T  # noqa: E402

VEN = (28, 8, 456, 144)                                                # la ventana del juego


def cosas(p, d=0x1ED):
    n = min(p.m.w(0x3EF), 63)
    b = p.m.lee(d, 8 * (n + 1))
    return [tuple(b[8 * i + k] for k in (0, 1, 4, 5)) for i in range(n + 1) if b[8 * i + 4]]


def filas(d, an):
    return sorted(d[i:i + an] for i in range(0, len(d), an))


def mira_mapa(p):
    """Casillas distintas de las 19 x 9 de la ventana: el terreno de MAP.DAT y la figura de quien este encima. El juego mueve el agua corriendo sus
    filas: de esa casilla se miran las filas sin su orden. Los monstruos tienen dos dibujos: vale cualquiera."""
    e, s, pl = p.m.w(0x160), p.m.w(0x16DB), p.m.w(0x1E1)
    if e > 9 or s > 3:
        return None
    n = F.numero_de_mapa(e + 4 if pl else e, s)
    m, x0, y0 = p.m.lee(0x3F1, 4096), p.m.lee(0x16DE), p.m.lee(0x16DF)
    disco = b"".join(bytes(f) for f in F.mapa(n))
    cambian = sum(1 for a, b in zip(m, disco) if a != b)               # las puertas abiertas, lo cogido, la puerta del tiempo
    g = {}
    for x, y, c, q in cosas(p):
        g.setdefault((x, y), c)
    mal = 0
    agua = filas(F.casilla(0)[2], 24)
    for j in range(9):
        for i in range(19):
            x, y = x0 + i - 9, y0 + j - 4
            if s == 0:
                x, y = x & 63, y & 63
            v = p.m.puntos(28 + 24 * i, 8 + 16 * j, 24, 16)
            if not (0 <= x < 64 and 0 <= y < 64):
                t = 2                                                  # fuera del plano se repite lo ultimo que haya en HL: no se mira
                continue
            t = m[y * 64 + x]
            c = g.get((x, y), 0)
            if t == 0 and not c:
                mal += filas(v, 24) != agua
                continue
            if t >= 100 or t == 0:
                l = T.Lienzo(24, 16)
                fig = [c] if c < 52 else [c & 254, c | 1]
                ok = False
                for f in fig:
                    k = T.Lienzo(24, 16, 255)
                    if t:
                        k.pega(F.casilla(t), 0, 0, True)
                    if f:
                        k.pega(F.casilla(f), 0, 0, True)
                    ok |= all(a == 255 or a == b for a, b in zip(k.b, v))
                mal += not ok
                continue
            ok = False
            for q in ((43, p.m.lee(0x6756)) if t == 43 else (t,)):     # la puerta recien puesta no se pinta hasta el turno siguiente
                for f in ([c] if c < 52 else [c & 254, c | 1]):
                    l = T.Lienzo(24, 16)
                    T.pon_casilla(l, q, f, 0, 0)
                    ok |= bytes(l.b) == v
            mal += not ok
    return mal, cambian


def mira_pasillo(p):
    """Puntos distintos del pasillo de una torre o una mazmorra."""
    if not p.m.w(0x16E0):
        return None
    k, x, y, r = p.m.lee(0x16F5), p.m.lee(0x16DE), p.m.lee(0x16DF), p.m.lee(0x16F4)
    q = p.m.lee(0x3F1 + 256 * k, 256)
    n = F.numero_de_mapa(p.m.w(0x160) + (4 if p.m.w(0x1E1) else 0), p.m.w(0x16DB))
    disco = b"".join(bytes(f) for f in F.piso(n, k))
    q2 = [q[i:i + 16] for i in range(0, 256, 16)]
    nb = p.m.w(0x3EF)
    b = p.m.lee(0x1ED, 8 * (nb + 1))
    bi = [(b[8 * i], b[8 * i + 1], b[8 * i + 4]) for i in range(nb, 0, -1) if b[8 * i + 5] == k]
    l = T.Pasillo(q2, x, y, r, bi).pinta()
    a, v = l.trozo(28, 8, 456, 132), p.m.puntos(28, 8, 456, 132)
    return sum(1 for i, j in zip(a, v) if i != j), sum(1 for i, j in zip(q, disco) if i != j)


def main():
    cada = int(sys.argv[1]) if len(sys.argv) > 1 else 4
    cuenta, malas, pisos, acaba = {"mundo": [0, 0], "sitio": [0, 0], "pasillo": [0, 0]}, [], set(), {}
    q = P.partidas()
    for nombre, d in q.items():
        p = P.Partida()
        antes = d.get("desde", 0)                                      # las cortas empiezan en una tecla de la entera
        p.linea(q["completa"]["teclas"][:antes])
        for i, t in enumerate(d["teclas"]):
            p.da(t)
            if p.donde not in ("out", "dng") or p.donde == "out" and (i % cada or antes):
                continue
            if p.donde == "dng":
                r, k = mira_pasillo(p), "pasillo"
                pisos.add((p.m.w(0x16DB), p.m.lee(0x16F5)))
            elif p.m.w(0x16E8) or p.m.w(0x17D) >= 3 or tapada(p):
                continue
            else:
                r, k = mira_mapa(p), "sitio" if p.m.w(0x16DB) else "mundo"
            if r is None:
                continue
            cuenta[k][0] += 1
            cuenta[k][1] += r[0]
            if r[0]:
                malas.append((nombre, i, k, r[0]))
        acaba[nombre] = p.donde
        print("  %s: %d teclas, acaba en: %s" % (nombre, len(d["teclas"]), p.donde), flush=True)
    print("  mundo: %d ventanas, %d casillas distintas; sitios: %d ventanas, %d; pasillos: %d vistas de %d pisos, %d puntos" % (
        *cuenta["mundo"], *cuenta["sitio"], cuenta["pasillo"][0], len(pisos), cuenta["pasillo"][1]))
    print("  ", malas[:20])
    with open(os.path.join(M.RAIZ, "work", "cotejo.json"), "w", encoding="utf-8") as f:
        json.dump({"acaba": acaba, "teclas": {n: len(d["teclas"]) for n, d in q.items()}, "cuenta": cuenta, "malas": malas, "pisos": sorted(pisos)}, f)
    return 1 if malas or acaba["completa"] != "fin" else 0


def tapada(p):
    """Si hay un cartel, una lista o el espacio en la ventana: el juego espera la tecla en otra rutina que la del turno."""
    pila = [p.m.w(p.m.z.sp + 2 * i) for i in range(40)]
    return not any(a in VUELTAS for a in pila[:14])


VUELTAS = {0x185B, 0x3271}                                             # detras de lee_tecla_y_espera en principal y en tecla_con_plazo


if __name__ == "__main__":
    sys.exit(main())
