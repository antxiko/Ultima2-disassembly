#!/usr/bin/env python3
"""El que juega la partida entera: lee la memoria para saber donde esta cada cosa, prueba en una copia de la maquina lo que puede hacer y se queda
con lo que mejor sale. A la partida solo llegan teclas: el resultado es una tira de ellas (tools/partidas.json), que se repite sin este programa.

El azar del juego no se toca; se le deja correr: cada vuelta sin tocar nada (un punto en la tira) lo cambia si hay alguien moviendose a la vista.
"""
import collections
import heapq
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P  # noqa: E402

DIR = {"<": (-1, 0), ">": (1, 0), "^": (0, -1), "v": (0, 1)}
OBJ = ["RING", "WAND", "STAFF", "BOOTS", "CLOAK", "HELM", "GEM", "ANKH", "RED GEM", "SKULL KEY", "GREEN GEM", "BRASS BUTTON", "BLUE TASSLE", "STRANGE COIN", "GREEN IDOL", "TRI-LITHIUM"]
ATR = ["fuerza", "agilidad", "aguante", "carisma", "sabiduria", "inteligencia"]
W = {"epoca": 0x160, "vida": 0x16E, "comida": 0x170, "exp": 0x172, "oro": 0x174, "transporte": 0x17D, "arma": 0x17F, "armadura": 0x181, "planeta": 0x1E1, "bendicion": 0x1E7, "turnos": 0x1E9,
     "sitio": 0x16DB, "antorchas": 0x1DB, "llaves": 0x1DD, "herramientas": 0x1DF, "luz": 0x16E0, "parado": 0x16E2, "pies": 0x16E4, "manos": 0x16E6, "sueno": 0x16E8, "ultima": 0x3EF}


