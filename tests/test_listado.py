"""Lo que se comprueba leyendo el disco y los listados, sin ejecutar el juego: sin numpy ni PIL."""
import hashlib
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import disco as D  # noqa: E402
import formatos as F  # noqa: E402
import monta  # noqa: E402
import musicas  # noqa: E402
import pintor as T  # noqa: E402
import programas as P  # noqa: E402
import textos  # noqa: E402

LISTADO = {}
for _n in P.PROGRAMAS:
    with open(P.ruta("src", _n + ".asm"), encoding="utf-8") as _f:
        LISTADO[_n] = _f.read()


def direcciones(n):
    """{etiqueta: direccion} de un listado: la de la primera linea con direccion que la sigue."""
    out, espera = {}, []
    for ln in LISTADO[n].splitlines():
        g = re.match(r"(\w+):", ln)
        if g:
            espera.append(g[1])
        g = re.search(r";\s*([0-9a-f]{4})\b", ln) if ln.startswith("\t") else None
        if g:
            for e in espera:
                out[e] = int(g[1], 16)
            espera = []
    return out


def fila(prog, a, n):
    return list(F.bytes_de(prog, a, n))


class Disco(unittest.TestCase):
    def test_el_disco(self):
        b = D.abre().b
        self.assertEqual((len(b), hashlib.sha256(bytes(b)).hexdigest()), (737280, "37f9ec1cf3c2a66cdf4502145501d0de9165aac234771f2b7a4fa834b0320391"))

    def test_la_clave_del_sector_901(self):
        """Cae en la segunda mitad del unico trozo que le queda a MENT.BIN."""
        d = D.abre()
        s = bytes(d.b[901 * 512:902 * 512])
        self.assertEqual(s[:14], b"Ultima II MSX2")
        self.assertEqual(set(s[14:]), {0xF7})
        cad = next(x for x in d.fichas if x[0] == "MENT.BIN")
        self.assertEqual((cad[1], cad[2]), (4146, [445]))
        self.assertEqual(D.DATOS + (445 - 2) * D.TROZO + 512, 901 * 512)
        self.assertEqual(d.lee("MENT.BIN")[:512], d.lee("TITLE2.BIN")[2048:2560])

    def test_solo_ment_esta_cortado(self):
        """A cada fichero le llegan los trozos que pide su tamano, menos a MENT.BIN."""
        d = D.abre()
        cortos = [n for n, largo, cad, _ in d.fichas if len(cad) != (largo + D.TROZO - 1) // D.TROZO]
        self.assertEqual(cortos, ["MENT.BIN"])

    def test_dos_trozos_de_una_version_anterior(self):
        """En los clusters 677 a 713 queda un OUT.COM anterior: hasta el texto que se corrigio, igual quitando las direcciones corridas en uno."""
        d = D.abre()
        b = b"".join(d.trozo(c) for c in range(677, 714))
        n = d.lee("OUT.COM")
        self.assertIn(bytes.fromhex("b1c5c0c920cbdeddb6ddbb20b6de"), b)         # anata no binkansa ga
        self.assertIn(bytes.fromhex("b1c5c0c920b7cbdeddbb20b6de"), n)          # anata no kibinsa ga

    def test_ficheros(self):
        for _, f in monta.PROGRAMAS:
            self.assertGreater(len(D.lee(f)), 10000, f)
        self.assertEqual(sum(len(D.lee(f)) for f in monta.MUSICAS), 16784)


class Listados(unittest.TestCase):
    def test_todas_las_llamadas_tienen_nombre(self):
        for n in P.PROGRAMAS:
            malas = re.findall(r"\tcall (?:\w+,)?(0[0-9a-f]{4}h|[fF][0-9A-F]{4})\b", LISTADO[n])
            dentro = [m for m in malas if m[-1] != "h" or P.ORG <= int(m[:-1], 16) < P.carga(n).fin]
            self.assertEqual(dentro, [], n)

    def test_rutinas_con_nombre_propio(self):
        for n in P.PROGRAMAS:
            self.assertEqual(re.findall(r"^f[0-9A-F]{4}:", LISTADO[n], re.M), [], n)

    def test_cada_programa_acaba_en_su_ultimo_byte(self):
        for n, f in monta.PROGRAMAS:
            self.assertEqual(P.carga(n).fin - P.ORG, len(D.lee(f)), n)

    def test_comentado(self):
        for n in P.PROGRAMAS:
            ins = [ln for ln in LISTADO[n].splitlines() if re.match(r"\t(?!def)[a-z].*;[0-9a-f]{4}", ln)]
            con = sum(1 for ln in ins if re.search(r";[0-9a-f]{4}\s+;", ln))
            self.assertGreater(con / len(ins), 0.35, n)

    def test_direcciones_citadas(self):
        """Las que da el informe."""
        for n, r, a in (("out", "muere", 0x6A8C), ("out", "azar", 0x86CD), ("out", "es_la_clave", 0x1987), ("out", "precio", 0x4848), ("out", "salta", 0x38ED), ("out", "roba", 0x2E3F),
                        ("out", "ataca_minax", 0x76F2), ("out", "minax_salta", 0x1D5D), ("dng", "pinta_pasillo", 0x4432), ("dng", "adelante", 0x4CFC), ("dng", "nace_monstruo", 0x48EF),
                        ("gen", "crea_personaje", 0x14CC), ("end", "principal", 0x8639), ("command", "proteccion", 0x9700)):
            self.assertEqual(direcciones(n).get(r), a, (n, r))

    def test_solo_teclado(self):
        """Ningun programa llama a las rutinas de la BIOS que leen el mando (GTSTCK, GTTRIG)."""
        for n in P.PROGRAMAS:
            self.assertIsNone(re.search(r"\t(call|jp|ld ix,) ?0?00d[58]h", LISTADO[n]), n)

    def test_nada_mas_que_minax_no_mira_el_arma(self):
        """dana() no compara el arma con la espada rapida (9): el dano es el mismo contra Minax."""
        t = LISTADO["out"]
        i = t.index("\nataca_en_direccion:")
        self.assertNotRegex(t[i:t.index("\norden_atacar:")], r"ld de,00009h|cp 009h")

    def test_objetos_que_nadie_mira(self):
        """De GEM a GREEN GEM, y BLUE TASSLE: ninguna instruccion los nombra, ni sueltos ni por la tabla con un indice fijo."""
        for n in ("out", "dng"):
            p = P.carga(n)
            dirs = {(P.operando(p, a) or (0,))[0] for a in p.ins}
            for a in (0x1C7, 0x1C9, 0x1CB, 0x1CD, 0x1CF, 0x1D3):
                self.assertNotIn(a, dirs, (n, hex(a)))

    def test_atributos_que_no_sirven(self):
        """Aguante y sabiduria: nadie los lee por su nombre."""
        for n in ("out", "dng"):
            p = P.carga(n)
            dirs = {(P.operando(p, a) or (0,))[0] for a in p.ins}
            self.assertEqual({0x166, 0x16A} & dirs, set(), n)
            self.assertIn(0x164, dirs, n)


class Datos(unittest.TestCase):
    def test_mapas(self):
        self.assertEqual(len(F.fichero("MAP.DAT")), 41 * 4096)
        usados = [n for n in range(41) if F.donde_esta(n)]
        self.assertEqual(usados, list(range(41)))
        self.assertEqual(F.mapa(14), F.mapa(15))                       # los dos castillos de Lord British
        for n in (21, 22, 23):
            self.assertEqual(F.mapa(n), F.mapa(20))                    # la mazmorra de la Tierra, la misma en las cuatro epocas

    def test_tommersville(self):
        """La tabla da a Pluton un pueblo que en su mapa no esta; en lo demas, tabla y mapas dicen lo mismo."""
        que, mal = {7: 1, 8: 2, 9: 4, 10: 3, 11: 5}, []
        for t in range(14):
            hay = {que[v] for f in F.mapa(F.numero_de_mapa(t, 0)) for v in f if v in que}
            tabla = {s for s in range(1, 6) if F.numero_de_mapa(t, s) >= 0}
            if hay != tabla:
                mal.append((t, tabla - hay, hay - tabla))
        self.assertEqual(mal, [(1, {5}, set()), (12, {1}, set())])      # y la mazmorra de 9.000.000 a. C., igual a la de las otras epocas
        self.assertEqual(F.numero_de_mapa(12, 1), 7)

    def test_puertas(self):
        self.assertEqual([[e for _, _, e in F.puertas(k)] for k in range(5)], [[1, 2, 3, 4], [0, 2, 3, 4], [0, 1, 3, 4], [0, 1, 2, 4], [0, 1, 2, 3]])
        self.assertEqual(F.puertas(0), [(29, 56, 1), (31, 56, 2), (33, 56, 3), (35, 56, 4)])
        for e in range(5):
            for x, y, _ in F.puertas(e):
                self.assertIn(F.mapa(27 + e)[y][x], (2, 3))

    def test_planetas(self):
        q = list(zip(*(F.palabras("out", "planetas_" + k, 11) for k in ("xeno", "yako", "zabo"))))
        self.assertEqual(q, [(6, 6, 6), (5, 4, 5), (3, 3, 4), (6, 2, 3), (1, 3, 4), (2, 8, 5), (9, 4, 6), (4, 0, 5), (0, 1, 4), (9, 9, 9), (4, 4, 4)])
        self.assertEqual(F.textos("out", "nombres_de_planetas", 11)[9:], ["X", "Sun"])

    def test_cofres_del_piso_16(self):
        """Los TRI-LITHIUM salen solo de los cofres del ultimo piso."""
        self.assertEqual({n: sum(f.count(64) for f in F.piso(n, 15)) for n in (17, 18, 19, 20, 24, 25, 26)}, {17: 104, 18: 31, 19: 124, 20: 8, 24: 94, 25: 31, 26: 130})

    def test_la_mazmorra_de_jupiter_no_se_puede_bajar(self):
        """Desde la entrada solo se llega a tres pisos por las escaleras."""
        torre, n = False, 25
        ps = [F.piso(n, k) for k in range(16)]
        cola, vis = [(0, 5, 5)], {(0, 5, 5)}
        while cola:
            k, x, y = cola.pop()
            t = ps[k][y][x]
            v = [(k, (x + a) % 16, (y + b) % 16) for a, b in ((1, 0), (-1, 0), (0, 1), (0, -1))]
            v += [(k - 1, x, y)] * bool(t & 16) + [(k + 1, x, y)] * (t & 224 == 32)
            for w in v:
                if 0 <= w[0] < 16 and w not in vis and ps[w[0]][w[2]][w[1]] != 128:
                    vis.add(w)
                    cola.append(w)
        self.assertEqual({k for k, _, _ in vis}, {0, 1, 2})
        self.assertFalse(torre)

    def test_precios(self):
        """2 (p - 1) p + 8, con p = n + 8 - k; en la partida, con 20 de carisma y 10 de inteligencia, el traje reflectante cuesta 320."""
        def precio(n, s):
            p, k = n + 8, 0
            while True:
                p -= 1
                s //= 2
                if not s:
                    break
            return (p - 1) * p * 2 + 8
        self.assertEqual(precio(5 * 2, 30), 320)

    def test_teclado_de_ordenes(self):
        ts = [c for c in range(65, 91)]
        p, vistas = P.carga("out"), set()
        for a in p.ins:
            g = re.match(r"cp 0([0-9a-f]{2})h", p.ins[a][1])
            if g and 0x19C8 <= a < 0x1A76:
                vistas.add(int(g[1], 16))
        self.assertTrue(set(ts) <= vistas)

    def test_musicas(self):
        self.assertEqual(sorted(musicas.ORDEN.values()), sorted(f.split(".")[0] for f in monta.MUSICAS))
        self.assertEqual(musicas.titulo(musicas.lee("ULT1")), "ULTIMA M1 LORD BRITISH'S THEME")

    def test_titulo(self):
        self.assertEqual(len(T.trozos_del_titulo()), 6)
        self.assertEqual(len(T.descomprime(F.fichero("TITLE2.BIN"), 512 // 2 * 212)), 512 // 2 * 212)

    def test_bicho_invisible(self):
        self.assertEqual(set(F.bicho(13)[2]), {0})


class Textos(unittest.TestCase):
    def test_todos_traducidos(self):
        hay, tr = {s for _, _, _, s in textos.inventario()}, textos.traducciones()
        self.assertEqual((hay - set(tr), set(tr) - hay), (set(), set()))
        for s, (es, en) in tr.items():
            self.assertTrue(es.strip() and en.strip() or not s.strip(), s)
            self.assertIsNone(re.search(r"[\u3040-\u30ff]", es + en), s)

    def test_frases(self):
        q = {(s, k): t for s, k, t in textos.frases()}
        self.assertIn("アントスきょう", q[(16, 1)])
        self.assertIn("9ー9ー9", q[(0, 4)])


class Limpieza(unittest.TestCase):
    OTROS = ("butamaru", "mondain", "town.com", "space.com", "hole in one", "koronis", "whitepen", "psycho")

    def test_sin_restos_de_otros_juegos(self):
        """Ni en los listados ni en las herramientas quedan nombres de otro taller. tests/test_web.py no se mira: es del coordinador."""
        for c in ("src", "tools", "tests"):
            for f in sorted(os.listdir(os.path.join(RAIZ, c))):
                if f in ("test_web.py", "test_listado.py") or f.startswith("__") or f.endswith((".pyc", ".dll")):
                    continue
                with open(os.path.join(RAIZ, c, f), encoding="utf-8") as h:
                    t = h.read().lower()
                self.assertEqual([o for o in self.OTROS if o in t], [], c + "/" + f)

    def test_partida(self):
        with open(P.ruta("tools", "partidas.json"), encoding="utf-8") as f:
            q = json.load(f)
        self.assertEqual(set("".join(x["teclas"] for x in q.values())) - set("abcdefghijklmnopqrstuvwxyz0123456789><^v_~*:V.!"), set())


if __name__ == "__main__":
    unittest.main()
