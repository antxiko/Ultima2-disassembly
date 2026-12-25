#!/usr/bin/env python3
"""Las imagenes fijas, dibujadas todas desde los ficheros del disco (tools/formatos.py y tools/pintor.py). Un punto de SCREEN 7 es el doble de alto que
de ancho: las de tamano natural se dan con las filas dobladas.

    imagenes.py CARPETA
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pintor as T  # noqa: E402
from PIL import Image, ImageDraw  # noqa: E402

PAL = F.paleta()                                                       # la de la presentacion
PAL_M = F.paleta_en("out", 0x8331)                                     # la del mundo
PAL_DG = F.paleta_en("dng", 0x7488)
PAL_F = F.paleta_en("end", 0x9311)
BICHOS = ["montaraz", "rata_gigante", "murcielago", "arana", "vibora", "orco", "cubo_gelatinoso", "cofre", "minotauro", "reptador", "gremlin", "ojos_errantes", "lich", "acechador_invisible", "balron"]
GENTE = [("monstruo_marino", 52), ("orco", 54), ("demonio", 56), ("diablo", 58), ("balron", 60), ("minax", 62), ("guardia", 64), ("bufon", 66), ("mercader", 68), ("princesa", 70), ("rey", 72),
         ("guerrero", 74), ("clerigo", 76), ("mago", 78), ("ladron", 80), ("trol", 82), ("esqueleto", 84), ("ent", 86), ("tortuga_dragon", 88), ("caballero_oscuro", 90), ("nigromante", 92),
         ("montaraz_maligno", 94), ("fantasma", 96)]
MAPAS = {27: "mundo_leyendas", 28: "mundo_9000000ac", 29: "mundo_1423ac", 30: "mundo_2008", 31: "mundo_2112", 32: "planeta_mercurio", 33: "planeta_venus", 34: "planeta_marte", 35: "planeta_jupiter",
         36: "planeta_saturno", 37: "planeta_urano", 38: "planeta_neptuno", 39: "planeta_pluton", 40: "planeta_x", 0: "pueblo_baradins_towne", 1: "pueblo_le_jester", 2: "pueblo_port_bonifice",
         3: "pueblo_pirates_harbour", 4: "pueblo_jupiter_village", 5: "pueblo_new_jester", 6: "pueblo_computer_camp", 7: "pueblo_tommersville", 8: "ciudad_towne_linda", 9: "ciudad_new_san_antonio",
         10: "ciudad_mars_towne", 11: "ciudad_towne_makler", 12: "ciudad_towne_basko", 13: "castillo_de_minax", 14: "castillo_lord_british", 16: "castillo_ozys_place"}
HUECOS = {17: "torre_1423ac", 18: "torre_2008", 19: "torre_jupiter", 20: "mazmorra_de_la_tierra", 24: "mazmorra_mercurio", 25: "mazmorra_jupiter", 26: "mazmorra_pluton"}


def im(d, pal=PAL_M, z=1, alto=2):
    an, al, b = d[:3] if isinstance(d, tuple) else (d.an, d.al, bytes(d.b))
    i = Image.new("P", (an, al))
    i.putpalette([c for x in F.rgb(pal) for c in x])
    i.putdata(b)
    return i.convert("RGB").resize((an * z, al * z * alto), 0)


def fila(ims, sep=6, fondo=(40, 40, 40), por=None):
    por = por or len(ims)
    w, h = max(i.width for i in ims), max(i.height for i in ims)
    fs = (len(ims) + por - 1) // por
    r = Image.new("RGB", (por * (w + sep) + sep, fs * (h + sep) + sep), fondo)
    for k, i in enumerate(ims):
        r.paste(i, (sep + k % por * (w + sep), sep + k // por * (h + sep)))
    return r


def gif(ims, ruta, ms):
    ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=ms, loop=0)


def sobre(n, fondo=(0, 0, 0), z=4):
    return im(F.casilla(n), z=z)


def mapa(n):
    """Un mapa a tamano natural (1536 x 2048), con su gente; en las epocas, las cuatro posiciones de la puerta del tiempo."""
    g = [(x, y, c) for x, y, v, c, q in F.cosas(n)] if n < 17 or n == 27 else []
    i = im(T.plano(n, g))
    if 27 <= n <= 31:
        d = ImageDraw.Draw(i)
        for k, (x, y, e) in enumerate(F.puertas(n - 27)):
            i.paste(im(F.casilla(43)), (x * 24, y * 32))
            d.rectangle((x * 24 - 2, y * 32 - 2, x * 24 + 25, y * 32 + 33), outline=(255, 255, 0), width=2)
    return i


def pisos(n, z=12):
    """Los 16 pisos desde arriba. Los colores son nuestros: el juego no tiene este dibujo salvo el de la orden V, de un piso cada vez."""
    col = {0: (24, 24, 24), 128: (170, 170, 190), 192: (170, 110, 40), 224: (120, 80, 170), 64: (255, 220, 0), 16: (40, 190, 80), 32: (50, 110, 240), 48: (0, 220, 220)}
    w = 16 * z
    r = Image.new("RGB", (4 * (w + 12) + 12, 4 * (w + 28) + 12), (60, 60, 60))
    d = ImageDraw.Draw(r)
    for k in range(16):
        x0, y0 = 12 + k % 4 * (w + 12), 24 + k // 4 * (w + 28)
        d.text((x0, y0 - 13), "%d" % (k + 1), fill=(255, 255, 255))
        for y, f in enumerate(F.piso(n, k)):
            for x, v in enumerate(f):
                d.rectangle((x0 + x * z, y0 + y * z, x0 + x * z + z - 2, y0 + y * z + z - 2), fill=col[v])
    return r


def main():
    c = sys.argv[1]
    os.makedirs(c, exist_ok=True)
    g = lambda i, n: (i.save(os.path.join(c, n + ".png")), print(n, i.size, flush=True))    # noqa: E731
    g(im(T.titulo(), PAL), "titulo")
    ims = [im(T.titulo(k), PAL) for k in range(7)]
    gif([ims[0]] + ims[1:] + [ims[0]], os.path.join(c, "titulo_relampago.gif"), [1500] + [60] * 6 + [400])
    g(im(T.origen(5), PAL).crop((88, 4, 424, 182)), "logotipo_origin")
    letras = []
    b = F.fichero("FONT.BIN")
    for n in range(256):
        letras.append(im((16, 8, bytes(7 if b[n * 16 + i] >> (7 - j) & 1 else 0 for i in range(16) for j in range(8)))))
    g(fila(letras, 4, por=16), "letras")
    g(im(F.dibujo("MSXTILES.BIN"), z=2), "casillas")
    g(im(F.dibujo("SKULL.BIN"), z=2), "calavera")
    for n, k in GENTE:
        gif([sobre(k), sobre(k + 1)], os.path.join(c, "gente_%s.gif" % n), 400)
    g(fila([sobre(k, z=3) for _, k in GENTE], por=8), "gente_todos")
    g(fila([sobre(k) for k in (46, 47, 48, 49)]), "transportes")
    g(fila([sobre(k) for k in (74, 76, 78, 80)]), "jugador_por_oficio")
    for n, k in enumerate(BICHOS):
        if n != 13:                                                    # el acechador invisible: su dibujo esta vacio
            g(im(F.bicho(n), PAL_DG, z=4), "mazmorra_%02d_%s" % (n, k))
    g(fila([im(F.bicho(n), PAL_DG, z=2) for n in range(15)], por=5), "mazmorra_todos")
    for n, k in ((15, "escalera_sube"), (16, "escalera_baja")):
        l = T.Lienzo()
        T.figura(l, n, 1)
        T.figura(l, 17, 1)
        g(im(l, PAL_DG).crop((128, 16, 384, 304)), k)
    for n, k in MAPAS.items():
        i = mapa(n)
        g(i, k + "_real")
        g(i.resize((768, 1024), Image.BOX), k)
    for n, k in HUECOS.items():
        g(pisos(n), k)
    l = T.Lienzo()
    l.b = bytearray(F.cuatro_bits(F.fichero("U2MEND12.PIC")))
    l.al = len(l.b) // 512
    g(im(l, PAL_F), "final_1_castillo_en_llamas")
    for n, k in enumerate(("2_lord_british", "3_dia", "4_atardecer", "5_noche")):
        g(im(F.escena(n), PAL_F, z=2), "final_" + k)


if __name__ == "__main__":
    main()