class Jugador(P.Partida):
    halo = 0
    visto, de_antes = {}, None
    peso_vida = 3.0
    monedas = False                                                    # gastar las STRANGE COIN para que nadie se mueva
    prisa = False                                                      # con vida de sobra no hace falta buscar tanto
    # ------------------------------------------------------------ lo que se sabe
    def g(self, n):
        v = self.m.w(W[n])
        return v - 65536 if v > 32767 else v

    def obj(self, n):
        return self.m.w(0x1BB + 2 * OBJ.index(n))

    def atr(self, n):
        return self.m.w(0x162 + 2 * ATR.index(n))

    @property
    def xy(self):
        return self.m.lee(0x16DE), self.m.lee(0x16DF)

    def cosas(self):
        """[(numero, x, y, vida, clase, conducta)]"""
        n = min(self.g("ultima"), 63)
        b = self.m.lee(0x1ED, 8 * (n + 1))
        return [(i, b[8 * i], b[8 * i + 1], b[8 * i + 2] | b[8 * i + 3] << 8, b[8 * i + 4], b[8 * i + 5]) for i in range(1, n + 1) if b[8 * i + 4]]

    def mapa(self):
        return self.m.lee(0x3F1, 4096)

    def dice(self):
        q = {k: self.g(k) for k in ("epoca", "planeta", "sitio", "vida", "comida", "exp", "oro", "transporte", "arma", "armadura", "llaves", "herramientas", "antorchas")}
        q["xy"] = self.xy
        q["atr"] = [self.m.w(0x162 + 2 * i) for i in range(6)]
        q["obj"] = {o: self.obj(o) for o in OBJ if self.obj(o)}
        q["teclas"] = len(self.teclas)
        return q

    # ------------------------------------------------------------ probar
    def prueba(self, ts, valor):
        """Lo que vale dar esas teclas, sin darlas."""
        g = self.guarda(True)
        try:
            self.da(*ts)
            v = valor(self)
        except RuntimeError:
            v = None
        self.repon(g)
        return v

    def elige(self, opciones, valor, basta=None):
        """Prueba cada tira de teclas y da la mejor; basta: el valor con el que ya no se busca mas. Devuelve el valor, o None si ninguna vale."""
        mejor = None
        for ts in opciones:
            v = self.prueba(ts, valor)
            if v is not None and (mejor is None or v > mejor[0]):
                mejor = v, ts
                if basta is not None and v >= basta:
                    break
        if mejor is None:
            return None
        self.da(*mejor[1])
        return mejor[0]

    def hasta_que(self, ts, sale, veces=60, espera="."):
        """La misma orden, dejando correr el azar delante lo que haga falta para que salga."""
        for k in range(veces):
            if self.prueba([espera] * k + list(ts), lambda s: 1 if sale(s) else None):
                self.da(*([espera] * k + list(ts)))
                return k
        return None

    # ------------------------------------------------------------ caminos por el mundo y los sitios
    def pasa(self, t):
        """Si se puede pisar el terreno t yendo como se va, y lo que cuesta."""
        tr = self.g("transporte")
        if tr == 2:
            return 1 if t == 0 or t >= 100 else None
        if t == 43:
            return 60                                                  # la puerta del tiempo: solo si se va a ella
        if t in (0, 4) or t >= 100 or 13 <= t < 44 or t > 45:
            return None
        if t == 5:
            return 1 if self.obj("RING") else None
        if t == 1:
            return 6 if tr in (0, 2) else None
        if t == 3 and tr == 3:
            return None
        return 1

    def distancias(self, metas, evita=()):
        """{casilla: lo que cuesta ir desde ella a la meta}. Las puertas cerradas cuentan si hay llaves; los que estorban, tambien, mas caros."""
        m = self.mapa()
        redondo = self.g("sitio") == 0
        gente = {(x, y): 12 for _, x, y, _, c, q in self.cosas() if c >= 52}
        gente.update({(x, y): 3 for _, x, y, _, c, q in self.cosas() if c < 52 and self.g("transporte")})
        if self.halo:                                                  # lejos de todos: a su lado pegan y a dos casillas hechizan
            for _, x, y, _, c, q in self.cosas():
                if c >= 52:
                    for a in range(-2, 3):
                        for b in range(-2, 3):
                            z = ((x + a) & 63, (y + b) & 63)
                            gente[z] = gente.get(z, 0) + (self.halo if max(abs(a), abs(b)) == 1 else self.halo // 2 if a or b else 30)
        d, cola = {}, [(0, z) for z in metas if self.pasa(m[z[1] * 64 + z[0]]) is not None or z == self.xy]
        for _, z in cola:
            d[z] = 0
        while cola:
            k, (x, y) = heapq.heappop(cola)
            if k > d[(x, y)]:
                continue
            t = m[y * 64 + x]
            aqui = self.pasa(t)
            if aqui is None:
                if t == 51 and self.g("llaves"):
                    aqui = 4
                else:
                    continue
            aqui += gente.get((x, y), 0)
            for dx, dy in DIR.values():
                a, b = x + dx, y + dy
                if redondo:
                    a, b = a & 63, b & 63
                elif not (0 <= a < 64 and 0 <= b < 64):
                    continue
                if (a, b) in evita:
                    continue
                if t == 51 and dy:                                     # las puertas solo se abren al este y al oeste
                    continue
                if k + aqui < d.get((a, b), 1 << 30):
                    d[(a, b)] = k + aqui
                    heapq.heappush(cola, (k + aqui, (a, b)))
        return d

    def vale(self, d, ini):
        """Lo que vale el estado de ahora frente al de antes, camino de donde diga d."""
        i = d.get(self.xy)
        if self.g("sitio") != ini["sitio"] or i is None or self.donde != ini["donde"] or self.g("epoca") != ini["epoca"]:
            return None
        v = -10 * i - 4 * min(self.visto.get(self.xy, 0), 12)          # para no ir y venir entre dos caminos iguales
        if self.g("vida") <= 0:
            return None
        v += self.peso_vida * (self.g("vida") - ini["vida"])
        v -= 25 * (max(0, self.g("pies") - ini["pies"]) + 3 * max(0, self.g("manos") - ini["manos"]) + 5 * max(0, self.g("sueno") - ini["sueno"]))
        v += 2 * (self.g("oro") - ini["oro"]) + 60 * (self.g("exp") - ini["exp"])
        v += 2.0 * max(-20, self.quitado(ini["enemigos"])) + 0.1 * (self.g("comida") - ini["comida"])
        for o, k in (("RING", 500), ("BRASS BUTTON", 500), ("TRI-LITHIUM", 500), ("STRANGE COIN", 100), ("HELM", 5), ("GREEN IDOL", 200)):
            v += k * (self.obj(o) - ini[o])
        return v - min(5, (self.m.cuadro - ini["cuadro"]) / 60)

    def enemigos(self):
        """La vida que les queda a todos: baja al pegar a alguno."""
        return [v for _, a, b, v, c, q in self.cosas() if c >= 52] if self.donde == "out" else []

    def quitado(self, antes):
        a = self.enemigos()
        return min(sum(antes) - sum(a[:len(antes) - (len(a) < len(antes))]), 120) if len(a) >= len(antes) - 1 else 0

    def foto_ini(self):
        r = {k: self.g(k) for k in W}
        r.update({o: self.obj(o) for o in OBJ})
        r["enemigos"], r["cuadro"], r["donde"] = self.enemigos(), self.m.cuadro, self.donde
        return r

    def al_lado(self, dentro=1):
        """Las direcciones en que hay alguien que pega."""
        x, y = self.xy
        r = []
        for k, (dx, dy) in DIR.items():
            for _, a, b, v, c, q in self.cosas():
                if (a, b) == ((x + dx) & 63, (y + dy) & 63) and c >= 52 and q != 64:
                    r.append((k, c, q, v))
        return r

    def a_punto(self, metas, tope=3000, final=None, pelea=True, evita=()):
        """Anda hasta una de las metas (o al lado, con final). Si alguien estorba o ataca, pelea."""
        metas = [metas] if isinstance(metas, tuple) else list(metas)
        if metas != self.de_antes:
            self.de_antes, self.visto = metas, {}
        n = 0
        while n < tope:
            n += 1
            if self.xy in metas:
                return True
            if self.monedas and self.g("parado") < 2 and self.obj("STRANGE COIN"):
                self.da("n")
                continue
            if self.g("sueno"):                                        # dormido no se mira el teclado: se espera a despertar
                self.da(".")
                continue
            d = self.distancias(metas, evita)
            if self.xy not in d:
                return False
            x, y = self.xy
            self.visto[(x, y)] = self.visto.get((x, y), 0) + 1
            ini = self.foto_ini()
            op, m = [], self.mapa()
            ene = self.al_lado()
            mal = [e for e in ene if e[2] in (1, 2)]
            for k, (dx, dy) in sorted(DIR.items(), key=lambda q: d.get(((x + q[1][0]) & 63, (y + q[1][1]) & 63), 1 << 20)):
                a, b = (x + dx) & 63, (y + dy) & 63
                if (a, b) not in d:
                    continue
                if m[b * 64 + a] == 51:
                    if dx and self.g("llaves") and d[(a, b)] < d[(x, y)] and not op:
                        op.append(["u", k])
                    continue
                op.append([k])
            if op and op[0][0] == "u" and not mal:
                self.da(*op[0])
                continue
            if self.g("sueno") or self.g("pies"):
                op = [["_"]]
            pega = [["a", e[0]] for e in ene if pelea and (e[2] in (1, 2) or d.get(((x + DIR[e[0]][0]) & 63, (y + DIR[e[0]][1]) & 63), 1 << 20) < d[(x, y)] and (e[1] != 64 or op and op[0] == [e[0]]))]
            if (mal or pega and not self.g("manos")) and (pelea or not op):
                op = pega + op[:2]
                op = [["."] * k + o for k in range(0, 5 if self.prisa else 18, 2) for o in op]
                self.elige(op, lambda s: s.vale(d, ini), basta=-10 * d[(x, y)] + 40)
                continue
            # sin nadie al lado: el primer paso que acerque sin que pase nada
            v0 = -10 * d[(x, y)]
            if self.g("transporte") == 1 and op and self.g("sitio") == 0:   # a caballo no se para: los monstruos andan la mitad
                op = [o for o in op if len(o) == 1]
                if self.elige(op, lambda s: s.vale(d, ini), basta=v0 + 5) is None:
                    return False
                continue
            if self.elige(op + [["."] + o for o in op[:2]] + [["_"]], lambda s: s.vale(d, ini), basta=v0 + 5) is None:
                return False
        return False


    # ------------------------------------------------------------ las cosas que se hacen
    def puerta(self, x, y):
        """Cruza la puerta del tiempo que sale en (x, y): se espera al lado."""
        if abs(self.xy[0] - x) + abs(self.xy[1] - y) != 1:
            v = [((x + a) & 63, (y + b) & 63) for a, b in DIR.values()]
            m = self.mapa()
            if not self.a_punto([(a, b) for a, b in v if self.pasa(m[b * 64 + a]) is not None and m[b * 64 + a] != 43]):
                return False
        k = [q for q, (a, b) in DIR.items() if ((self.xy[0] + a) & 63, (self.xy[1] + b) & 63) == (x, y)][0]
        ep = self.g("epoca")
        for _ in range(200):
            if self.mapa()[y * 64 + x] == 43:
                self.da(k)
                if self.g("epoca") != ep:
                    return True
                continue
            self.turno()
        return False

    def turno(self):
        """Deja pasar un turno, o se defiende."""
        ini = self.foto_ini()
        d = {self.xy: 0}
        op = [["_"]] + [["a", e[0]] for e in self.al_lado() if e[2] in (1, 2)]
        op = [["."] * k + o for k in range(5 if len(op) > 1 else 1) for o in op]
        if self.elige(op, lambda s: s.vale(d, ini)) is None:
            self.da("_")

    def entra(self, x, y):
        s = self.g("sitio")
        if not self.a_punto((x, y)):
            return False
        self.da("e")
        for _ in range(20):
            if self.g("sitio") != s:
                return True
            self.da(".")
        return False

    def sale(self):
        """Fuera del pueblo, por el borde mas cercano."""
        m = self.mapa()
        b = [(i, j) for i in range(64) for j in range(64) if (i in (0, 63) or j in (0, 63)) and self.pasa(m[j * 64 + i]) is not None]
        q = self.distancias([self.xy])
        d = min((q.get(z, 1 << 20), z) for z in b)
        if not self.a_punto(d[1]):
            return False
        x, y = self.xy
        self.da("<" if x == 0 else ">" if x == 63 else "^" if y == 0 else "v")
        return self.g("sitio") == 0


    def roba(self, que):
        """Se pone delante de un mostrador con el tendero al otro lado y roba hasta que sale lo que se quiere (que(self) es cierto)."""
        for _ in range(60):
            m, me = self.mapa(), {(x, y) for _, x, y, _, c, _ in self.cosas() if c == 68}
            si = {}
            for (x, y) in me:
                for k, (dx, dy) in DIR.items():
                    a, b, u, w = x - dx, y - dy, x - 2 * dx, y - 2 * dy
                    if 0 <= u < 64 and 0 <= w < 64 and 15 <= m[b * 64 + a] < 43 and self.pasa(m[w * 64 + u]) is not None and que.zona(u, w):
                        si[(u, w)] = k
            if self.xy in si:
                ts = ["s", si[self.xy]]
                if self.hasta_que(ts, que, 40) is not None:
                    return True
                self.turno()
                continue
            d = {z: self.distancias([z]).get(self.xy) for z in si}
            d = {z: v for z, v in d.items() if v is not None}
            if d:
                z = min(d, key=d.get)
                self.a_punto(z, tope=1 if d[z] > 30 else 30)
                if d[z] > 30:
                    self.a_punto(z)
            else:
                self.turno()
        return False

    def junto_a(self, x, y, evita=()):
        """Al lado de la casilla (x, y); devuelve hacia donde queda."""
        m = self.mapa()
        v = [((x - a), (y - b)) for a, b in DIR.values() if 0 <= x - a < 64 and 0 <= y - b < 64]
        v = [(a, b) for a, b in v if self.pasa(m[b * 64 + a]) is not None]
        if not self.a_punto(v, evita=evita):
            return None
        return [k for k, (a, b) in DIR.items() if (self.xy[0] + a, self.xy[1] + b) == (x, y)][0]

    def ofrece(self, conducta, cien, sale=None):
        """Da dinero al que tiene esa conducta (129 a 132)."""
        for _ in range(200):
            c = [q for q in self.cosas() if q[5] == conducta]
            if not c:
                return False
            k = self.junto_a(c[0][1], c[0][2])
            if k is None:
                return False
            if sale is None:
                self.da("o", k, str(cien))
                return True
            if self.hasta_que(["o", k, str(cien)], sale, 60) is not None:
                return True
            self.turno()
        return False

    def guardia_cerca(self, n):
        x, y = self.xy
        return any(c == 64 and q == 1 and max(abs(a - x), abs(b - y)) <= n for _, a, b, v, c, q in self.cosas())

    def mata(self, quien, botin=None, tope=400, huye=0):
        """Va a por el mas cercano de los que cumplen quien(cosa) y lo mata; con botin, el ultimo golpe se da cuando deja eso."""
        for _ in range(tope):
            c = [q for q in self.cosas() if quien(q)]
            if not c or huye and self.guardia_cerca(huye):
                return False
            m = self.mapa()
            d = {z: k for z, k in self.distancias([self.xy]).items() if self.pasa(m[z[1] * 64 + z[0]]) is not None}
            lejos = {q: min([d.get(((q[1] + a) & 63, (q[2] + b) & 63), 1 << 20) for a, b in DIR.values()]) for q in c}
            c = sorted([q for q in c if lejos[q] < 1 << 20], key=lambda q: lejos[q] + (q[3] + 21) // 22 * 2)
            if not c:
                return False
            ya = [q for q in c if q[0] == getattr(self, "presa", 0) and lejos[q] < lejos[c[0]] + 12]
            self.presa, x, y, v, cl, co = ya[0] if ya and lejos[c[0]] > 1 else c[0]
            k = [k for k, (a, b) in DIR.items() if ((self.xy[0] + a) & 63, (self.xy[1] + b) & 63) == (x, y)]
            if not k:
                m = self.mapa()
                v2 = [((x - a) & 63, (y - b) & 63) for a, b in DIR.values()]
                v2 = [(a, b) for a, b in v2 if self.pasa(m[b * 64 + a]) is not None and m[b * 64 + a] != 43]
                if not self.a_punto(v2, tope=1):
                    if not any(self.xy in self.distancias([z]) for z in v2):
                        return False
                continue
            n, ini = len(self.cosas()), self.foto_ini()

            def valor(s):
                if len(s.cosas()) < n and botin and not botin(s):
                    return None
                q = s.vale({s.xy: 0}, ini)
                return q if q is None else q + (50 if len(s.cosas()) < n else 0)
            op = [["."] * i + ["a", k[0]] for i in range(0, 56 if botin and v < 60 else 20, 2)] + [["_"]]
            if self.elige(op, valor) is None:
                self.da("_")
            if len(self.cosas()) < n and (botin is None or botin(self)):
                return True
        return False


    def caza(self, cond, tope=2000, quiere=None, casa=None):
        """Espera monstruos en el mundo y los mata hasta que cond(self); quiere(self) dice cuanto vale lo que sueltan."""
        for _ in range(tope):
            if cond(self):
                return True
            if self.g("sueno"):
                self.da(".")
                continue
            x, y = self.xy
            ini = self.foto_ini()
            ene = [e for e in self.al_lado() if e[2] in (1, 2, 3)]
            cerca = [q for q in self.cosas() if q[4] >= 52 and max(min((q[1] - x) & 63, (x - q[1]) & 63), min((q[2] - y) & 63, (y - q[2]) & 63)) <= 4]
            n = len(self.cosas())
            d = collections.defaultdict(int)

            def valor(s):
                q = s.vale(d, ini)
                if q is None:
                    return None
                mata = len(s.cosas()) < n and s.quitado(ini["enemigos"]) > 0
                return q + 30 * mata + (quiere(s) if quiere else 0)
            if ene:
                op = [["."] * i + ["a", e[0]] for i in range(0, 24, 2) for e in ene] + [["_"]]
            else:
                op = [["_"]] + [["."] * i + ["_"] for i in (2, 4)] * bool(cerca)
            if self.elige(op, valor) is None:
                self.da("_")
        return False


    def vuela(self, metas):
        """En el avion: hasta aterrizar en una de las metas (hierba)."""
        for _ in range(400):
            x, y = self.xy
            if (x, y) in metas and self.prueba(["l"], lambda s: s.xy == (x, y) and s.m.lee(0x17A) == 2 and s.mapa()[y * 64 + x] == 2 and s.quieto()):
                self.da("l")
                return True

            def falta(s):
                a, b = s.xy
                f = min(max(min((a - i) & 63, (i - a) & 63), 0) + min((b - j) & 63, (j - b) & 63) for i, j in metas)
                return -f - 0.01 * len(s.teclas)
            self.elige([[k] for k in "<>^v"] + [["."], [".", "."], [".", ".", "."]] + [[".", k] for k in "<>^v"] + [["_"]], falta)
        return False

    def quieto(self):
        """Si ya no se vuela: pasan unas vueltas y no se mueve."""
        z = self.xy
        self.da(".", ".", ".", ".")
        return self.xy == z


    # ------------------------------------------------------------ las torres y las mazmorras
    @property
    def piso(self):
        v = self.m.lee(0x16F5)
        return v

    @property
    def rumbo(self):
        return self.m.lee(0x16F4)                                      # 1 oeste, 2 este, 3 norte, 4 sur

    def camino(self, meta):
        """[(piso, x, y)] desde aqui hasta la primera casilla que cumple meta(piso, x, y, casilla)."""
        m, torre = self.mapa(), self.g("sitio") == 4
        ini = (self.piso, *self.xy)
        ant, cola = {ini: None}, collections.deque([ini])
        while cola:
            k, x, y = z = cola.popleft()
            t = m[k * 256 + y * 16 + x]
            if meta(k, x, y, t):
                r = []
                while z:
                    r.append(z)
                    z = ant[z]
                return r[::-1]
            v = [(k, (x + a) & 15, (y + b) & 15) for a, b in DIR.values()]
            if t < 128 and t & 16:
                v.append((k + 1 if torre else k - 1, x, y))
            if t & 224 == 32:
                v.append((k - 1 if torre else k + 1, x, y))
            for w in v:
                if 0 <= w[0] < 16 and w not in ant and m[w[0] * 256 + w[2] * 16 + w[1]] != 128:
                    ant[w] = z
                    cola.append(w)
        return None

    def delante(self):
        a, b = {1: (-1, 0), 2: (1, 0), 3: (0, -1), 4: (0, 1)}[self.rumbo]
        return self.xy[0] + a, self.xy[1] + b

    def baja_a(self, meta, tope=3000):
        """Va hasta una casilla de la torre o la mazmorra; pelea con quien se ponga delante y no pisa las trampas que ve venir."""
        for _ in range(tope):
            if self.donde == "dng" and self.g("sueno"):
                self.da(".")
                continue
            c = self.camino(meta)
            if c is None or self.donde != "dng":
                return False
            if len(c) == 1:
                return True
            k, x, y = c[0]
            k2, x2, y2 = c[1]
            torre = self.g("sitio") == 4
            ini = self.foto_ini()
            bichos = {(a, b): (cl, v) for _, a, b, v, cl, q in self.cosas() if q == k and cl != 255}
            if k2 != k:
                paso = ["k" if (k2 > k) == torre else "d"]
                sal = lambda s: s.piso == k2                           # noqa: E731
            else:
                r = {(-1, 0): 1, (1, 0): 2, (0, -1): 3, (0, 1): 4}[((x2 - x + 8) % 16 - 8, (y2 - y + 8) % 16 - 8)]
                if self.rumbo != r:
                    op = {(1, 2): "v", (2, 1): "v", (3, 4): "v", (4, 3): "v"}.get((self.rumbo, r))
                    izq = {1: 4, 4: 2, 2: 3, 3: 1}
                    paso = ["<" if izq[self.rumbo] == r else ">"] if op is None else ["<"]
                    sal = lambda s: True                               # noqa: E731
                elif (x2, y2) in bichos:
                    paso, sal = ["a"], lambda s: s.quitado_dng(bichos) > 0
                else:
                    paso, sal = ["^"], lambda s: s.xy == (x2, y2)      # noqa: E731

            def valor(s):
                if s.donde != "dng" or s.g("vida") <= 0:
                    return None
                q = 3 * (s.g("vida") - ini["vida"]) + (40 if sal(s) else 0) - (s.m.cuadro - ini["cuadro"]) / 120
                q -= 500 * max(0, ini["herramientas"] - s.g("herramientas")) + 0.3 * max(0, ini["comida"] - s.g("comida")) - 2 * (s.g("oro") - ini["oro"]) + 30 * s.g("sueno")
                return q + s.quitado_dng(bichos)
            otras = [paso, ["_"] + paso, ["_", "_"] + paso, ["<", ">"] + paso, ["_"], ["<"], ["a"] + paso] + [["_"] * i + paso for i in (3, 4, 5)]
            if self.elige(otras, valor, basta=36) is None:
                self.da("_")
        return False

    def quitado_dng(self, antes):
        if self.donde != "dng":
            return 0
        a = {(x, y): v for _, x, y, v, cl, q in self.cosas() if q == self.piso and cl != 255}
        x, y = self.delante()
        if (x, y) not in antes:
            return 0
        return antes[(x, y)][1] - a.get((x, y), 0)

    def coge(self, cond=None):
        """El cofre que se pisa; se espera a que tenga lo que se quiere."""
        for i in range(30):
            v = self.prueba(["_"] * i + ["g"], lambda s: s if False else (cond(s) if s.g("vida") > 0 and s.donde == "dng" else None))
            if v:
                self.da(*["_"] * i + ["g"])
                return True
        self.da("g")
        return False


def pon(p, b):
    """Las teclas ya dadas, otra vez."""
    p.linea(b)
    return p


def abre(f):
    """Un estado guardado mientras se busca la partida (no se publica)."""
    import json
    with open(f + ".json", encoding="utf-8") as h:
        q = json.load(h)
    with open(f + ".bin", "rb") as h:
        b = h.read()
    p = Jugador()
    import ctypes as ct
    g = p.m.guarda()
    ct.memmove(g[0], b, len(b))
    p.m.repon(g)
    p.teclas, p.donde = list(q["teclas"]), q["donde"]
    return p


def cierra(p, f):
    import json
    with open(f + ".tmp", "wb") as h:
        h.write(bytes(p.m.guarda()[0]))
    os.replace(f + ".tmp", f + ".bin")
    with open(f + ".tmp", "w", encoding="utf-8") as h:
        json.dump({"teclas": "".join(p.teclas), "donde": p.donde, "dice": p.dice()}, h, ensure_ascii=False)
    os.replace(f + ".tmp", f + ".json")
