#!/usr/bin/env python3
"""Todos los textos del disco, tal como salen en la pantalla, y su traduccion (tools/traducciones.tsv).

GEN, OUT, DNG y END guardan el hiragana y el katakana cambiados y los dan la vuelta al pintarlos, menos lo que va entre arrobas (pon_texto): aqui salen
como se ven. Un texto es una tira acabada en cero de las zonas de datos. Las frases de la gente estan aparte, cifradas, en HEAP19.DAT.

    textos.py lista         los textos, con el programa y la direccion
    textos.py comprueba     que todos los que hay tengan traduccion, y ninguna de sobra
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import letras  # noqa: E402
import programas as P  # noqa: E402

TSV = P.ruta("tools", "traducciones.tsv")


def vuelta(b):
    """Lo que hace pon_texto (OUT 0x89E8)."""
    o, quieto = bytearray(), False
    for c in b:
        if c == 0x40:
            quieto = not quieto
        elif quieto or c < 0xA6 or c == 0xB0 or c >= 0xDE:
            o.append(c)
        else:
            o.append(c ^ 0x20)
    return bytes(o)


def frases():
    """[(sitio, numero, texto)] de HEAP19.DAT: 17 bloques de 400 bytes, cada byte invertido y mas 0x68 (lee_textos, OUT 0x71CB). Lo que va
    detras del ultimo texto es relleno."""
    with open(P.ruta("work", "disco", "HEAP19.DAT"), "rb") as f:
        d = f.read()
    out = []
    for i in range(17):
        b = bytes(((c ^ 0xFF) + 0x68) & 0xFF for c in d[i * 400:i * 400 + 400])
        for k, t in enumerate(b.split(b"\0")[1:]):
            if len(t) > 2 and t[:1] != b"\x1a":
                out.append((i, k + 1, letras.lee(vuelta(t.split(b"\x1a")[0]))))
    return out


def inventario():
    """[(programa, direccion, bytes, texto como se ve)]"""
    out = []
    for n in P.PROGRAMAS:
        p = P.carga(n)
        with open(P.ruta("src", n + ".notes"), encoding="utf-8") as f:
            for ln in f:
                g = re.match(r"D 0x(\w+) 0x(\w+) txt_\w+  \"", ln)
                if g:
                    a, z = int(g[1], 16), int(g[2], 16)
                    b = p.b[a - P.ORG:z - P.ORG - 1]
                    if not b.strip():
                        continue
                    out.append((n, a, b, letras.lee(b if n == "command" else vuelta(b))))
    for s, k, t in frases():
        out.append(("heap19", s * 100 + k, b"", t))
    return out


def traducciones():
    out = {}
    if os.path.exists(TSV):
        with open(TSV, encoding="utf-8") as f:
            for i, ln in enumerate(f):
                if ln.startswith("#") or not ln.strip():
                    continue
                q = ln.rstrip("\n").split("\t")
                if len(q) != 3:
                    sys.exit("traducciones.tsv:%d: tres columnas" % (i + 1))
                out[q[0]] = (q[1], q[2])
    return out


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    l, tr = inventario(), traducciones()
    if sys.argv[1] == "lista":
        for n, a, _, s in l:
            print("%-8s %s  %s  |  %s" % (n, "0x%04X" % a if n != "heap19" else "%d.%d" % (a // 100, a % 100), s, tr.get(s, ("",))[0]))
        return 0
    hay = {s for _, _, _, s in l}
    faltan, sobran = [s for s in hay if s not in tr], [s for s in tr if s not in hay]
    for s in faltan[:20]:
        print("  sin traducir: " + s)
    for s in sobran[:20]:
        print("  no esta en el disco: " + s)
    print("  %d textos, %d distintos; %d sin traducir, %d de sobra" % (len(l), len(hay), len(faltan), len(sobran)))
    return 1 if faltan or sobran else 0


if __name__ == "__main__":
    sys.exit(main())
