#!/usr/bin/env python3
"""Los GIF: la partida de tools/partidas.json jugada por el propio juego en nuestra maquina, con las teclas y sin tocar la memoria. Cada imagen es lo
que se ve cuando el juego vuelve a mirar el teclado, y dura lo que de verdad ha tardado (con un tope, que se dice en ESCENAS).

    escenas.py CARPETA [otras [nombres]]     con otras, solo las que no son de la partida
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import jugador as J  # noqa: E402
import partida as P  # noqa: E402

# nombre: (primera tecla, ultima, tope en milisegundos por imagen)
ESCENAS = {
    "crear_personaje": (3, 50, 500), "primeros_pasos": (52, 97, 400), "puerta_del_tiempo": (108, 117, 900), "robar_armas": (263, 345, 300), "hotel_california": (466, 548, 400),
    "ladron_y_guardias": (925, 985, 350), "avion": (5874, 5963, 250), "lord_british": (7318, 7373, 350), "robar_comida": (7478, 7514, 400), "puerta_en_avion": (7540, 7556, 700),
    "lanzadera_y_salto": (8919, 8942, 1500), "planeta_x": (9186, 9224, 250), "bendicion_de_antos": (9466, 9486, 1500), "vuelta_a_la_tierra": (9696, 9718, 1500), "anillo": (10794, 10817, 900),
    "camino_del_castillo": (14905, 14961, 300), "minax": (15064, 15092, 900), "golpe_final": (16997, 17011, 1200),
}


def guarda_gif(fs, ruta):
    """[(imagen, milisegundos)]; junta las iguales."""
    from PIL import Image
    ims, ds = [], []
    for i, d in fs:
        if ims and ims[-1].tobytes() == i.tobytes():
            ds[-1] += d
        else:
            ims.append(i)
            ds.append(d)
    q = [i.resize((512, 424), 0).quantize(32, method=Image.Quantize.FASTOCTREE, dither=0) for i in ims]
    q[0].save(ruta, save_all=True, append_images=q[1:], duration=[max(20, min(65000, d)) for d in ds], loop=0, optimize=True)
    print("%-28s %3d imagenes, %5.1f s, %4d KB" % (os.path.basename(ruta), len(q), sum(ds) / 1000, os.path.getsize(ruta) // 1024), flush=True)


def presentacion(c):
    """De encender al titulo: los creditos, el logotipo que se funde y se abre, y el rayo. Y, si no se toca nada, la pantalla de las marcas."""
    p = P.Partida(arranca=False)
    m = p.m
    a = P.notas("command")
    m.hasta(("command", a["creditos"]), tope=2000)
    fs = []
    for _ in range(620):
        m.corre(12)
        fs.append((m.foto(), 100))
    guarda_gif(fs, os.path.join(c, "presentacion.gif"))


def final(c, p):
    """Desde la ultima tecla: el castillo se deshace, el cuento y los creditos."""
    m, fs = p.m, []
    m.toca(" ")
    while len(fs) < 1500:
        m.corre(18)
        fs.append((m.foto(), 120))
        if m.z.pc == P.FIN:
            break
    m.corre(30)
    fs.append((m.foto(), 4000))
    guarda_gif(fs, os.path.join(c, "final.gif"))


def rueda(g, f, tope, despues=0):
    """[(imagen, ms)] de cada tecla que da f(g); con despues, sigue esos cuadros mas sin tocar nada."""
    e, k, fs = g.guarda(), len(g.teclas), []
    f(g)                                                               # primero a ciegas, que las busquedas dan marcha atras; luego, sus teclas
    ts = g.teclas[k:]
    if ts:
        g.repon(e)
    for t in ts:
        q = g.m.cuadro
        g.da(t)
        fs.append((g.m.foto(), max(60, min(tope, int((g.m.cuadro - q) * 1000 / 60)))))
    for _ in range(despues // 6):
        g.m.corre(6)
        fs.append((g.m.foto(), 100))
    return fs


def otras(c, solo=None):
    """Lo que la partida no ensenia, a partir de ella y con otras teclas. Tocan la memoria solo la muerte (la comida, a cero) y la nave que explota (la armadura)."""
    def torre(g):
        g.linea(P.partidas()["torre"]["teclas"])

    def sin_comida(g):
        g.m.ponw(J.W["comida"], 0)
        g.m.toca(" ")

    def con_ropa(g):
        g.m.ponw(J.W["armadura"], 1)
        g.m.toca("l")

    def plano(g):
        g.linea("V_")

    ts = P.partidas()["completa"]["teclas"]
    for n, k, f, tope, sigue in (("torre", 11311, torre, 350, 0), ("muerte", 11311, sin_comida, 900, 2400), ("nave_que_explota", 8931, con_ropa, 1500, 4200),
                                 ("mirar_con_el_yelmo", 7376, plano, 2500, 0), ("estado", 11311, lambda g: g.linea("z__"), 2500, 0),
                                 ("clave_fuerza", 52, lambda g: g.linea("____jf2a<ja<!_____z"), 1500, 60)):
        if solo and n not in solo:
            continue
        g = J.Jugador()
        g.linea(ts[:k])
        guarda_gif(rueda(g, f, tope, sigue), os.path.join(c, n + ".gif"))


def main():
    c = sys.argv[1]
    if len(sys.argv) > 2:
        return otras(c, sys.argv[3:])
    os.makedirs(c, exist_ok=True)
    presentacion(c)
    p = P.Partida()
    ts = P.partidas()["completa"]["teclas"]
    abiertas = {}
    for i, t in enumerate(ts[:-1]):
        q = p.m.cuadro
        p.da(t)
        for n, (a, z, tope) in ESCENAS.items():
            if a <= i <= z:
                ms = min(tope, int((p.m.cuadro - q) * 1000 / 60))
                abiertas.setdefault(n, []).append((p.m.foto(), max(60, ms)))
                if i == z:
                    guarda_gif(abiertas.pop(n), os.path.join(c, n + ".gif"))
    final(c, p)
    otras(c)


if __name__ == "__main__":
    main()
