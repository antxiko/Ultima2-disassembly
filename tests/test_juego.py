"""El juego de verdad, ejecutado con sus teclas en nuestro MSX2 (tools/maquina.py): hacen falta gcc y las ROM de un MSX2 japones. Tarda unos veinte minutos."""
import json
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja  # noqa: E402
import formatos as F  # noqa: E402
import maquina as M  # noqa: E402
import partida as P  # noqa: E402
import pintor as T  # noqa: E402
import pruebas as Q  # noqa: E402
import sonidos as S  # noqa: E402


class Partida(unittest.TestCase):
    def test_entera_y_cotejada(self):
        """17.013 teclas, de encender al final, y por el camino las pantallas comparadas con las que se dibujan desde el disco."""
        sys.argv = ["coteja.py", "4"]
        self.assertEqual(coteja.main(), 0)
        with open(os.path.join(M.RAIZ, "work", "cotejo.json"), encoding="utf-8") as f:
            r = json.load(f)
        self.assertEqual((r["acaba"]["completa"], r["teclas"]["completa"], r["malas"]), ("fin", 17013, []))
        self.assertGreater(r["cuenta"]["mundo"][0], 200)
        self.assertGreater(r["cuenta"]["sitio"][0], 3500)
        self.assertGreater(r["cuenta"]["pasillo"][0], 60)

    def test_todos_los_pisos(self):
        """Las siete torres y mazmorras distintas, piso a piso: 0 puntos distintos."""
        vistas, mal = Q.pasillos()
        self.assertEqual(mal, 0)
        self.assertGreater(vistas, 300)

    def test_presentacion(self):
        """El titulo, tal como queda en la segunda pagina: 0 puntos distintos."""
        p = P.Partida(arranca=False)
        p.m.hasta(("command", P.notas("command")["ensena_el_titulo"]), tope=6000)
        b = bytes(p.m.vram[0x10000:0x10000 + 256 * 212])
        self.assertEqual(sum(1 for a, c in zip(F.cuatro_bits(b), T.titulo().b) if a != c), 0)

    def test_final(self):
        """Los dibujos del final, en la VRAM."""
        p = P.Partida()
        ts = P.partidas()["completa"]["teclas"]
        p.linea(ts)
        self.assertEqual(p.donde, "fin")
        f = F.fichero("U2MEND22.PIC")
        self.assertEqual(sum(1 for a, c in zip(bytes(p.m.vram[0x10000:0x10000 + len(f)]), f) if a != c), 0)


class Secretos(unittest.TestCase):
    def test_claves(self):
        r = Q.claves()
        self.assertEqual([x[5] for x in r["JH1NRR"]], [1, 0, 0, 0, 0, 0])
        self.assertEqual([x[0] for x in r["JF2AJA"]], [6809, 400, 400, 400, 400, 400])
        self.assertEqual(r["JF2AJA"][0][1], [127] * 6)
        self.assertEqual([x[2:5] for x in r["EFEFEF"]], [(1, 1, 80), (0, 0, 0)] * 3)

    def test_proteccion(self):
        self.assertEqual(Q.proteccion(), ["no arranca", "arranca"])

    def test_objetos_de_los_ladrones(self):
        """Con menos de 57 de agilidad, ninguno de numero impar."""
        self.assertEqual(Q.azar_es_ese(), 200)
        self.assertEqual(sum(Q.ladron(56)[1::2]), 0)
        self.assertTrue(all(Q.ladron(57)[1::2]))

    def test_minax_con_el_faser(self):
        r = Q.las_que_no_golpean()
        self.assertEqual(([v for _, v, _ in r], {a for _, _, a in r}), ([255, 229, 203, 177, 151, 125, 99, 73, 47, 21, 0], {8}))


class Fallos(unittest.TestCase):
    def test_muerte(self):
        antes, luego, epoca, xy, vida, comida = Q.muerte()
        self.assertGreater(antes[0], 0)
        self.assertEqual((luego, epoca, tuple(xy), vida, comida), ((0, 0, antes[2]), 3, (34, 23), 200, 200))

    def test_rumbo(self):
        self.assertEqual(Q.rumbo(), {2: False, 3: True, 4: False, 5: True, 6: False, 7: True})

    def test_nave_sin_traje_y_sol(self):
        for r in (Q.nave_sin_traje(), Q.sol()):
            self.assertEqual((r[0], r[1], tuple(r[2])), (200, 3, (34, 23)))

    def test_a_la_deriva(self):
        self.assertEqual(Q.a_la_deriva()[2], [30])

    def test_campo_de_fuerza(self):
        self.assertEqual(Q.campo_de_fuerza(), [(False, 1000), (True, 0)])

    def test_anillo_y_pirata(self):
        self.assertEqual(Q.anillo_a_uno(), (5, 1))
        self.assertEqual(Q.pirata(), (2, 1))


class Sonido(unittest.TestCase):
    def test_musicas(self):
        p = S.juego()
        for n in (2, 7, 10):
            self.assertGreater(len(S.cuadros_de(n, p)), 1000, n)


if __name__ == "__main__":
    unittest.main()
