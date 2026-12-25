#!/usr/bin/env python3
"""Lo que se cuenta de secretos y fallos, comprobado con el juego en marcha. Donde se toca la memoria, se dice.

    pruebas.py
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco as D  # noqa: E402
import formatos as F  # noqa: E402
import jugador as J  # noqa: E402
import maquina as M  # noqa: E402
import partida as P  # noqa: E402

TS = P.partidas()["completa"]["teclas"]
CLAVES = {"JH1NRR": "jh1nr0r0!", "JF2AJA": "jf2a<ja<!", "EFEFEF": "efefef!"}
FUERA = 11311                                                          # en 2008, a la puerta de New San Antonio
EN_LA_LANZADERA = 8931                                                 # montado en ella, en Pirates Harbour
VACIO = 0x3483                                                         # tras el salto


ESTADOS = {}                                                           # para no jugar lo mismo muchas veces


def hasta(n):
    """La partida entera, hasta la tecla n."""
    antes = [k for k in ESTADOS if k <= n]
    g = J.Jugador(arranca=not antes)
    if antes:
        k = max(antes)
        g.m.repon(ESTADOS[k])
        g.teclas, g.donde = list(TS[:k]), "out" if k else "command"
        g.linea(TS[k:n])
    else:
        g.linea(TS[:n])
    ESTADOS[n] = g.m.guarda()
    return g


def claves():
    """Cada clave, tras 0 a 5 ordenes dadas desde que se carga OUT.COM: {clave: [lo que cambia]}. Solo cuando la cuenta es multiplo de seis."""
    g = hasta(52)
    base = (6 - g.m.w(0x19C6)) % 6                                     # las que faltan para que la cuenta sea cero
    e, r = g.guarda(), {}
    for n, ts in CLAVES.items():
        r[n] = []
        for k in range(6):
            g.repon(e)
            g.linea("_" * (base + k) + ts)
            r[n].append((g.g("vida"), [g.m.w(0x162 + 2 * i) for i in range(6)], g.m.w(0x197), g.m.w(0x1A5), g.obj("RING"), g.m.w(0x16F9)))
    return r


def proteccion():
    """Con un bit cambiado en el sector 901, el juego no llega a su principal."""
    b = bytearray(D.abre().b)
    b[901 * 512] ^= 1
    out = []
    for disco in (bytes(b), None):
        m = M.Maquina(disco)
        try:
            m.hasta(("command", P.notas("command")["principal"]), tope=3000)
            out.append("arranca")
        except RuntimeError:
            out.append("no arranca")
    return out


def muerte():
    """Con la comida a cero (puesta a mano) se renace en 2008 con 200 y 200, sin dinero ni armas, y con los objetos."""
    g = hasta(FUERA)
    antes = (g.g("oro"), sum(g.m.w(0x185 + 2 * i) for i in range(1, 10)), g.obj("TRI-LITHIUM"))
    g.m.ponw(J.W["comida"], 0)
    g.linea("_.")
    return antes, (g.g("oro"), sum(g.m.w(0x185 + 2 * i) for i in range(1, 10)), g.obj("TRI-LITHIUM")), g.g("epoca"), g.xy, g.g("vida"), g.g("comida")


def rumbo():
    """El despegue con 1 a 6 TRI-LITHIUM (puestos a mano): {cuantos: si se acaba en las coordenadas de la Tierra}. Con numero par se yerra."""
    g = hasta(EN_LA_LANZADERA)
    e, r = g.guarda(), {}
    for n in range(2, 8):
        g.repon(e)
        g.m.ponw(0x1BB + 2 * 15, n)
        g.da("l")
        r[n] = tuple(g.m.w(a) for a in (0x342B, 0x342D, 0x342F)) == (6, 6, 6)
    return r


def nave_sin_traje():
    """Despegar con ropa (la armadura 1, puesta a mano): explota, y se renace."""
    g = hasta(EN_LA_LANZADERA)
    g.m.ponw(J.W["armadura"], 1)
    g.linea("l..")
    return g.g("vida"), g.g("epoca"), g.xy


def a_la_deriva():
    """Con 2 TRI-LITHIUM (puestos a mano) y un salto a donde no hay nada: el combustible se acaba y el viaje tambien. Donde se aparece."""
    g = hasta(EN_LA_LANZADERA)
    g.m.ponw(0x1BB + 2 * 15, 2)
    g.linea("lh888..")
    m = g.mapa()
    igual = [n for n in range(41) if sum(a != b for a, b in zip(m, b"".join(bytes(f) for f in F.mapa(n)))) < 8]
    return g.g("planeta"), g.g("epoca"), igual


def sol():
    g = hasta(EN_LA_LANZADERA)
    g.m.ponw(0x1BB + 2 * 15, 4)
    g.linea("lh444..")
    return g.g("vida"), g.g("epoca"), g.xy


def campo_de_fuerza():
    """Un campo de fuerza al lado (la casilla se cambia a mano), sin RING y con el: [(si se pasa, vida perdida)]."""
    r = []
    for n in (0, 1):
        g = hasta(52)
        x, y = g.xy
        g.m.pon(0x3F1 + (y - 1 & 63) * 64 + x, 5)
        g.m.ponw(0x1BB, n)
        g.m.ponw(J.W["vida"], 5000)
        g.da("_")                                                      # se mira la ventana, no el mapa: que se repinte
        g.da("^")
        r.append((g.xy != (x, y), 5000 - g.g("vida")))
    return r


def pasillos(por_piso=3):
    """Los 16 pisos de las siete torres y mazmorras distintas, desde casillas repartidas y en los cuatro rumbos: puntos distintos de los que pinta
    tools/pintor.py. El mapa, el sitio y la luz se ponen a mano, y se da una vuelta a la derecha para que el juego pinte."""
    import coteja as C
    import pintor as T
    g = hasta(FUERA)
    g.linea(P.partidas()["torre"]["teclas"][:P.partidas()["torre"]["dentro"]])
    e, vistas, mal = g.guarda(), 0, 0
    for n in (17, 18, 19, 20, 24, 25, 26):
        g.repon(e)
        b = b"".join(bytes(f) for f in F.mapa(n))
        g.m.pon(0x3F1, *b)
        for k in range(16):
            libres = [(x, y) for y in range(16) for x in range(16) if b[k * 256 + y * 16 + x] != 128]
            for i in range(min(por_piso, len(libres))):
                x, y = libres[(i * 37 + k * 11) % len(libres)]
                g.m.pon(0x16DE, x, y)
                g.m.pon(0x16F4, 1 + (i + k) % 4, k)
                g.m.ponw(0x16E0, 100)
                g.m.ponw(J.W["ultima"], 0)
                g.m.ponw(J.W["vida"], 5000)
                g.m.ponw(J.W["sueno"], 0)
                g.da(">")
                nb = g.m.w(0x3EF)
                c = g.m.lee(0x1ED, 8 * (nb + 1))
                bi = [(c[8 * j], c[8 * j + 1], c[8 * j + 4]) for j in range(nb, 0, -1) if c[8 * j + 5] == k]
                l = T.Pasillo(F.piso(n, k), x, y, g.rumbo, bi).pinta()
                mal += sum(1 for p, q in zip(l.trozo(28, 8, 456, 132), g.m.puntos(28, 8, 456, 132)) if p != q)
                vistas += 1
    return vistas, mal


def ladron(agilidad):
    """Que objetos puede soltar un ladron, probando las 65.536 semillas: el golpe acierta (azar(0,127) < agilidad), y luego azar(1,100) > 25 y azar(0,15)."""
    def nx(s):
        h = (s + 0x9248) & 0xFFFF
        return (h >> 3 | h << 13) & 0xFFFF
    r = [0] * 16
    for s in range(65536):
        a = nx(s)
        b = nx(a)
        c = nx(b)
        if (a & 0x3FF) % 128 < agilidad and (b & 0x3FF) % 100 + 1 > 25:
            r[(c & 0x3FF) % 16] += 1
    return r


def azar_es_ese(n=200):
    """La semilla de la maquina, tirada a tirada, frente a la formula de ladron()."""
    g = hasta(60)
    m, bien = g.m, 0
    a = P.notas("out")["azar"]
    for _ in range(n):
        g.m.hasta(("out", a), tope=4000)
        s = m.w(0x8729)
        fin = m.w(m.z.sp)
        m.hasta(("out", fin))
        h = (s + 0x9248) & 0xFFFF
        bien += m.w(0x8729) == (h >> 3 | h << 13) & 0xFFFF
    return bien


def las_que_no_golpean():
    """Minax se hiere con cualquier arma: en la partida, con el faser (8). [(tecla, vida de Minax)]"""
    g = hasta(14950)
    r, v = [], None
    for i, t in enumerate(TS[14950:-1]):
        g.da(t)
        if g.g("sitio") != 3:
            continue
        w = [c[3] for c in g.cosas() if c[4] == 62]
        w = w[0] if w else 0
        if w != v:
            r.append((14950 + i, w, g.g("arma")))
            v = w
    return r


def anillo_a_uno():
    """Se tenian cinco RING; al comprarselo al viejo, queda uno."""
    g = hasta(10790)
    a = g.obj("RING")
    g.linea(TS[10790:10820])
    return a, g.obj("RING")


def pirata():
    """Montar en un barco pirata (puesto a mano debajo): se va en fragata y el pirata sigue. (transporte, cuantos piratas quedan)"""
    g = hasta(52)
    n = g.g("ultima") + 1
    x, y = g.xy
    g.m.pon(0x1ED + 8 * n, x, y, 72, 0, 47, 1, 0, 0)
    g.m.ponw(J.W["ultima"], n)
    g.m.pon(0x1ED + 8 * n + 8 + 4, 0)
    g.da("b")
    return g.g("transporte"), sum(1 for c in g.cosas() if c[4] == 47 and c[5] == 1)


def main():
    r = {}
    for f in (claves, proteccion, muerte, rumbo, nave_sin_traje, a_la_deriva, sol, campo_de_fuerza, azar_es_ese, anillo_a_uno, pirata, pasillos, las_que_no_golpean):
        r[f.__name__] = f()
        print(f.__name__, r[f.__name__], flush=True)
    for a in (35, 64, 65, 75):
        r["ladron_%d" % a] = ladron(a)
        print("ladron", a, r["ladron_%d" % a], flush=True)
    with open(os.path.join(M.RAIZ, "work", "pruebas.json"), "w", encoding="utf-8") as h:
        json.dump(r, h)


if __name__ == "__main__":
    main()
