; ==========================================================================
; Ultima II (Pony Canyon) para MSX2: el menu y la creacion del personaje, GEN.COM
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00100


; ======================================================================
; CODIGO 0x0100..0x0103  (3 bytes)
; ======================================================================


arranque:
	jp arranque_c		;0100   ; vuelve con arranque_c()

; ----------------------------------------------------------------------
; DATOS error_de_disco_ultimo: Lo que apunto error_de_disco
;   0x0103..0x0105  (2 bytes)
DATA_error_de_disco_ultimo:
	defb 000h,000h	; 0103

; ======================================================================
; CODIGO 0x0105..0x014a  (69 bytes)
; ======================================================================


arranque_c:		; La pila al final de la memoria, el recuperador de errores de disco a 0xD700 y la linea de ordenes acabada en cero
	ld hl,(00006h)		;0105
	ld sp,hl			;0108
	xor a			;0109
	ld (00103h),a		;010a   ; error_de_disco_ultimo = 0
	ld de,0d700h		;010d
	ld hl,error_de_disco		;0110
	ld bc,00017h		;0113
	ldir		;0116   ; copia(0xD700 <- &error_de_disco, 23)
	ld hl,00080h		;0118
	ld e,(hl)			;011b
	ld d,000h		;011c
	inc hl			;011e
	ex de,hl			;011f
	add hl,de			;0120
	ld (hl),000h		;0121   ; *(v0080+129) = 0
	ex de,hl			;0123
	jp _main		;0124   ; vuelve con _main(129)
error_de_disco:		; Se copia a 0xD700; MSX-DOS lo llama cuando falla el disco: apunta el error y decide si se reintenta
	ld hl,00103h		;0127
	ld a,(hl)			;012a
	or a			;012b
	jr nz,error_de_disco_0137		;012c   ; HL = 259; C = C; A = error_de_disco_ultimo; if (error_de_disco_ultimo) a 0x0137
	bit 7,c		;012e   ; bit 7,c
	jr nz,error_de_disco_013A		;0130   ; if (nz?) a 0x013A
	or 00ah		;0132
	jr z,error_de_disco_013A		;0134   ; if (!(A|10)) a 0x013A
	ld (hl),c			;0136   ; *HL = (char)BC
error_de_disco_0137:
	ld c,000h		;0137
	ret			;0139
error_de_disco_013A:
	ld (hl),c			;013a   ; *HL = (char)BC
	ld c,002h		;013b
	ret			;013d
ultimo_error:		; El error de disco apuntado; lo borra
	push af			;013e
	ld hl,00103h		;013f
	ld a,(hl)			;0142
	ld (hl),000h		;0143   ; error_de_disco_ultimo = 0
	ld l,a			;0145
	ld h,000h		;0146
	pop af			;0148
	ret			;0149   ; vuelve con error_de_disco_ultimo

; ----------------------------------------------------------------------
; DATOS nombre
;   0x014a..0x015a  (16 bytes)
DATA_nombre:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 014a  ................

; ----------------------------------------------------------------------
; DATOS sexo
;   0x015a..0x015c  (2 bytes)
DATA_sexo:
	defb 000h,000h	; 015a

; ----------------------------------------------------------------------
; DATOS oficio
;   0x015c..0x015e  (2 bytes)
DATA_oficio:
	defb 000h,000h	; 015c

; ----------------------------------------------------------------------
; DATOS raza
;   0x015e..0x0160  (2 bytes)
DATA_raza:
	defb 000h,000h	; 015e

; ----------------------------------------------------------------------
; DATOS epoca
;   0x0160..0x0162  (2 bytes)
DATA_epoca:
	defb 000h,000h	; 0160

; ----------------------------------------------------------------------
; DATOS atributos: Fuerza, agilidad, aguante, carisma, sabiduria e
;   inteligencia
;   0x0162..0x0164  (2 bytes)
DATA_atributos:
	defb 000h,000h	; 0162

; ----------------------------------------------------------------------
; DATOS agilidad
;   0x0164..0x0166  (2 bytes)
DATA_agilidad:
	defb 000h,000h	; 0164

; ----------------------------------------------------------------------
; DATOS aguante
;   0x0166..0x0168  (2 bytes)
DATA_aguante:
	defb 000h,000h	; 0166

; ----------------------------------------------------------------------
; DATOS carisma
;   0x0168..0x016a  (2 bytes)
DATA_carisma:
	defb 000h,000h	; 0168

; ----------------------------------------------------------------------
; DATOS sabiduria
;   0x016a..0x016c  (2 bytes)
DATA_sabiduria:
	defb 000h,000h	; 016a

; ----------------------------------------------------------------------
; DATOS inteligencia
;   0x016c..0x016e  (2 bytes)
DATA_inteligencia:
	defb 000h,000h	; 016c

; ----------------------------------------------------------------------
; DATOS vida
;   0x016e..0x0170  (2 bytes)
DATA_vida:
	defb 000h,000h	; 016e

; ----------------------------------------------------------------------
; DATOS comida
;   0x0170..0x0172  (2 bytes)
DATA_comida:
	defb 000h,000h	; 0170

; ----------------------------------------------------------------------
; DATOS experiencia
;   0x0172..0x0174  (2 bytes)
DATA_experiencia:
	defb 000h,000h	; 0172

; ----------------------------------------------------------------------
; DATOS dinero
;   0x0174..0x0176  (2 bytes)
DATA_dinero:
	defb 000h,000h	; 0174

; ----------------------------------------------------------------------
; DATOS x_guardada
;   0x0176..0x0177  (1 bytes)
DATA_x_guardada:
	defb 000h	; 0176

; ----------------------------------------------------------------------
; DATOS y_guardada
;   0x0177..0x0178  (1 bytes)
DATA_y_guardada:
	defb 000h	; 0177

; ----------------------------------------------------------------------
; DATOS principal_v1: Variable de principal
;   0x0178..0x017a  (2 bytes)
DATA_principal_v1:
	defb 000h,000h	; 0178

; ----------------------------------------------------------------------
; DATOS terreno
;   0x017a..0x017b  (1 bytes)
DATA_terreno:
	defb 000h	; 017a

; ----------------------------------------------------------------------
; DATOS con_ruido
;   0x017b..0x017d  (2 bytes)
DATA_con_ruido:
	defb 000h,000h	; 017b

; ----------------------------------------------------------------------
; DATOS transporte
;   0x017d..0x017f  (2 bytes)
DATA_transporte:
	defb 000h,000h	; 017d

; ----------------------------------------------------------------------
; DATOS arma
;   0x017f..0x0181  (2 bytes)
DATA_arma:
	defb 000h,000h	; 017f

; ----------------------------------------------------------------------
; DATOS armadura
;   0x0181..0x0183  (2 bytes)
DATA_armadura:
	defb 000h,000h	; 0181

; ----------------------------------------------------------------------
; DATOS hechizo
;   0x0183..0x0185  (2 bytes)
DATA_hechizo:
	defb 000h,000h	; 0183

; ----------------------------------------------------------------------
; DATOS armas
;   0x0185..0x0199  (20 bytes)
DATA_armas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0185  ................
	defb 000h,000h,000h,000h	; 0195

; ----------------------------------------------------------------------
; DATOS armaduras
;   0x0199..0x01a7  (14 bytes)
DATA_armaduras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0199  ..............

; ----------------------------------------------------------------------
; DATOS hechizos
;   0x01a7..0x01bb  (20 bytes)
DATA_hechizos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01a7  ................
	defb 000h,000h,000h,000h	; 01b7

; ----------------------------------------------------------------------
; DATOS objetos
;   0x01bb..0x01db  (32 bytes)
DATA_objetos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01cb  ................

; ----------------------------------------------------------------------
; DATOS antorchas
;   0x01db..0x01dd  (2 bytes)
DATA_antorchas:
	defb 000h,000h	; 01db

; ----------------------------------------------------------------------
; DATOS llaves
;   0x01dd..0x01df  (2 bytes)
DATA_llaves:
	defb 000h,000h	; 01dd

; ----------------------------------------------------------------------
; DATOS herramientas
;   0x01df..0x01e1  (2 bytes)
DATA_herramientas:
	defb 000h,000h	; 01df

; ----------------------------------------------------------------------
; DATOS planeta
;   0x01e1..0x01e3  (2 bytes)
DATA_planeta:
	defb 000h,000h	; 01e1

; ----------------------------------------------------------------------
; DATOS cuantos_han_nacido
;   0x01e3..0x01e5  (2 bytes)
DATA_cuantos_han_nacido:
	defb 000h,000h	; 01e3

; ----------------------------------------------------------------------
; DATOS semilla_guardada
;   0x01e5..0x01e7  (2 bytes)
DATA_semilla_guardada:
	defb 000h,000h	; 01e5

; ----------------------------------------------------------------------
; DATOS bendicion
;   0x01e7..0x01e9  (2 bytes)
DATA_bendicion:
	defb 000h,000h	; 01e7

; ----------------------------------------------------------------------
; DATOS turnos
;   0x01e9..0x01eb  (2 bytes)
DATA_turnos:
	defb 000h,000h	; 01e9

; ----------------------------------------------------------------------
; DATOS turnos_por_10000
;   0x01eb..0x01ed  (2 bytes)
DATA_turnos_por_10000:
	defb 000h,000h	; 01eb

; ----------------------------------------------------------------------
; DATOS cuantos_personajes
;   0x01ed..0x01ef  (2 bytes)
DATA_cuantos_personajes:
	defb 000h,000h	; 01ed

; ----------------------------------------------------------------------
; DATOS nombres_en_el_disco
;   0x01ef..0x022f  (64 bytes)
DATA_nombres_en_el_disco:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 020f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 021f  ................

; ----------------------------------------------------------------------
; DATOS error_de_escritura
;   0x022f..0x0231  (2 bytes)
DATA_error_de_escritura:
	defb 000h,000h	; 022f

; ----------------------------------------------------------------------
; DATOS hay_personaje
;   0x0231..0x0239  (8 bytes)
DATA_hay_personaje:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0231  ........

; ----------------------------------------------------------------------
; DATOS nombres_de_razas
;   0x0239..0x0241  (8 bytes)
DATA_nombres_de_razas:
	defb 041h,002h,047h,002h,04bh,002h,051h,002h	; 0239  A.G.K.Q.

; ----------------------------------------------------------------------
; DATOS txt_0241: "Human"
;   0x0241..0x0247  (6 bytes)
DATA_txt_0241:
	defb 048h,075h,06dh,061h,06eh,000h	; 0241

; ----------------------------------------------------------------------
; DATOS txt_0247: "Elf"
;   0x0247..0x024b  (4 bytes)
DATA_txt_0247:
	defb 045h,06ch,066h,000h	; 0247

; ----------------------------------------------------------------------
; DATOS txt_024B: "Dwarf"
;   0x024b..0x0251  (6 bytes)
DATA_txt_024B:
	defb 044h,077h,061h,072h,066h,000h	; 024b

; ----------------------------------------------------------------------
; DATOS txt_0251: "Bobbit"
;   0x0251..0x0258  (7 bytes)
DATA_txt_0251:
	defb 042h,06fh,062h,062h,069h,074h,000h	; 0251

; ----------------------------------------------------------------------
; DATOS nombres_de_oficios
;   0x0258..0x0260  (8 bytes)
DATA_nombres_de_oficios:
	defb 060h,002h,068h,002h,06fh,002h,076h,002h	; 0258  `.h.o.v.

; ----------------------------------------------------------------------
; DATOS txt_0260: "Fighter"
;   0x0260..0x0268  (8 bytes)
DATA_txt_0260:
	defb 046h,069h,067h,068h,074h,065h,072h,000h	; 0260  Fighter.

; ----------------------------------------------------------------------
; DATOS txt_0268: "Cleric"
;   0x0268..0x026f  (7 bytes)
DATA_txt_0268:
	defb 043h,06ch,065h,072h,069h,063h,000h	; 0268

; ----------------------------------------------------------------------
; DATOS txt_026F: "Wizard"
;   0x026f..0x0276  (7 bytes)
DATA_txt_026F:
	defb 057h,069h,07ah,061h,072h,064h,000h	; 026f

; ----------------------------------------------------------------------
; DATOS txt_0276: "Thief"
;   0x0276..0x027c  (6 bytes)
DATA_txt_0276:
	defb 054h,068h,069h,065h,066h,000h	; 0276

; ----------------------------------------------------------------------
; DATOS ficheros_de_fichas
;   0x027c..0x0286  (10 bytes)
DATA_ficheros_de_fichas:
	defb 086h,002h,08fh,002h,09ah,002h,0a5h,002h,0b0h,002h	; 027c  ..........

; ----------------------------------------------------------------------
; DATOS txt_0286: "inuse.u2"
;   0x0286..0x028f  (9 bytes)
DATA_txt_0286:
	defb 069h,06eh,075h,073h,065h,02eh,075h,032h,000h	; 0286  inuse.u2.

; ----------------------------------------------------------------------
; DATOS txt_028F: "player1.u2"
;   0x028f..0x029a  (11 bytes)
DATA_txt_028F:
	defb 070h,06ch,061h,079h,065h,072h,031h,02eh,075h,032h,000h	; 028f  player1.u2.

; ----------------------------------------------------------------------
; DATOS txt_029A: "player2.u2"
;   0x029a..0x02a5  (11 bytes)
DATA_txt_029A:
	defb 070h,06ch,061h,079h,065h,072h,032h,02eh,075h,032h,000h	; 029a  player2.u2.

; ----------------------------------------------------------------------
; DATOS txt_02A5: "player3.u2"
;   0x02a5..0x02b0  (11 bytes)
DATA_txt_02A5:
	defb 070h,06ch,061h,079h,065h,072h,033h,02eh,075h,032h,000h	; 02a5  player3.u2.

; ----------------------------------------------------------------------
; DATOS txt_02B0: "player4.u2"
;   0x02b0..0x02bb  (11 bytes)
DATA_txt_02B0:
	defb 070h,06ch,061h,079h,065h,072h,034h,02eh,075h,032h,000h	; 02b0  player4.u2.

; ======================================================================
; CODIGO 0x02bb..0x044f  (404 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Lo primero que se ve pide un disco de personajes formateado; el del juego tambien vale.
; ----------------------------------------------------------------------
principal:		; Pide el disco de los personajes, comprueba que se deja escribir y ensena el menu
	call quita_teclas_de_funcion		;02bb   ; quita_teclas_de_funcion()
	ld hl,00003h		;02be
	call borra_todo		;02c1   ; borra_todo()
	call marco		;02c4   ; marco()
	call vacia_teclado		;02c7   ; vacia_teclado()
	ld de,00005h		;02ca   ; Renglon: 5
	ld hl,00002h		;02cd   ; Columna: 2
	call situa		;02d0   ; situa(2, 5)
	ld hl,0044fh		;02d3   ; Primer parametro de escribe: "@キャラクタ-ディスク@ヲ@ドライブ@1ニイレテクダサイ"
	call escribe		;02d6   ; escribe("@キャラクタ-ディスク@ヲ@ドライブ@1ニイレテクダサイ")
	ld de,00008h		;02d9   ; Renglon: 8
	ld hl,00008h		;02dc   ; Columna: 8
	call situa		;02df   ; situa(8, 8)
	ld de,00007h		;02e2   ; Color: 7
	ld hl,00470h		;02e5   ; Texto: txt_0470
	call pon_texto		;02e8   ; pon_texto(txt_0470, 7)
	ld de,00009h		;02eb   ; Renglon: 9
	ld hl,00009h		;02ee   ; Columna: 9
	call situa		;02f1   ; situa(9, 9)
	ld de,00007h		;02f4   ; Color: 7
	ld hl,00483h		;02f7   ; Texto: txt_0483
	call pon_texto		;02fa   ; pon_texto(txt_0483, 7)
	ld de,0000ah		;02fd   ; Renglon: 10
	ld hl,00007h		;0300   ; Columna: 7
	call situa		;0303   ; situa(7, 10)
	ld de,00007h		;0306   ; Color: 7
	ld hl,00497h		;0309   ; Texto: txt_0497
	call pon_texto		;030c   ; pon_texto(txt_0497, 7)
	ld de,0000fh		;030f   ; Renglon: 15
	ld hl,00006h		;0312   ; Columna: 6
	call situa		;0315   ; situa(6, 15)
	ld de,00007h		;0318   ; Color: 7
	ld hl,004abh		;031b   ; Texto: txt_04AB
	call pon_texto		;031e   ; pon_texto(txt_04AB, 7)
	ld de,00010h		;0321   ; Renglon: 16
	ld hl,00007h		;0324   ; Columna: 7
	call situa		;0327   ; situa(7, 16)
	ld de,00007h		;032a   ; Color: 7
	ld hl,004c1h		;032d   ; Texto: txt_04C1
	call pon_texto		;0330   ; pon_texto(txt_04C1, 7)
principal_0333:
	ld hl,00007h		;0333   ; Color del cursor: 7
	call lee_tecla		;0336   ; r17 = lee_tecla(7)
	or a			;0339
	jp nz,principal_0333		;033a   ; if (r17) a 0x0333
principal_033D:
	ld hl,00007h		;033d   ; Color del cursor: 7
	call lee_tecla		;0340   ; r18 = lee_tecla(7)
	cp 020h		;0343
	jp z,principal_0351		;0345   ; if (r18 == 32) a 0x0351
	ld hl,00003h		;0348   ; Cuanto: 3
	call espera		;034b   ; r19 = espera(3)
	jp principal_033D		;034e   ; a 0x033D
principal_0351:
	ld hl,00000h		;0351
	push hl			;0354   ; Color: 0
	ld hl,00097h		;0355
	push hl			;0358   ; A y: 151
	ld bc,001dfh		;0359   ; A x: 479
	ld de,00038h		;035c   ; De y: 56
	ld hl,00020h		;035f   ; De x: 32
	call rellena		;0362   ; rellena(32, 56, 479, 151, 0)
	pop bc			;0365   ; Fuera de la pila: A y
	pop bc			;0366   ; Fuera de la pila: Color
	ld de,0000ah		;0367   ; Renglon: 10
	ld hl,00002h		;036a   ; Columna: 2
	call situa		;036d   ; situa(2, 10)
	ld de,00007h		;0370   ; Color: 7
	ld hl,004d5h		;0373   ; Texto: txt_04D5
	call pon_texto		;0376   ; pon_texto(txt_04D5, 7)
	ld de,0000bh		;0379   ; Renglon: 11
	ld hl,00002h		;037c   ; Columna: 2
	call situa		;037f   ; situa(2, 11)
	ld de,00007h		;0382   ; Color: 7
	ld hl,004edh		;0385   ; Texto: txt_04ED
	call pon_texto		;0388   ; pon_texto(txt_04ED, 7)
principal_038B:
	call disco_se_deja_escribir		;038b   ; disco_se_deja_escribir(DE, BC)
	call ultimo_error		;038e   ; r26 = ultimo_error()
	ld (0022fh),hl		;0391   ; error_de_escritura = r26
	ld a,l			;0394
	dec a			;0395
	or h			;0396
	jp nz,principal_03FA		;0397   ; if (r26 != 1) a 0x03FA
	ld hl,00000h		;039a
	push hl			;039d   ; Color: 0
	ld hl,00097h		;039e
	push hl			;03a1   ; A y: 151
	ld bc,001dfh		;03a2   ; A x: 479
	ld de,00038h		;03a5   ; De y: 56
	ld hl,00020h		;03a8   ; De x: 32
	call rellena		;03ab   ; rellena(32, 56, 479, 151, 0)
	pop bc			;03ae   ; Fuera de la pila: A y
	pop bc			;03af   ; Fuera de la pila: Color
	ld de,0000ah		;03b0   ; Renglon: 10
	ld hl,00002h		;03b3   ; Columna: 2
	call situa		;03b6   ; situa(2, 10)
	ld de,00002h		;03b9   ; Color: 2
	ld hl,00509h		;03bc   ; Texto: txt_0509
	call pon_texto		;03bf   ; pon_texto(txt_0509, 2)
	ld de,0000ch		;03c2   ; Renglon: 12
	ld hl,00004h		;03c5   ; Columna: 4
	call situa		;03c8   ; situa(4, 12)
	ld de,00002h		;03cb   ; Color: 2
	ld hl,00529h		;03ce   ; Texto: txt_0529
	call pon_texto		;03d1   ; pon_texto(txt_0529, 2)
	ld de,0000dh		;03d4   ; Renglon: 13
	ld hl,00008h		;03d7   ; Columna: 8
	call situa		;03da   ; situa(8, 13)
	ld de,00002h		;03dd   ; Color: 2
	ld hl,00543h		;03e0   ; Texto: txt_0543
	call pon_texto		;03e3   ; pon_texto(txt_0543, 2)
principal_03E6:
	ld hl,00002h		;03e6   ; Color del cursor: 2
	call lee_tecla		;03e9   ; r34 = lee_tecla(2)
	cp 020h		;03ec
	jp z,principal_03FA		;03ee   ; if (r34 == 32) a 0x03FA
	ld hl,00003h		;03f1   ; Cuanto: 3
	call espera		;03f4   ; r35 = espera(3)
	jp principal_03E6		;03f7   ; a 0x03E6
principal_03FA:
	ld hl,(0022fh)		;03fa   ; error_de_escritura
	ld a,l			;03fd
	or h			;03fe
	jp nz,principal_038B		;03ff   ; if (error_de_escritura != 0) a 0x038B
	call busca_personajes		;0402   ; busca_personajes()
principal_0405:
	ld hl,00000h		;0405
	push hl			;0408   ; Color: 0
	ld hl,000bfh		;0409
	push hl			;040c   ; A y: 191
	ld bc,001dfh		;040d   ; A x: 479
	ld de,00008h		;0410   ; De y: 8
	ld hl,00020h		;0413   ; De x: 32
	call rellena		;0416   ; rellena(32, 8, 479, 191, 0)
	pop bc			;0419   ; Fuera de la pila: A y
	pop bc			;041a   ; Fuera de la pila: Color
	call vacia_teclado		;041b   ; vacia_teclado()
	call menu_principal		;041e   ; r39 = menu_principal()
	call toupper		;0421   ; r40 = toupper(r39)
	cp 041h		;0424
	jp z,principal_0431		;0426   ; A = r40; if (r40 == 65'A') a 0x0431
	cp 042h		;0429
	jp z,principal_0446		;042b   ; if (A == 66'B') a 0x0446
	jp principal_0405		;042e   ; a 0x0405
principal_0431:
	call hueco_libre		;0431   ; hueco_libre()
	ld a,l			;0434
	and h			;0435
	inc a			;0436
	call z,elige_cual_borrar		;0437   ; if (r41 == -1) elige_cual_borrar()
	ld a,l			;043a
	and h			;043b
	inc a			;043c
	call nz,crea_personaje		;043d   ; if (HL != -1) crea_personaje(HL)
	call limpia_marco		;0440   ; r44 = limpia_marco()
	jp principal_0405		;0443   ; a 0x0405
principal_0446:
	call elige_personaje		;0446   ; elige_personaje()
	call limpia_marco		;0449   ; r46 = limpia_marco()
	jp principal_0405		;044c   ; a 0x0405

; ----------------------------------------------------------------------
; DATOS txt_044F: "キャラクタ-ディスクをドライブ1にいれてください"
;   0x044f..0x0470  (33 bytes)
DATA_txt_044F:
	defb 040h,0b7h,0ach,0d7h,0b8h,0c0h,02dh,0c3h,0deh,0a8h,0bdh,0b8h,040h,0a6h,040h,0c4h	; 044f  @.....-.....@.@.
	defb 0deh,0d7h,0b2h,0cch,0deh,040h,031h,0c6h,0b2h,0dah,0c3h,0b8h,0c0h,0deh,0bbh,0b2h	; 045f  .....@1.........
	defb 000h	; 046f

; ----------------------------------------------------------------------
; DATOS txt_0470: "はじめて プレイするときは、"
;   0x0470..0x0483  (19 bytes)
DATA_txt_0470:
	defb 0cah,0bch,0deh,0d2h,0c3h,020h,040h,0cch,0dfh,0dah,0b2h,040h,0bdh,0d9h,0c4h,0b7h	; 0470  ..... @....@....
	defb 0cah,0a4h,000h	; 0480

; ----------------------------------------------------------------------
; DATOS txt_0483: "フォ-マットしたディスクを "
;   0x0483..0x0497  (20 bytes)
DATA_txt_0483:
	defb 040h,0cch,0abh,02dh,0cfh,0afh,0c4h,040h,0bch,0c0h,040h,0c3h,0deh,0a8h,0bdh,0b8h	; 0483  @..-...@..@.....
	defb 040h,0a6h,020h,000h	; 0493

; ----------------------------------------------------------------------
; DATOS txt_0497: "ドライブ1に いれてください"
;   0x0497..0x04ab  (20 bytes)
DATA_txt_0497:
	defb 040h,0c4h,0deh,0d7h,0b2h,0cch,0deh,040h,031h,0c6h,020h,0b2h,0dah,0c3h,0b8h,0c0h	; 0497  @......@1. .....
	defb 0deh,0bbh,0b2h,000h	; 04a7

; ----------------------------------------------------------------------
; DATOS txt_04AB: "ディスクの いれかえが おわったら"
;   0x04ab..0x04c1  (22 bytes)
DATA_txt_04AB:
	defb 040h,0c3h,0deh,0a8h,0bdh,0b8h,040h,0c9h,020h,0b2h,0dah,0b6h,0b4h,0b6h,0deh,020h	; 04ab  @.....@. ...... 
	defb 0b5h,0dch,0afh,0c0h,0d7h,000h	; 04bb

; ----------------------------------------------------------------------
; DATOS txt_04C1: "スペ-スキ-を おしてください"
;   0x04c1..0x04d5  (20 bytes)
DATA_txt_04C1:
	defb 040h,0bdh,0cdh,0dfh,02dh,0bdh,0b7h,02dh,040h,0a6h,020h,0b5h,0bch,0c3h,0b8h,0c0h	; 04c1  @...-..-@. .....
	defb 0deh,0bbh,0b2h,000h	; 04d1

; ----------------------------------------------------------------------
; DATOS txt_04D5: " ドライブに いれたディスクは、"
;   0x04d5..0x04ed  (24 bytes)
DATA_txt_04D5:
	defb 020h,040h,0c4h,0deh,0d7h,0b2h,0cch,0deh,040h,0c6h,020h,0b2h,0dah,0c0h,040h,0c3h	; 04d5   @......@. ...@.
	defb 0deh,0a8h,0bdh,0b8h,040h,0cah,0a4h,000h	; 04e5  ....@...

; ----------------------------------------------------------------------
; DATOS txt_04ED: " しじが あるまで いれかえないで ください"
;   0x04ed..0x0509  (28 bytes)
DATA_txt_04ED:
	defb 020h,0bch,0bch,0deh,0b6h,0deh,020h,0b1h,0d9h,0cfh,0c3h,0deh,020h,0b2h,0dah,0b6h	; 04ed   ..... ..... ...
	defb 0b4h,0c5h,0b2h,0c3h,0deh,020h,0b8h,0c0h,0deh,0bbh,0b2h,000h	; 04fd  ..... ......

; ----------------------------------------------------------------------
; DATOS txt_0509: "ディスクに ライトプロテクトが かかっています!"
;   0x0509..0x0529  (32 bytes)
DATA_txt_0509:
	defb 040h,0c3h,0deh,0a8h,0bdh,0b8h,040h,0c6h,020h,040h,0d7h,0b2h,0c4h,0cch,0dfh,0dbh	; 0509  @.....@. @......
	defb 0c3h,0b8h,0c4h,040h,0b6h,0deh,020h,0b6h,0b6h,0afh,0c3h,0b2h,0cfh,0bdh,021h,000h	; 0519  ...@.. .......!.

; ----------------------------------------------------------------------
; DATOS txt_0529: "ディスクライトプロテクトを かいじょして"
;   0x0529..0x0543  (26 bytes)
DATA_txt_0529:
	defb 040h,0c3h,0deh,0a8h,0bdh,0b8h,0d7h,0b2h,0c4h,0cch,0dfh,0dbh,0c3h,0b8h,0c4h,040h	; 0529  @..............@
	defb 0a6h,020h,0b6h,0b2h,0bch,0deh,0aeh,0bch,0c3h,000h	; 0539  . ........

; ----------------------------------------------------------------------
; DATOS txt_0543: "スペースキーを おしてください"
;   0x0543..0x0557  (20 bytes)
DATA_txt_0543:
	defb 040h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,040h,0a6h,020h,0b5h,0bch,0c3h,0b8h,0c0h	; 0543  @.......@. .....
	defb 0deh,0bbh,0b2h,000h	; 0553

; ======================================================================
; CODIGO 0x0557..0x0580  (41 bytes)
; ======================================================================


pide_disco_de_personajes:
	call otra_linea		;0557   ; otra_linea()
	ld de,00018h		;055a   ; Renglon: 24
	ld hl,00000h		;055d   ; Columna: 0
	call adorno_izquierdo		;0560   ; adorno_izquierdo(0, 24)
	ld hl,00580h		;0563   ; Mensaje: txt_0580
	call dice		;0566   ; dice(txt_0580)
	ld hl,0058fh		;0569   ; Mensaje: txt_058F
	call dice		;056c   ; dice(txt_058F)
	ld hl,0059eh		;056f   ; Primer parametro de escribe: txt_059E
	call escribe		;0572   ; escribe(txt_059E)
pide_disco_de_personajes_0575:
	call espera_orden		;0575   ; r6 = espera_orden()
	cp 020h		;0578
	jp nz,pide_disco_de_personajes_0575		;057a   ; if (r6 != 32) a 0x0575
	jp otra_linea		;057d   ; vuelve con otra_linea()

; ----------------------------------------------------------------------
; DATOS txt_0580: "キャラクターディスクを"
;   0x0580..0x058f  (15 bytes)
DATA_txt_0580:
	defb 040h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,0c3h,0deh,0a8h,0bdh,0b8h,040h,0a6h,000h	; 0580  @...........@..

; ----------------------------------------------------------------------
; DATOS txt_058F: "ドライブ1に いれて"
;   0x058f..0x059e  (15 bytes)
DATA_txt_058F:
	defb 040h,0c4h,0deh,0d7h,0b2h,0cch,0deh,040h,031h,0c6h,020h,0b2h,0dah,0c3h,000h	; 058f  @......@1. ....

; ----------------------------------------------------------------------
; DATOS txt_059E: "スペースキーを おしてください"
;   0x059e..0x05b2  (20 bytes)
DATA_txt_059E:
	defb 040h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,040h,0a6h,020h,0b5h,0bch,0c3h,0b8h,0c0h	; 059e  @.......@. .....
	defb 0deh,0bbh,0b2h,000h	; 05ae

; ======================================================================
; CODIGO 0x05b2..0x05db  (41 bytes)
; ======================================================================


pide_disco_del_juego:
	call otra_linea		;05b2   ; otra_linea()
	ld de,00018h		;05b5   ; Renglon: 24
	ld hl,00000h		;05b8   ; Columna: 0
	call adorno_izquierdo		;05bb   ; adorno_izquierdo(0, 24)
	ld hl,005dbh		;05be   ; Mensaje: txt_05DB
	call dice		;05c1   ; dice(txt_05DB)
	ld hl,005e9h		;05c4   ; Mensaje: txt_05E9
	call dice		;05c7   ; dice(txt_05E9)
	ld hl,005f8h		;05ca   ; Primer parametro de escribe: txt_05F8
	call escribe		;05cd   ; escribe(txt_05F8)
pide_disco_del_juego_05D0:
	call espera_orden		;05d0   ; r6 = espera_orden()
	cp 020h		;05d3
	jp nz,pide_disco_del_juego_05D0		;05d5   ; if (r6 != 32) a 0x05D0
	jp otra_linea		;05d8   ; vuelve con otra_linea()

; ----------------------------------------------------------------------
; DATOS txt_05DB: "ウルティマディスクを"
;   0x05db..0x05e9  (14 bytes)
DATA_txt_05DB:
	defb 040h,0b3h,0d9h,0c3h,0a8h,0cfh,0c3h,0deh,0a8h,0bdh,0b8h,040h,0a6h,000h	; 05db  @..........@..

; ----------------------------------------------------------------------
; DATOS txt_05E9: "ドライブ1に いれて"
;   0x05e9..0x05f8  (15 bytes)
DATA_txt_05E9:
	defb 040h,0c4h,0deh,0d7h,0b2h,0cch,0deh,040h,031h,0c6h,020h,0b2h,0dah,0c3h,000h	; 05e9  @......@1. ....

; ----------------------------------------------------------------------
; DATOS txt_05F8: "スペースキーを おしてください"
;   0x05f8..0x060c  (20 bytes)
DATA_txt_05F8:
	defb 040h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,040h,0a6h,020h,0b5h,0bch,0c3h,0b8h,0c0h	; 05f8  @.......@. .....
	defb 0deh,0bbh,0b2h,000h	; 0608

; ----------------------------------------------------------------------
; DATOS marco_de_fuera_v1: Variable de marco_de_fuera
;   0x060c..0x060e  (2 bytes)
DATA_marco_de_fuera_v1:
	defb 000h,000h	; 060c

; ======================================================================
; CODIGO 0x060e..0x08aa  (668 bytes)
; ======================================================================


marco_de_fuera:		; Las lineas negras que redondean las esquinas del marco
	ld hl,00000h		;060e
	ld (0060ch),hl		;0611   ; marco_de_fuera_v1 = 0
marco_de_fuera_0614:
	ld hl,(0060ch)		;0614   ; marco_de_fuera_v1
	ld de,0000bh		;0617
	call compara_con_signo		;061a
	jp nc,marco_de_fuera_06EF		;061d   ; if (marco_de_fuera_v1 >= 11) a 0x06EF
	ld hl,00000h		;0620
	push hl			;0623   ; Color: 0
	ld hl,00000h		;0624
	push hl			;0627   ; A y: 0
	ld hl,(0060ch)		;0628   ; marco_de_fuera_v1
	ld de,0000ch		;062b
	add hl,de			;062e
	push hl			;062f
	ld de,0000bh		;0630
	ld hl,(0060ch)		;0633   ; marco_de_fuera_v1
	ld a,e			;0636
	sub l			;0637
	ld l,a			;0638   ; De y: (11-marco_de_fuera_v1)/2
	ld a,d			;0639
	sbc a,h			;063a
	ld h,a			;063b
	ld de,00002h		;063c
	call divide		;063f
	ex de,hl			;0642
	ld hl,0000ch		;0643   ; De x: 12
	pop bc			;0646   ; A x: marco_de_fuera_v1+12
	call linea		;0647   ; linea(12, (11-marco_de_fuera_v1)/2, marco_de_fuera_v1+12, 0, 0)
	pop bc			;064a   ; Fuera de la pila: A y
	pop bc			;064b   ; Fuera de la pila: Color
	ld hl,00000h		;064c
	push hl			;064f   ; Color: 0
	ld de,0000bh		;0650
	ld hl,(0060ch)		;0653   ; marco_de_fuera_v1
	ld a,e			;0656
	sub l			;0657
	ld l,a			;0658
	ld a,d			;0659
	sbc a,h			;065a
	ld h,a			;065b
	ld de,00002h		;065c
	call divide		;065f
	push hl			;0662   ; A y: (11-marco_de_fuera_v1)/2
	ld bc,001f3h		;0663   ; A x: 499
	ld de,001f3h		;0666
	ld hl,(0060ch)		;0669   ; marco_de_fuera_v1
	ld a,e			;066c
	sub l			;066d
	ld l,a			;066e   ; De x: 499-marco_de_fuera_v1
	ld a,d			;066f
	sbc a,h			;0670
	ld h,a			;0671
	ld de,00000h		;0672   ; De y: 0
	call linea		;0675   ; linea(499-marco_de_fuera_v1, 0, 499, (11-marco_de_fuera_v1)/2, 0)
	pop bc			;0678   ; Fuera de la pila: A y
	pop bc			;0679   ; Fuera de la pila: Color
	ld hl,00000h		;067a
	push hl			;067d   ; Color: 0
	ld de,0000bh		;067e
	ld hl,(0060ch)		;0681   ; marco_de_fuera_v1
	ld a,e			;0684
	sub l			;0685
	ld l,a			;0686
	ld a,d			;0687
	sbc a,h			;0688
	ld h,a			;0689
	ld de,00002h		;068a
	call divide		;068d
	ld de,000d3h		;0690
	ld a,e			;0693
	sub l			;0694
	ld l,a			;0695
	ld a,d			;0696
	sbc a,h			;0697
	ld h,a			;0698
	push hl			;0699   ; A y: 211-(11-marco_de_fuera_v1)/2
	ld bc,0000ch		;069a   ; A x: 12
	ld hl,(0060ch)		;069d   ; marco_de_fuera_v1
	ld de,0000ch		;06a0
	add hl,de			;06a3   ; De x: marco_de_fuera_v1+12
	ld de,000d3h		;06a4   ; De y: 211
	call linea		;06a7   ; linea(marco_de_fuera_v1+12, 211, 12, 211-(11-marco_de_fuera_v1)/2, 0)
	pop bc			;06aa   ; Fuera de la pila: A y
	pop bc			;06ab   ; Fuera de la pila: Color
	ld hl,00000h		;06ac
	push hl			;06af   ; Color: 0
	ld hl,000d3h		;06b0
	push hl			;06b3   ; A y: 211
	ld bc,001f3h		;06b4
	ld hl,(0060ch)		;06b7   ; marco_de_fuera_v1
	ld a,c			;06ba
	sub l			;06bb
	ld c,a			;06bc
	ld a,b			;06bd
	sbc a,h			;06be
	ld b,a			;06bf
	push bc			;06c0
	ld de,0000bh		;06c1
	ld hl,(0060ch)		;06c4   ; marco_de_fuera_v1
	ld a,e			;06c7
	sub l			;06c8
	ld l,a			;06c9
	ld a,d			;06ca
	sbc a,h			;06cb
	ld h,a			;06cc
	ld de,00002h		;06cd
	call divide		;06d0
	ld de,000d3h		;06d3
	ld a,e			;06d6
	sub l			;06d7
	ld e,a			;06d8   ; De y: 211-(11-marco_de_fuera_v1)/2
	ld a,d			;06d9
	sbc a,h			;06da
	ld d,a			;06db
	ld hl,001f3h		;06dc   ; De x: 499
	pop bc			;06df   ; A x: 499-marco_de_fuera_v1
	call linea		;06e0   ; r4 = linea(499, 211-(11-marco_de_fuera_v1)/2, 499-marco_de_fuera_v1, 211, 0)
	pop bc			;06e3   ; Fuera de la pila: A y
	pop bc			;06e4   ; Fuera de la pila: Color
	ld hl,(0060ch)		;06e5   ; marco_de_fuera_v1
	inc hl			;06e8
	ld (0060ch),hl		;06e9   ; marco_de_fuera_v1++
	jp marco_de_fuera_0614		;06ec   ; a 0x0614
marco_de_fuera_06EF:
	ld hl,00000h		;06ef
	push hl			;06f2   ; Color: 0
	ld hl,00000h		;06f3
	push hl			;06f6   ; A y: 0
	ld bc,00012h		;06f7   ; A x: 18
	ld de,00003h		;06fa   ; De y: 3
	ld hl,0000ch		;06fd   ; De x: 12
	call linea		;0700   ; linea(12, 3, 18, 0, 0)
	pop bc			;0703   ; Fuera de la pila: A y
	pop bc			;0704   ; Fuera de la pila: Color
	ld hl,00000h		;0705
	push hl			;0708   ; Color: 0
	ld hl,00003h		;0709
	push hl			;070c   ; A y: 3
	ld bc,001f3h		;070d   ; A x: 499
	ld de,00000h		;0710   ; De y: 0
	ld hl,001edh		;0713   ; De x: 493
	call linea		;0716   ; linea(493, 0, 499, 3, 0)
	pop bc			;0719   ; Fuera de la pila: A y
	pop bc			;071a   ; Fuera de la pila: Color
	ld hl,00000h		;071b
	push hl			;071e   ; Color: 0
	ld hl,000d0h		;071f
	push hl			;0722   ; A y: 208
	ld bc,0000ch		;0723   ; A x: 12
	ld de,000d3h		;0726   ; De y: 211
	ld hl,00012h		;0729   ; De x: 18
	call linea		;072c   ; linea(18, 211, 12, 208, 0)
	pop bc			;072f   ; Fuera de la pila: A y
	pop bc			;0730   ; Fuera de la pila: Color
	ld hl,00000h		;0731
	push hl			;0734   ; Color: 0
	ld hl,000d3h		;0735
	push hl			;0738   ; A y: 211
	ld bc,001edh		;0739   ; A x: 493
	ld de,000d0h		;073c   ; De y: 208
	ld hl,001f3h		;073f   ; De x: 499
	call linea		;0742   ; r8 = linea(499, 208, 493, 211, 0)
	pop bc			;0745   ; Fuera de la pila: A y
	pop bc			;0746   ; Fuera de la pila: Color
	ret			;0747
marco:
	ld hl,00001h		;0748
	push hl			;074b   ; Color: 1
	ld hl,00006h		;074c
	push hl			;074f   ; A y: 6
	ld bc,001e4h		;0750   ; A x: 484
	ld de,00000h		;0753   ; De y: 0
	ld hl,0001bh		;0756   ; De x: 27
	call rellena		;0759   ; rellena(27, 0, 484, 6, 1)
	pop bc			;075c   ; Fuera de la pila: A y
	pop bc			;075d   ; Fuera de la pila: Color
	ld hl,00001h		;075e
	push hl			;0761   ; Color: 1
	ld hl,000d3h		;0762
	push hl			;0765   ; A y: 211
	ld bc,0001ah		;0766   ; A x: 26
	ld de,00000h		;0769   ; De y: 0
	ld hl,0000ch		;076c   ; De x: 12
	call rellena		;076f   ; rellena(12, 0, 26, 211, 1)
	pop bc			;0772   ; Fuera de la pila: A y
	pop bc			;0773   ; Fuera de la pila: Color
	ld hl,00001h		;0774
	push hl			;0777   ; Color: 1
	ld hl,000d3h		;0778
	push hl			;077b   ; A y: 211
	ld bc,001f3h		;077c   ; A x: 499
	ld de,00000h		;077f   ; De y: 0
	ld hl,001e5h		;0782   ; De x: 485
	call rellena		;0785   ; rellena(485, 0, 499, 211, 1)
	pop bc			;0788   ; Fuera de la pila: A y
	pop bc			;0789   ; Fuera de la pila: Color
	ld hl,00001h		;078a
	push hl			;078d   ; Color: 1
	ld hl,000d3h		;078e
	push hl			;0791   ; A y: 211
	ld bc,001e4h		;0792   ; A x: 484
	ld de,000cdh		;0795   ; De y: 205
	ld hl,0001bh		;0798   ; De x: 27
	call rellena		;079b   ; rellena(27, 205, 484, 211, 1)
	pop bc			;079e   ; Fuera de la pila: A y
	pop bc			;079f   ; Fuera de la pila: Color
	ld hl,00007h		;07a0
	push hl			;07a3   ; Color: 7
	ld hl,00007h		;07a4
	push hl			;07a7   ; A y: 7
	ld bc,001e3h		;07a8   ; A x: 483
	ld de,00007h		;07ab   ; De y: 7
	ld hl,0001bh		;07ae   ; De x: 27
	call linea		;07b1   ; linea(27, 7, 483, 7, 7)
	pop bc			;07b4   ; Fuera de la pila: A y
	pop bc			;07b5   ; Fuera de la pila: Color
	ld hl,00007h		;07b6
	push hl			;07b9   ; Color: 7
	ld hl,000cdh		;07ba
	push hl			;07bd   ; A y: 205
	ld bc,0001bh		;07be   ; A x: 27
	ld de,00007h		;07c1   ; De y: 7
	ld hl,0001bh		;07c4   ; De x: 27
	call linea		;07c7   ; linea(27, 7, 27, 205, 7)
	pop bc			;07ca   ; Fuera de la pila: A y
	pop bc			;07cb   ; Fuera de la pila: Color
	ld hl,00007h		;07cc
	push hl			;07cf   ; Color: 7
	ld hl,000cdh		;07d0
	push hl			;07d3   ; A y: 205
	ld bc,001e4h		;07d4   ; A x: 484
	ld de,00007h		;07d7   ; De y: 7
	ld hl,001e4h		;07da   ; De x: 484
	call linea		;07dd   ; linea(484, 7, 484, 205, 7)
	pop bc			;07e0   ; Fuera de la pila: A y
	pop bc			;07e1   ; Fuera de la pila: Color
	ld hl,00007h		;07e2
	push hl			;07e5   ; Color: 7
	ld hl,000cdh		;07e6
	push hl			;07e9   ; A y: 205
	ld bc,001e3h		;07ea   ; A x: 483
	ld de,000cdh		;07ed   ; De y: 205
	ld hl,0001bh		;07f0   ; De x: 27
	call linea		;07f3   ; r8 = linea(27, 205, 483, 205, 7)
	pop bc			;07f6   ; Fuera de la pila: A y
	pop bc			;07f7   ; Fuera de la pila: Color
	jp marco_de_fuera		;07f8   ; vuelve con marco_de_fuera()
limpia_marco:
	ld hl,00000h		;07fb
	push hl			;07fe   ; Color: 0
	ld hl,000bfh		;07ff
	push hl			;0802   ; A y: 191
	ld bc,001dfh		;0803   ; A x: 479
	ld de,00008h		;0806   ; De y: 8
	ld hl,00020h		;0809   ; De x: 32
	call rellena		;080c   ; rellena(32, 8, 479, 191, 0)
	pop bc			;080f   ; Fuera de la pila: A y
	pop bc			;0810   ; Fuera de la pila: Color
	ld hl,00001h		;0811
	push hl			;0814   ; Color: 1
	ld hl,00006h		;0815
	push hl			;0818   ; A y: 6
	ld bc,0018fh		;0819   ; A x: 399
	ld de,00000h		;081c   ; De y: 0
	ld hl,00090h		;081f   ; De x: 144
	call rellena		;0822   ; rellena(144, 0, 399, 6, 1)
	pop bc			;0825   ; Fuera de la pila: A y
	pop bc			;0826   ; Fuera de la pila: Color
	ld hl,00007h		;0827
	push hl			;082a   ; Color: 7
	ld hl,00007h		;082b
	push hl			;082e   ; A y: 7
	ld bc,0018fh		;082f   ; A x: 399
	ld de,00007h		;0832   ; De y: 7
	ld hl,00090h		;0835   ; De x: 144
	call linea		;0838   ; r3 = linea(144, 7, 399, 7, 7)
	pop bc			;083b   ; Fuera de la pila: A y
	pop bc			;083c   ; Fuera de la pila: Color
	ret			;083d
menu_principal:		; A, B o Q; la Q no esta en el menu y no hace nada
	ld de,00006h		;083e   ; Renglon: 6
	ld hl,00008h		;0841   ; Columna: 8
	call situa		;0844   ; situa(8, 6)
	ld hl,008aah		;0847   ; Primer parametro de escribe: txt_08AA
	call escribe		;084a   ; escribe(txt_08AA)
	ld de,00009h		;084d   ; Renglon: 9
	ld hl,00007h		;0850   ; Columna: 7
	call situa		;0853   ; situa(7, 9)
	ld hl,008bch		;0856   ; Primer parametro de escribe: txt_08BC
	call escribe		;0859   ; escribe(txt_08BC)
	ld de,0000ah		;085c   ; Renglon: 10
	ld hl,0000ah		;085f   ; Columna: 10
	call situa		;0862   ; situa(10, 10)
	ld hl,008d0h		;0865   ; Primer parametro de escribe: txt_08D0
	call escribe		;0868   ; escribe(txt_08D0)
	ld de,0000eh		;086b   ; Renglon: 14
	ld hl,00009h		;086e   ; Columna: 9
	call situa		;0871   ; situa(9, 14)
	ld hl,008dch		;0874   ; Primer parametro de escribe: txt_08DC
	call escribe		;0877   ; escribe(txt_08DC)
	ld de,0000fh		;087a   ; Renglon: 15
	ld hl,00009h		;087d   ; Columna: 9
	call situa		;0880   ; situa(9, 15)
	ld hl,008ech		;0883   ; Primer parametro de escribe: txt_08EC
	call escribe		;0886   ; escribe(txt_08EC)
	ld de,00012h		;0889   ; Renglon: 18
	ld hl,00009h		;088c   ; Columna: 9
	call situa		;088f   ; situa(9, 18)
	ld hl,008fah		;0892   ; Primer parametro de escribe: txt_08FA
	call escribe		;0895   ; escribe(txt_08FA)
menu_principal_0898:
	call espera_orden		;0898   ; r13 = espera_orden()
	call toupper		;089b   ; r14 = toupper(r13)
	cp 041h		;089e
	ret z			;08a0   ; if (r14 == 65'A') vuelve con r14; A = r14
	cp 042h		;08a1
	ret z			;08a3   ; if (A == 66'B') vuelve con A
	cp 051h		;08a4
	jp nz,menu_principal_0898		;08a6   ; if (A != 81'Q') a 0x0898
	ret			;08a9   ; vuelve con A

; ----------------------------------------------------------------------
; DATOS txt_08AA: "*** Ultima II ***"
;   0x08aa..0x08bc  (18 bytes)
DATA_txt_08AA:
	defb 02ah,02ah,02ah,020h,055h,06ch,074h,069h,06dh,061h,020h,049h,049h,020h,02ah,02ah	; 08aa  *** Ultima II **
	defb 02ah,000h	; 08ba

; ----------------------------------------------------------------------
; DATOS txt_08BC: "くらく、ふかい ダンジョンから"
;   0x08bc..0x08d0  (20 bytes)
DATA_txt_08BC:
	defb 0b8h,0d7h,0b8h,0a4h,0cch,0b6h,0b2h,020h,040h,0c0h,0deh,0ddh,0bch,0deh,0aeh,0ddh	; 08bc  ....... @.......
	defb 040h,0b6h,0d7h,000h	; 08cc

; ----------------------------------------------------------------------
; DATOS txt_08D0: "はるかなる うちゅうへ"
;   0x08d0..0x08dc  (12 bytes)
DATA_txt_08D0:
	defb 0cah,0d9h,0b6h,0c5h,0d9h,020h,0b3h,0c1h,0adh,0b3h,0cdh,000h	; 08d0  ..... ......

; ----------------------------------------------------------------------
; DATOS txt_08DC: "a) キャラクターさくせい"
;   0x08dc..0x08ec  (16 bytes)
DATA_txt_08DC:
	defb 061h,029h,020h,040h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,040h,0bbh,0b8h,0beh,0b2h,000h	; 08dc  a) @......@.....

; ----------------------------------------------------------------------
; DATOS txt_08EC: "b) ゲームスタート"
;   0x08ec..0x08fa  (14 bytes)
DATA_txt_08EC:
	defb 062h,029h,020h,040h,0b9h,0deh,0b0h,0d1h,0bdh,0c0h,0b0h,0c4h,040h,000h	; 08ec  b) @........@.

; ----------------------------------------------------------------------
; DATOS txt_08FA: "どちらに しますか?: "
;   0x08fa..0x0908  (14 bytes)
DATA_txt_08FA:
	defb 0c4h,0deh,0c1h,0d7h,0c6h,020h,0bch,0cfh,0bdh,0b6h,03fh,03ah,020h,000h	; 08fa  ..... ....?: .

; ----------------------------------------------------------------------
; DATOS busca_personajes_v1: Variable de busca_personajes
;   0x0908..0x090a  (2 bytes)
DATA_busca_personajes_v1:
	defb 000h,000h	; 0908

; ======================================================================
; CODIGO 0x090a..0x09d9  (207 bytes)
; ======================================================================


busca_personajes:		; Mira cuales de los cuatro ficheros estan en el disco y lee sus nombres
	ld hl,00000h		;090a
	ld (001edh),hl		;090d   ; cuantos_personajes = 0
	ld hl,00000h		;0910
	ld (00908h),hl		;0913   ; busca_personajes_v1 = 0
busca_personajes_0916:
	ld hl,(00908h)		;0916   ; busca_personajes_v1
	ld de,00004h		;0919
	call compara_con_signo		;091c
	ret nc			;091f   ; if (busca_personajes_v1 >= 4) vuelve
	ld hl,(00908h)		;0920   ; busca_personajes_v1
	add hl,hl			;0923
	ld de,0027eh		;0924
	add hl,de			;0927
	ld e,(hl)			;0928   ; Primer parametro de open: ficheros_de_fichas+2[busca_personajes_v1]
	inc hl			;0929
	ld d,(hl)			;092a
	ex de,hl			;092b
	ld de,00002h		;092c   ; Segundo parametro de open: 2
	call open		;092f   ; r1 = open(ficheros_de_fichas+2[busca_personajes_v1], 2)
	ld c,l			;0932
	ld b,h			;0933
	ld a,c			;0934
	and b			;0935
	inc a			;0936
	jp z,busca_personajes_0968		;0937   ; BC = r1; if (BC == -1) a 0x0968
	push bc			;093a
	ld hl,(00908h)		;093b   ; busca_personajes_v1
	add hl,hl			;093e
	add hl,hl			;093f
	add hl,hl			;0940
	add hl,hl			;0941
	ld de,001efh		;0942
	add hl,de			;0945   ; Segundo parametro de read: 495+busca_personajes_v1*16
	ex de,hl			;0946
	ld l,c			;0947   ; Primer parametro de read: BC
	ld h,b			;0948
	ld bc,00010h		;0949   ; Tercer parametro de read: 16
	call read		;094c   ; read(BC, 495+busca_personajes_v1*16, 16)
	pop hl			;094f   ; Primer parametro de close: BC
	call close		;0950   ; close(BC, DE?)
	ld hl,(00908h)		;0953   ; busca_personajes_v1
	add hl,hl			;0956
	ld de,00231h		;0957
	add hl,de			;095a
	ld de,00001h		;095b
	ld (hl),e			;095e
	inc hl			;095f
	ld (hl),d			;0960   ; hay_personaje[busca_personajes_v1] = 1
	ld hl,(001edh)		;0961   ; cuantos_personajes
	inc hl			;0964
	ld (001edh),hl		;0965   ; cuantos_personajes++
busca_personajes_0968:
	ld hl,(00908h)		;0968   ; busca_personajes_v1
	inc hl			;096b
	ld (00908h),hl		;096c   ; busca_personajes_v1++
	jp busca_personajes_0916		;096f   ; a 0x0916
hueco_libre:		; El primer sitio sin personaje, o -1
	ld bc,00000h		;0972   ; BC = 0
hueco_libre_0975:
	ld l,c			;0975
	ld h,b			;0976
	add hl,hl			;0977
	ld de,00231h		;0978
	add hl,de			;097b
	ld a,(hl)			;097c
	inc hl			;097d
	or (hl)			;097e
	jp nz,hueco_libre_0985		;097f   ; if (hay_personaje[BC] != 0) a 0x0985
	ld l,c			;0982
	ld h,b			;0983
	ret			;0984   ; vuelve con BC
hueco_libre_0985:
	inc bc			;0985
	ld l,c			;0986
	ld h,b			;0987
	ld de,00004h		;0988
	call compara_con_signo		;098b
	jp c,hueco_libre_0975		;098e   ; BC = BC+1; if (BC < 4) a 0x0975
	ld hl,0ffffh		;0991
	ret			;0994   ; vuelve con -1
lista_personajes:
	ld bc,00000h		;0995   ; BC = 0
lista_personajes_0998:
	ld l,c			;0998
	ld h,b			;0999
	ld de,00004h		;099a
	call compara_con_signo		;099d
	ret nc			;09a0   ; if (BC >= 4) vuelve; DE = 4
	push bc			;09a1   ; Tercer parametro: BC
	ld hl,00006h		;09a2
	add hl,bc			;09a5   ; Renglon: (char)(BC+6)
	ex de,hl			;09a6
	ld hl,00008h		;09a7   ; Columna: 8
	call situa		;09aa   ; situa(8, (char)(BC+6), BC)
	pop bc			;09ad   ; Fuera de la pila: un parametro
	push bc			;09ae   ; Segundo parametro de escribe: BC
	ld hl,00007h		;09af
	push hl			;09b2   ; Color: 7
	ld l,c			;09b3
	ld h,b			;09b4
	inc hl			;09b5   ; Numero: BC+1
	ld de,00001h		;09b6   ; Cifras: 1
	ld c,020h		;09b9   ; Relleno: 32
	call pon_numero		;09bb   ; pon_numero(BC+1, 1, 32, 7)
	pop bc			;09be   ; Fuera de la pila: Color
	ld hl,009d9h		;09bf   ; Primer parametro de escribe: txt_09D9
	call escribe		;09c2   ; escribe(txt_09D9, BC)
	pop bc			;09c5   ; Fuera de la pila: un parametro
	push bc			;09c6   ; Segundo parametro de escribe: BC
	ld l,c			;09c7
	ld h,b			;09c8
	add hl,hl			;09c9
	add hl,hl			;09ca
	add hl,hl			;09cb
	add hl,hl			;09cc
	ld de,001efh		;09cd
	add hl,de			;09d0   ; Primer parametro de escribe: 495+BC*16
	call escribe		;09d1   ; r4 = escribe(495+BC*16, BC)
	pop bc			;09d4   ; Fuera de la pila: un parametro
	inc bc			;09d5
	jp lista_personajes_0998		;09d6   ; BC = BC+1; a 0x0998

; ----------------------------------------------------------------------
; DATOS txt_09D9: ") "
;   0x09d9..0x09dc  (3 bytes)
DATA_txt_09D9:
	defb 029h,020h,000h	; 09d9

; ======================================================================
; CODIGO 0x09dc..0x0a83  (167 bytes)
; ======================================================================


elige_cual_borrar:
	ld hl,00000h		;09dc
	push hl			;09df   ; Color: 0
	ld hl,000bfh		;09e0
	push hl			;09e3   ; A y: 191
	ld bc,001dfh		;09e4   ; A x: 479
	ld de,00008h		;09e7   ; De y: 8
	ld hl,00020h		;09ea   ; De x: 32
	call rellena		;09ed   ; rellena(32, 8, 479, 191, 0)
	pop bc			;09f0   ; Fuera de la pila: A y
	pop bc			;09f1   ; Fuera de la pila: Color
	ld de,00000h		;09f2   ; Renglon: 0
	ld hl,00009h		;09f5   ; Columna: 9
	call adorno_izquierdo		;09f8   ; adorno_izquierdo(9, 0)
	ld hl,00a83h		;09fb   ; Primer parametro de escribe: txt_0A83
	call escribe		;09fe   ; escribe(txt_0A83)
	ld de,00000h		;0a01   ; Renglon: 0
	ld hl,00018h		;0a04   ; Columna: 24
	call adorno_derecho		;0a07   ; adorno_derecho(24, 0)
	call lista_personajes		;0a0a   ; lista_personajes()
	ld de,0000eh		;0a0d   ; Renglon: 14
	ld hl,00005h		;0a10   ; Columna: 5
	call situa		;0a13   ; situa(5, 14)
	ld hl,00a94h		;0a16   ; Primer parametro de escribe: txt_0A94
	call escribe		;0a19   ; escribe(txt_0A94)
	ld de,00010h		;0a1c   ; Renglon: 16
	ld hl,00002h		;0a1f   ; Columna: 2
	call situa		;0a22   ; situa(2, 16)
	ld hl,00aaah		;0a25   ; Primer parametro de escribe: txt_0AAA
	call escribe		;0a28   ; escribe(txt_0AAA)
	ld de,00011h		;0a2b   ; Renglon: 17
	ld hl,00004h		;0a2e   ; Columna: 4
	call situa		;0a31   ; situa(4, 17)
	ld hl,00ac8h		;0a34   ; Primer parametro de escribe: txt_0AC8
	call escribe		;0a37   ; escribe(txt_0AC8)
	ld de,00012h		;0a3a   ; Renglon: 18
	ld hl,00003h		;0a3d   ; Columna: 3
	call situa		;0a40   ; situa(3, 18)
	ld hl,00ae2h		;0a43   ; Primer parametro de escribe: txt_0AE2
	call escribe		;0a46   ; escribe(txt_0AE2)
	ld de,00013h		;0a49   ; Renglon: 19
	ld hl,00004h		;0a4c   ; Columna: 4
	call situa		;0a4f   ; situa(4, 19)
	ld hl,00affh		;0a52   ; Primer parametro de escribe: txt_0AFF
	call escribe		;0a55   ; escribe(txt_0AFF)
	ld de,00014h		;0a58   ; Renglon: 20
	ld hl,00006h		;0a5b   ; Columna: 6
	call situa		;0a5e   ; situa(6, 20)
	ld hl,00b1ah		;0a61   ; Primer parametro de escribe: txt_0B1A
	call escribe		;0a64   ; escribe(txt_0B1A)
elige_cual_borrar_0A67:
	call espera_orden		;0a67   ; r18 = espera_orden()
	cp 031h		;0a6a
	jp c,elige_cual_borrar_0A7A		;0a6c   ; A = r18; if (r18 < 49'1') a 0x0A7A
	cp 035h		;0a6f
	jp nc,elige_cual_borrar_0A7A		;0a71   ; if (A >= 53'5') a 0x0A7A
	add a,0cfh		;0a74
	ld l,a			;0a76
	ld h,000h		;0a77
	ret			;0a79   ; vuelve con A-49
elige_cual_borrar_0A7A:
	cp 01bh		;0a7a
	jp nz,elige_cual_borrar_0A67		;0a7c   ; if (A != 27) a 0x0A67
	ld hl,0ffffh		;0a7f
	ret			;0a82   ; vuelve con -1

; ----------------------------------------------------------------------
; DATOS txt_0A83: " キャラクターの おきかえ "
;   0x0a83..0x0a94  (17 bytes)
DATA_txt_0A83:
	defb 020h,040h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,040h,0c9h,020h,0b5h,0b7h,0b6h,0b4h,020h	; 0a83   @......@. .... 
	defb 000h	; 0a93

; ----------------------------------------------------------------------
; DATOS txt_0A94: "これいじょう とうろく できません!!"
;   0x0a94..0x0aaa  (22 bytes)
DATA_txt_0A94:
	defb 0bah,0dah,0b2h,0bch,0deh,0aeh,0b3h,020h,0c4h,0b3h,0dbh,0b8h,020h,0c3h,0deh,0b7h	; 0a94  ....... .... ...
	defb 0cfh,0beh,0ddh,021h,021h,000h	; 0aa4

; ----------------------------------------------------------------------
; DATOS txt_0AAA: "もし、あたらしいキャラクターで おきかえたい ときは"
;   0x0aaa..0x0ac8  (30 bytes)
DATA_txt_0AAA:
	defb 0d3h,0bch,0a4h,0b1h,0c0h,0d7h,0bch,0b2h,040h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,040h	; 0aaa  ........@......@
	defb 0c3h,0deh,020h,0b5h,0b7h,0b6h,0b4h,0c0h,0b2h,020h,0c4h,0b7h,0cah,000h	; 0aba  .. ...... ....

; ----------------------------------------------------------------------
; DATOS txt_0AC8: "その ばんごうを にゅうりょく してください"
;   0x0ac8..0x0ae2  (26 bytes)
DATA_txt_0AC8:
	defb 0bfh,0c9h,020h,0cah,0deh,0ddh,0bah,0deh,0b3h,0a6h,020h,0c6h,0adh,0b3h,0d8h,0aeh	; 0ac8  .. ....... .....
	defb 0b8h,020h,0bch,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,000h	; 0ad8  . ........

; ----------------------------------------------------------------------
; DATOS txt_0AE2: "その ばあいは ふるい キャラクター は きえます"
;   0x0ae2..0x0aff  (29 bytes)
DATA_txt_0AE2:
	defb 0bfh,0c9h,020h,0cah,0deh,0b1h,0b2h,0cah,020h,0cch,0d9h,0b2h,020h,040h,0b7h,0ach	; 0ae2  .. ..... ... @..
	defb 0d7h,0b8h,0c0h,0b0h,040h,020h,0cah,020h,0b7h,0b4h,0cfh,0bdh,000h	; 0af2  ....@ . .....

; ----------------------------------------------------------------------
; DATOS txt_0AFF: "ESCキーを おせば おきかえを ちゅうしして"
;   0x0aff..0x0b1a  (27 bytes)
DATA_txt_0AFF:
	defb 045h,053h,043h,040h,0b7h,0b0h,040h,0a6h,020h,0b5h,0beh,0cah,0deh,020h,0b5h,0b7h	; 0aff  ESC@..@. .... ..
	defb 0b6h,0b4h,0a6h,020h,0c1h,0adh,0b3h,0bch,0bch,0c3h,000h	; 0b0f  ... .......

; ----------------------------------------------------------------------
; DATOS txt_0B1A: "もとの メインメニューに もどります"
;   0x0b1a..0x0b30  (22 bytes)
DATA_txt_0B1A:
	defb 0d3h,0c4h,0c9h,020h,040h,0d2h,0b2h,0ddh,0d2h,0c6h,0adh,0b0h,040h,0c6h,020h,0d3h	; 0b1a  ... @.......@. .
	defb 0c4h,0deh,0d8h,0cfh,0bdh,000h	; 0b2a

; ----------------------------------------------------------------------
; DATOS puntos_por_repartir
;   0x0b30..0x0b32  (2 bytes)
DATA_puntos_por_repartir:
	defb 000h,000h	; 0b30

; ----------------------------------------------------------------------
; DATOS pinta_atributo_v1: Variable de pinta_atributo
;   0x0b32..0x0b34  (2 bytes)
DATA_pinta_atributo_v1:
	defb 000h,000h	; 0b32

; ----------------------------------------------------------------------
; DATOS pinta_atributo_v2: Variable de pinta_atributo
;   0x0b34..0x0b36  (2 bytes)
DATA_pinta_atributo_v2:
	defb 000h,000h	; 0b34

; ----------------------------------------------------------------------
; DATOS pinta_atributo_v3: Variable de pinta_atributo
;   0x0b36..0x0b38  (2 bytes)
DATA_pinta_atributo_v3:
	defb 000h,000h	; 0b36

; ----------------------------------------------------------------------
; DATOS pinta_atributo_v4: Variable de pinta_atributo
;   0x0b38..0x0b3a  (2 bytes)
DATA_pinta_atributo_v4:
	defb 000h,000h	; 0b38

; ----------------------------------------------------------------------
; DATOS pinta_atributo_v5: Variable de pinta_atributo
;   0x0b3a..0x0b3c  (2 bytes)
DATA_pinta_atributo_v5:
	defb 000h,000h	; 0b3a

; ----------------------------------------------------------------------
; DATOS pinta_atributo_v6: Variable de pinta_atributo
;   0x0b3c..0x0b3e  (2 bytes)
DATA_pinta_atributo_v6:
	defb 000h,000h	; 0b3c

; ----------------------------------------------------------------------
; DATOS pinta_atributo_v7: Variable de pinta_atributo
;   0x0b3e..0x0b40  (2 bytes)
DATA_pinta_atributo_v7:
	defb 000h,000h	; 0b3e

; ----------------------------------------------------------------------
; DATOS pinta_atributo_v8: Variable de pinta_atributo
;   0x0b40..0x0b42  (2 bytes)
DATA_pinta_atributo_v8:
	defb 000h,000h	; 0b40

; ----------------------------------------------------------------------
; DATOS pinta_atributo_v9: Variable de pinta_atributo
;   0x0b42..0x0b44  (2 bytes)
DATA_pinta_atributo_v9:
	defb 000h,000h	; 0b42

; ----------------------------------------------------------------------
; DATOS pinta_atributo_v10: Variable de pinta_atributo
;   0x0b44..0x0b46  (2 bytes)
DATA_pinta_atributo_v10:
	defb 000h,000h	; 0b44

; ----------------------------------------------------------------------
; DATOS pinta_atributo_v11: Variable de pinta_atributo
;   0x0b46..0x0b48  (2 bytes)
DATA_pinta_atributo_v11:
	defb 000h,000h	; 0b46

; ----------------------------------------------------------------------
; DATOS pinta_atributo_v12: Variable de pinta_atributo
;   0x0b48..0x0b4a  (2 bytes)
DATA_pinta_atributo_v12:
	defb 000h,000h	; 0b48

; ----------------------------------------------------------------------
; DATOS pinta_atributo_v13: Variable de pinta_atributo
;   0x0b4a..0x0b4c  (2 bytes)
DATA_pinta_atributo_v13:
	defb 000h,000h	; 0b4a

; ======================================================================
; CODIGO 0x0b4c..0x0cbb  (367 bytes)
; ======================================================================


pinta_atributo:
	ld (00b32h),hl		;0b4c   ; pinta_atributo_v1 = HL
	ld de,00006h		;0b4f
	add hl,de			;0b52   ; Renglon: (char)(HL+6)
	ex de,hl			;0b53
	ld hl,00018h		;0b54   ; Columna: 24
	call situa		;0b57   ; situa(24, (char)(HL+6))
	ld hl,00007h		;0b5a
	push hl			;0b5d   ; Color: 7
	ld c,020h		;0b5e   ; Relleno: 32
	ld hl,(00b32h)		;0b60   ; pinta_atributo_v1
	add hl,hl			;0b63
	ld de,00162h		;0b64
	add hl,de			;0b67
	ld e,(hl)			;0b68   ; Numero: atributos[pinta_atributo_v1]
	inc hl			;0b69
	ld d,(hl)			;0b6a
	ex de,hl			;0b6b
	ld de,00002h		;0b6c   ; Cifras: 2
	call pon_numero		;0b6f   ; r2 = pon_numero(atributos[pinta_atributo_v1], 2, 32, 7)
	pop bc			;0b72   ; Fuera de la pila: Color
	ret			;0b73
elige_raza:		; Humano, +5 inteligencia; elfo, +5 agilidad; enano, +5 fuerza; bobbit, +10 sabiduria y -5 fuerza
	ld hl,00000h		;0b74
	push hl			;0b77   ; Color: 0
	ld hl,00027h		;0b78
	push hl			;0b7b   ; A y: 39
	ld bc,001dfh		;0b7c   ; A x: 479
	ld de,00020h		;0b7f   ; De y: 32
	ld hl,00020h		;0b82   ; De x: 32
	call rellena		;0b85   ; rellena(32, 32, 479, 39, 0)
	pop bc			;0b88   ; Fuera de la pila: A y
	pop bc			;0b89   ; Fuera de la pila: Color
	ld hl,00000h		;0b8a
	push hl			;0b8d   ; Color: 0
	ld hl,000bfh		;0b8e
	push hl			;0b91   ; A y: 191
	ld bc,001dfh		;0b92   ; A x: 479
	ld de,00080h		;0b95   ; De y: 128
	ld hl,00020h		;0b98   ; De x: 32
	call rellena		;0b9b   ; rellena(32, 128, 479, 191, 0)
	pop bc			;0b9e   ; Fuera de la pila: A y
	pop bc			;0b9f   ; Fuera de la pila: Color
	ld de,00011h		;0ba0   ; Renglon: 17
	ld hl,00008h		;0ba3   ; Columna: 8
	call situa		;0ba6   ; situa(8, 17)
	ld hl,00cbbh		;0ba9   ; Primer parametro de escribe: txt_0CBB
	call escribe		;0bac   ; escribe(txt_0CBB)
	ld de,00013h		;0baf   ; Renglon: 19
	ld hl,00008h		;0bb2   ; Columna: 8
	call situa		;0bb5   ; situa(8, 19)
	ld hl,00cc9h		;0bb8   ; Primer parametro de escribe: txt_0CC9
	call escribe		;0bbb   ; escribe(txt_0CC9)
	ld de,00014h		;0bbe   ; Renglon: 20
	ld hl,00008h		;0bc1   ; Columna: 8
	call situa		;0bc4   ; situa(8, 20)
	ld hl,00cd9h		;0bc7   ; Primer parametro de escribe: txt_0CD9
	call escribe		;0bca   ; escribe(txt_0CD9)
	ld de,00015h		;0bcd   ; Renglon: 21
	ld hl,00008h		;0bd0   ; Columna: 8
	call situa		;0bd3   ; situa(8, 21)
	ld hl,00ce7h		;0bd6   ; Primer parametro de escribe: txt_0CE7
	call escribe		;0bd9   ; escribe(txt_0CE7)
	ld de,00016h		;0bdc   ; Renglon: 22
	ld hl,00008h		;0bdf   ; Columna: 8
	call situa		;0be2   ; situa(8, 22)
	ld hl,00cf9h		;0be5   ; Primer parametro de escribe: txt_0CF9
	call escribe		;0be8   ; escribe(txt_0CF9)
	ld de,00011h		;0beb   ; Renglon: 17
	ld hl,00015h		;0bee   ; Columna: 21
	call situa		;0bf1   ; situa(21, 17)
elige_raza_0BF4:
	call espera_orden		;0bf4   ; r14 = espera_orden()
	call toupper		;0bf7   ; r15 = toupper(r14)
	cp 041h		;0bfa
	jp z,elige_raza_0C11		;0bfc   ; A = r15; if (r15 == 65'A') a 0x0C11
	cp 042h		;0bff
	jp z,elige_raza_0C2D		;0c01   ; if (A == 66'B') a 0x0C2D
	cp 043h		;0c04
	jp z,elige_raza_0C49		;0c06   ; if (A == 67'C') a 0x0C49
	cp 044h		;0c09
	jp z,elige_raza_0C65		;0c0b   ; if (A == 68'D') a 0x0C65
	jp elige_raza_0C91		;0c0e   ; a 0x0C91
elige_raza_0C11:
	ld hl,00000h		;0c11
	ld (00b34h),hl		;0c14   ; pinta_atributo_v2 = 0
	ld hl,(0016ch)		;0c17   ; inteligencia
	ld de,00005h		;0c1a
	add hl,de			;0c1d
	ld (0016ch),hl		;0c1e   ; inteligencia += 5
	ld hl,00005h		;0c21   ; Primer parametro de pinta_atributo: 5
	call pinta_atributo		;0c24   ; r16 = pinta_atributo(5)
	ld hl,00001h		;0c27
	jp elige_raza_0C94		;0c2a   ; HL = 1; a 0x0C94
elige_raza_0C2D:
	ld hl,00001h		;0c2d
	ld (00b34h),hl		;0c30   ; pinta_atributo_v2 = 1
	ld hl,(00164h)		;0c33   ; agilidad
	ld de,00005h		;0c36
	add hl,de			;0c39
	ld (00164h),hl		;0c3a   ; agilidad += 5
	ld hl,00001h		;0c3d   ; Primer parametro de pinta_atributo: 1
	call pinta_atributo		;0c40   ; r17 = pinta_atributo(1)
	ld hl,00001h		;0c43
	jp elige_raza_0C94		;0c46   ; HL = 1; a 0x0C94
elige_raza_0C49:
	ld hl,00002h		;0c49
	ld (00b34h),hl		;0c4c   ; pinta_atributo_v2 = 2
	ld hl,(00162h)		;0c4f   ; atributos
	ld de,00005h		;0c52
	add hl,de			;0c55
	ld (00162h),hl		;0c56   ; atributos += 5
	ld hl,00000h		;0c59   ; Primer parametro de pinta_atributo: 0
	call pinta_atributo		;0c5c   ; r18 = pinta_atributo(0)
	ld hl,00001h		;0c5f
	jp elige_raza_0C94		;0c62   ; HL = 1; a 0x0C94
elige_raza_0C65:
	ld hl,00003h		;0c65
	ld (00b34h),hl		;0c68   ; pinta_atributo_v2 = 3
	ld hl,(0016ah)		;0c6b   ; sabiduria
	ld de,0000ah		;0c6e
	add hl,de			;0c71
	ld (0016ah),hl		;0c72   ; sabiduria += 10
	ld hl,(00162h)		;0c75   ; atributos
	ld de,0fffbh		;0c78
	add hl,de			;0c7b
	ld (00162h),hl		;0c7c   ; atributos -= 5
	ld hl,00004h		;0c7f   ; Primer parametro de pinta_atributo: 4
	call pinta_atributo		;0c82   ; pinta_atributo(4)
	ld hl,00000h		;0c85   ; Primer parametro de pinta_atributo: 0
	call pinta_atributo		;0c88   ; r20 = pinta_atributo(0)
	ld hl,00001h		;0c8b
	jp elige_raza_0C94		;0c8e   ; HL = 1; a 0x0C94
elige_raza_0C91:
	ld hl,00000h		;0c91   ; HL = 0
elige_raza_0C94:
	ld a,l			;0c94
	or h			;0c95
	jp z,elige_raza_0BF4		;0c96   ; if (HL == 0) a 0x0BF4
	ld de,0000dh		;0c99   ; Renglon: 13
	ld hl,0000ah		;0c9c   ; Columna: 10
	call situa		;0c9f   ; situa(10, 13)
	ld hl,00d0dh		;0ca2   ; Primer parametro de escribe: txt_0D0D
	call escribe		;0ca5   ; escribe(txt_0D0D)
	ld hl,(00b34h)		;0ca8   ; pinta_atributo_v2
	add hl,hl			;0cab
	ld de,00239h		;0cac
	add hl,de			;0caf
	ld e,(hl)			;0cb0   ; Primer parametro de escribe: nombres_de_razas[pinta_atributo_v2]
	inc hl			;0cb1
	ld d,(hl)			;0cb2
	ex de,hl			;0cb3
	call escribe		;0cb4   ; r23 = escribe(nombres_de_razas[pinta_atributo_v2])
	ld hl,(00b34h)		;0cb7   ; pinta_atributo_v2
	ret			;0cba   ; vuelve con pinta_atributo_v2

; ----------------------------------------------------------------------
; DATOS txt_0CBB: "しゅつべつの せんたく:"
;   0x0cbb..0x0cc9  (14 bytes)
DATA_txt_0CBB:
	defb 0bch,0adh,0c2h,0cdh,0deh,0c2h,0c9h,020h,0beh,0ddh,0c0h,0b8h,03ah,000h	; 0cbb  ....... ....:.

; ----------------------------------------------------------------------
; DATOS txt_0CC9: "a) Human(にんげん)"
;   0x0cc9..0x0cd9  (16 bytes)
DATA_txt_0CC9:
	defb 061h,029h,020h,048h,075h,06dh,061h,06eh,028h,0c6h,0ddh,0b9h,0deh,0ddh,029h,000h	; 0cc9  a) Human(.....).

; ----------------------------------------------------------------------
; DATOS txt_0CD9: "b) Elf(エルフ)"
;   0x0cd9..0x0ce7  (14 bytes)
DATA_txt_0CD9:
	defb 062h,029h,020h,045h,06ch,066h,028h,040h,0b4h,0d9h,0cch,040h,029h,000h	; 0cd9  b) Elf(@...@).

; ----------------------------------------------------------------------
; DATOS txt_0CE7: "c) Dwarf(ドワーフ)"
;   0x0ce7..0x0cf9  (18 bytes)
DATA_txt_0CE7:
	defb 063h,029h,020h,044h,077h,061h,072h,066h,028h,040h,0c4h,0deh,0dch,0b0h,0cch,040h	; 0ce7  c) Dwarf(@.....@
	defb 029h,000h	; 0cf7

; ----------------------------------------------------------------------
; DATOS txt_0CF9: "d) Bobbit(ボビット)"
;   0x0cf9..0x0d0d  (20 bytes)
DATA_txt_0CF9:
	defb 064h,029h,020h,042h,06fh,062h,062h,069h,074h,028h,040h,0ceh,0deh,0cbh,0deh,0afh	; 0cf9  d) Bobbit(@.....
	defb 0c4h,040h,029h,000h	; 0d09

; ----------------------------------------------------------------------
; DATOS txt_0D0D: "しゅべつ:"
;   0x0d0d..0x0d14  (7 bytes)
DATA_txt_0D0D:
	defb 0bch,0adh,0cdh,0deh,0c2h,03ah,000h	; 0d0d

; ======================================================================
; CODIGO 0x0d14..0x0ddd  (201 bytes)
; ======================================================================


elige_sexo:		; Hombre, +10 aguante; mujer, +10 carisma
	ld hl,00000h		;0d14
	push hl			;0d17   ; Color: 0
	ld hl,000bfh		;0d18
	push hl			;0d1b   ; A y: 191
	ld bc,001dfh		;0d1c   ; A x: 479
	ld de,00090h		;0d1f   ; De y: 144
	ld hl,00020h		;0d22   ; De x: 32
	call rellena		;0d25   ; rellena(32, 144, 479, 191, 0)
	pop bc			;0d28   ; Fuera de la pila: A y
	pop bc			;0d29   ; Fuera de la pila: Color
	ld de,00011h		;0d2a   ; Renglon: 17
	ld hl,00008h		;0d2d   ; Columna: 8
	call situa		;0d30   ; situa(8, 17)
	ld hl,00dddh		;0d33   ; Primer parametro de escribe: txt_0DDD
	call escribe		;0d36   ; escribe(txt_0DDD)
	ld de,00013h		;0d39   ; Renglon: 19
	ld hl,00009h		;0d3c   ; Columna: 9
	call situa		;0d3f   ; situa(9, 19)
	ld hl,00deah		;0d42   ; Primer parametro de escribe: txt_0DEA
	call escribe		;0d45   ; escribe(txt_0DEA)
	ld de,00014h		;0d48   ; Renglon: 20
	ld hl,00009h		;0d4b   ; Columna: 9
	call situa		;0d4e   ; situa(9, 20)
	ld hl,00df8h		;0d51   ; Primer parametro de escribe: txt_0DF8
	call escribe		;0d54   ; escribe(txt_0DF8)
	ld de,00011h		;0d57   ; Renglon: 17
	ld hl,00014h		;0d5a   ; Columna: 20
	call situa		;0d5d   ; situa(20, 17)
elige_sexo_0D60:
	call espera_orden		;0d60   ; r9 = espera_orden()
	call toupper		;0d63   ; r10 = toupper(r9)
	cp 041h		;0d66
	jp z,elige_sexo_0D73		;0d68   ; A = r10; if (r10 == 65'A') a 0x0D73
	cp 042h		;0d6b
	jp z,elige_sexo_0D8F		;0d6d   ; if (A == 66'B') a 0x0D8F
	jp elige_sexo_0DAB		;0d70   ; a 0x0DAB
elige_sexo_0D73:
	ld hl,00000h		;0d73
	ld (00b36h),hl		;0d76   ; pinta_atributo_v3 = 0
	ld hl,(00166h)		;0d79   ; aguante
	ld de,0000ah		;0d7c
	add hl,de			;0d7f
	ld (00166h),hl		;0d80   ; aguante += 10
	ld hl,00002h		;0d83   ; Primer parametro de pinta_atributo: 2
	call pinta_atributo		;0d86   ; r11 = pinta_atributo(2)
	ld hl,00001h		;0d89
	jp elige_sexo_0DAE		;0d8c   ; HL = 1; a 0x0DAE
elige_sexo_0D8F:
	ld hl,00001h		;0d8f
	ld (00b36h),hl		;0d92   ; pinta_atributo_v3 = 1
	ld hl,(00168h)		;0d95   ; carisma
	ld de,0000ah		;0d98
	add hl,de			;0d9b
	ld (00168h),hl		;0d9c   ; carisma += 10
	ld hl,00003h		;0d9f   ; Primer parametro de pinta_atributo: 3
	call pinta_atributo		;0da2   ; r12 = pinta_atributo(3)
	ld hl,00001h		;0da5
	jp elige_sexo_0DAE		;0da8   ; HL = 1; a 0x0DAE
elige_sexo_0DAB:
	ld hl,00000h		;0dab   ; HL = 0
elige_sexo_0DAE:
	ld a,l			;0dae
	or h			;0daf
	jp z,elige_sexo_0D60		;0db0   ; if (HL == 0) a 0x0D60
	ld de,0000eh		;0db3   ; Renglon: 14
	ld hl,0000ah		;0db6   ; Columna: 10
	call situa		;0db9   ; situa(10, 14)
	ld hl,00e08h		;0dbc   ; Primer parametro de escribe: txt_0E08
	call escribe		;0dbf   ; escribe(txt_0E08)
	ld hl,(00b36h)		;0dc2   ; pinta_atributo_v3
	ld a,l			;0dc5
	or h			;0dc6
	jp nz,elige_sexo_0DD3		;0dc7   ; if (pinta_atributo_v3 != 0) a 0x0DD3
	ld hl,00e0fh		;0dca   ; Primer parametro de escribe: txt_0E0F
	call escribe		;0dcd   ; r15 = escribe(txt_0E0F)
	jp elige_sexo_0DD9		;0dd0   ; a 0x0DD9
elige_sexo_0DD3:
	ld hl,00e19h		;0dd3   ; Primer parametro de escribe: txt_0E19
	call escribe		;0dd6   ; escribe(txt_0E19)
elige_sexo_0DD9:
	ld hl,(00b36h)		;0dd9   ; pinta_atributo_v3
	ret			;0ddc   ; vuelve con pinta_atributo_v3

; ----------------------------------------------------------------------
; DATOS txt_0DDD: "せいべつの せんたく:"
;   0x0ddd..0x0dea  (13 bytes)
DATA_txt_0DDD:
	defb 0beh,0b2h,0cdh,0deh,0c2h,0c9h,020h,0beh,0ddh,0c0h,0b8h,03ah,000h	; 0ddd  ...... ....:.

; ----------------------------------------------------------------------
; DATOS txt_0DEA: "a)<81>Male(オトコ)"
;   0x0dea..0x0df8  (14 bytes)
DATA_txt_0DEA:
	defb 061h,029h,081h,040h,04dh,061h,06ch,065h,028h,0b5h,0c4h,0bah,029h,000h	; 0dea  a).@Male(...).

; ----------------------------------------------------------------------
; DATOS txt_0DF8: "b)<81>Female(オンナ)"
;   0x0df8..0x0e08  (16 bytes)
DATA_txt_0DF8:
	defb 062h,029h,081h,040h,046h,065h,06dh,061h,06ch,065h,028h,0b5h,0ddh,0c5h,029h,000h	; 0df8  b).@Female(...).

; ----------------------------------------------------------------------
; DATOS txt_0E08: "せいべつ:"
;   0x0e08..0x0e0f  (7 bytes)
DATA_txt_0E08:
	defb 0beh,0b2h,0cdh,0deh,0c2h,03ah,000h	; 0e08

; ----------------------------------------------------------------------
; DATOS txt_0E0F: "Male(おとこ)"
;   0x0e0f..0x0e19  (10 bytes)
DATA_txt_0E0F:
	defb 04dh,061h,06ch,065h,028h,0b5h,0c4h,0bah,029h,000h	; 0e0f  Male(...).

; ----------------------------------------------------------------------
; DATOS txt_0E19: "Female(おんな)"
;   0x0e19..0x0e25  (12 bytes)
DATA_txt_0E19:
	defb 046h,065h,06dh,061h,06ch,065h,028h,0b5h,0ddh,0c5h,029h,000h	; 0e19  Female(...).

; ======================================================================
; CODIGO 0x0e25..0x0f56  (305 bytes)
; ======================================================================


elige_oficio:		; Guerrero, +10 fuerza y agilidad; clerigo, +10 sabiduria; mago, +10 inteligencia; ladron, +10 agilidad
	ld hl,00000h		;0e25
	push hl			;0e28   ; Color: 0
	ld hl,000bfh		;0e29
	push hl			;0e2c   ; A y: 191
	ld bc,001dfh		;0e2d   ; A x: 479
	ld de,00090h		;0e30   ; De y: 144
	ld hl,00020h		;0e33   ; De x: 32
	call rellena		;0e36   ; rellena(32, 144, 479, 191, 0)
	pop bc			;0e39   ; Fuera de la pila: A y
	pop bc			;0e3a   ; Fuera de la pila: Color
	ld de,00011h		;0e3b   ; Renglon: 17
	ld hl,00007h		;0e3e   ; Columna: 7
	call situa		;0e41   ; situa(7, 17)
	ld hl,00f56h		;0e44   ; Primer parametro de escribe: txt_0F56
	call escribe		;0e47   ; escribe(txt_0F56)
	ld de,00013h		;0e4a   ; Renglon: 19
	ld hl,00008h		;0e4d   ; Columna: 8
	call situa		;0e50   ; situa(8, 19)
	ld hl,00f65h		;0e53   ; Primer parametro de escribe: txt_0F65
	call escribe		;0e56   ; escribe(txt_0F65)
	ld de,00014h		;0e59   ; Renglon: 20
	ld hl,00008h		;0e5c   ; Columna: 8
	call situa		;0e5f   ; situa(8, 20)
	ld hl,00f75h		;0e62   ; Primer parametro de escribe: txt_0F75
	call escribe		;0e65   ; escribe(txt_0F75)
	ld de,00015h		;0e68   ; Renglon: 21
	ld hl,00008h		;0e6b   ; Columna: 8
	call situa		;0e6e   ; situa(8, 21)
	ld hl,00f85h		;0e71   ; Primer parametro de escribe: txt_0F85
	call escribe		;0e74   ; escribe(txt_0F85)
	ld de,00016h		;0e77   ; Renglon: 22
	ld hl,00008h		;0e7a   ; Columna: 8
	call situa		;0e7d   ; situa(8, 22)
	ld hl,00f97h		;0e80   ; Primer parametro de escribe: txt_0F97
	call escribe		;0e83   ; escribe(txt_0F97)
	ld de,00011h		;0e86   ; Renglon: 17
	ld hl,00015h		;0e89   ; Columna: 21
	call situa		;0e8c   ; situa(21, 17)
elige_oficio_0E8F:
	call espera_orden		;0e8f   ; r13 = espera_orden()
	call toupper		;0e92   ; r14 = toupper(r13)
	cp 041h		;0e95
	jp z,elige_oficio_0EAC		;0e97   ; A = r14; if (r14 == 65'A') a 0x0EAC
	cp 042h		;0e9a
	jp z,elige_oficio_0ED8		;0e9c   ; if (A == 66'B') a 0x0ED8
	cp 043h		;0e9f
	jp z,elige_oficio_0EF4		;0ea1   ; if (A == 67'C') a 0x0EF4
	cp 044h		;0ea4
	jp z,elige_oficio_0F10		;0ea6   ; if (A == 68'D') a 0x0F10
	jp elige_oficio_0F2C		;0ea9   ; a 0x0F2C
elige_oficio_0EAC:
	ld hl,00000h		;0eac
	ld (00b38h),hl		;0eaf   ; pinta_atributo_v4 = 0
	ld hl,(00162h)		;0eb2   ; atributos
	ld de,0000ah		;0eb5
	add hl,de			;0eb8
	ld (00162h),hl		;0eb9   ; atributos += 10
	ld hl,(00164h)		;0ebc   ; agilidad
	ld de,0000ah		;0ebf
	add hl,de			;0ec2
	ld (00164h),hl		;0ec3   ; agilidad += 10
	ld hl,00000h		;0ec6   ; Primer parametro de pinta_atributo: 0
	call pinta_atributo		;0ec9   ; pinta_atributo(0)
	ld hl,00001h		;0ecc   ; Primer parametro de pinta_atributo: 1
	call pinta_atributo		;0ecf   ; r16 = pinta_atributo(1)
	ld hl,00001h		;0ed2
	jp elige_oficio_0F2F		;0ed5   ; HL = 1; a 0x0F2F
elige_oficio_0ED8:
	ld hl,00001h		;0ed8
	ld (00b38h),hl		;0edb   ; pinta_atributo_v4 = 1
	ld hl,(0016ah)		;0ede   ; sabiduria
	ld de,0000ah		;0ee1
	add hl,de			;0ee4
	ld (0016ah),hl		;0ee5   ; sabiduria += 10
	ld hl,00004h		;0ee8   ; Primer parametro de pinta_atributo: 4
	call pinta_atributo		;0eeb   ; r17 = pinta_atributo(4)
	ld hl,00001h		;0eee
	jp elige_oficio_0F2F		;0ef1   ; HL = 1; a 0x0F2F
elige_oficio_0EF4:
	ld hl,00002h		;0ef4
	ld (00b38h),hl		;0ef7   ; pinta_atributo_v4 = 2
	ld hl,(0016ch)		;0efa   ; inteligencia
	ld de,0000ah		;0efd
	add hl,de			;0f00
	ld (0016ch),hl		;0f01   ; inteligencia += 10
	ld hl,00005h		;0f04   ; Primer parametro de pinta_atributo: 5
	call pinta_atributo		;0f07   ; r18 = pinta_atributo(5)
	ld hl,00001h		;0f0a
	jp elige_oficio_0F2F		;0f0d   ; HL = 1; a 0x0F2F
elige_oficio_0F10:
	ld hl,00003h		;0f10
	ld (00b38h),hl		;0f13   ; pinta_atributo_v4 = 3
	ld hl,(00164h)		;0f16   ; agilidad
	ld de,0000ah		;0f19
	add hl,de			;0f1c
	ld (00164h),hl		;0f1d   ; agilidad += 10
	ld hl,00001h		;0f20   ; Primer parametro de pinta_atributo: 1
	call pinta_atributo		;0f23   ; r19 = pinta_atributo(1)
	ld hl,00001h		;0f26
	jp elige_oficio_0F2F		;0f29   ; HL = 1; a 0x0F2F
elige_oficio_0F2C:
	ld hl,00000h		;0f2c   ; HL = 0
elige_oficio_0F2F:
	ld a,l			;0f2f
	or h			;0f30
	jp z,elige_oficio_0E8F		;0f31   ; if (HL == 0) a 0x0E8F
	ld de,0000fh		;0f34   ; Renglon: 15
	ld hl,0000ah		;0f37   ; Columna: 10
	call situa		;0f3a   ; situa(10, 15)
	ld hl,00fa7h		;0f3d   ; Primer parametro de escribe: txt_0FA7
	call escribe		;0f40   ; escribe(txt_0FA7)
	ld hl,(00b38h)		;0f43   ; pinta_atributo_v4
	add hl,hl			;0f46
	ld de,00258h		;0f47
	add hl,de			;0f4a
	ld e,(hl)			;0f4b   ; Primer parametro de escribe: nombres_de_oficios[pinta_atributo_v4]
	inc hl			;0f4c
	ld d,(hl)			;0f4d
	ex de,hl			;0f4e
	call escribe		;0f4f   ; r22 = escribe(nombres_de_oficios[pinta_atributo_v4])
	ld hl,(00b38h)		;0f52   ; pinta_atributo_v4
	ret			;0f55   ; vuelve con pinta_atributo_v4

; ----------------------------------------------------------------------
; DATOS txt_0F56: "しょくぎょうの せんたく:"
;   0x0f56..0x0f65  (15 bytes)
DATA_txt_0F56:
	defb 0bch,0aeh,0b8h,0b7h,0deh,0aeh,0b3h,0c9h,020h,0beh,0ddh,0c0h,0b8h,03ah,000h	; 0f56  ........ ....:.

; ----------------------------------------------------------------------
; DATOS txt_0F65: "a) Fighter(せんし)"
;   0x0f65..0x0f75  (16 bytes)
DATA_txt_0F65:
	defb 061h,029h,020h,046h,069h,067h,068h,074h,065h,072h,028h,0beh,0ddh,0bch,029h,000h	; 0f65  a) Fighter(...).

; ----------------------------------------------------------------------
; DATOS txt_0F75: "b) Cleric(そうりょ)"
;   0x0f75..0x0f85  (16 bytes)
DATA_txt_0F75:
	defb 062h,029h,020h,043h,06ch,065h,072h,069h,063h,028h,0bfh,0b3h,0d8h,0aeh,029h,000h	; 0f75  b) Cleric(....).

; ----------------------------------------------------------------------
; DATOS txt_0F85: "c) Wizard(まじゅつし)"
;   0x0f85..0x0f97  (18 bytes)
DATA_txt_0F85:
	defb 063h,029h,020h,057h,069h,07ah,061h,072h,064h,028h,0cfh,0bch,0deh,0adh,0c2h,0bch	; 0f85  c) Wizard(......
	defb 029h,000h	; 0f95

; ----------------------------------------------------------------------
; DATOS txt_0F97: "d) Thief(とうぞく)"
;   0x0f97..0x0fa7  (16 bytes)
DATA_txt_0F97:
	defb 064h,029h,020h,054h,068h,069h,065h,066h,028h,0c4h,0b3h,0bfh,0deh,0b8h,029h,000h	; 0f97  d) Thief(.....).

; ----------------------------------------------------------------------
; DATOS txt_0FA7: "しょくぎょう:"
;   0x0fa7..0x0fb0  (9 bytes)
DATA_txt_0FA7:
	defb 0bch,0aeh,0b8h,0b7h,0deh,0aeh,0b3h,03ah,000h	; 0fa7  .......:.

; ======================================================================
; CODIGO 0x0fb0..0x1082  (210 bytes)
; ======================================================================


pide_nombre:		; Hasta diez letras
	ld hl,00000h		;0fb0
	ld (00b3ch),hl		;0fb3   ; pinta_atributo_v6 = 0
	ld hl,00000h		;0fb6
	ld (00b3ah),hl		;0fb9   ; pinta_atributo_v5 = 0
	ld hl,00000h		;0fbc
	push hl			;0fbf   ; Color: 0
	ld hl,000bfh		;0fc0
	push hl			;0fc3   ; A y: 191
	ld bc,001dfh		;0fc4   ; A x: 479
	ld de,00080h		;0fc7   ; De y: 128
	ld hl,00020h		;0fca   ; De x: 32
	call rellena		;0fcd   ; rellena(32, 128, 479, 191, 0)
	pop bc			;0fd0   ; Fuera de la pila: A y
	pop bc			;0fd1   ; Fuera de la pila: Color
	ld de,00011h		;0fd2   ; Renglon: 17
	ld hl,00002h		;0fd5   ; Columna: 2
	call situa		;0fd8   ; situa(2, 17)
	ld hl,01082h		;0fdb   ; Primer parametro de escribe: txt_1082
	call escribe		;0fde   ; escribe(txt_1082)
pide_nombre_0FE1:
	call espera_orden		;0fe1   ; r4 = espera_orden()
	ld c,a			;0fe4
	cp 021h		;0fe5
	jp c,pide_nombre_0FF6		;0fe7   ; C = r4; if (r4 < 33'!') a 0x0FF6
	ld hl,(00b3ah)		;0fea   ; pinta_atributo_v5
	ld de,0000ah		;0fed
	call compara_con_signo		;0ff0
	jp c,pide_nombre_1010		;0ff3   ; if (pinta_atributo_v5 < 10) a 0x1010
pide_nombre_0FF6:
	ld a,c			;0ff6
	cp 020h		;0ff7
	jp nz,pide_nombre_1026		;0ff9   ; if ((char)BC != 32) a 0x1026
	ld hl,(00b3ah)		;0ffc   ; pinta_atributo_v5
	ld a,l			;0fff
	or h			;1000
	jp z,pide_nombre_1026		;1001   ; if (pinta_atributo_v5 == 0) a 0x1026
	ld hl,(00b3ah)		;1004   ; pinta_atributo_v5
	ld de,0000ah		;1007
	call compara_con_signo		;100a
	jp nc,pide_nombre_1026		;100d   ; if (pinta_atributo_v5 >= 10) a 0x1026
pide_nombre_1010:
	ld hl,(00b3ah)		;1010   ; pinta_atributo_v5
	inc hl			;1013
	ld (00b3ah),hl		;1014   ; pinta_atributo_v5++
	ld de,00149h		;1017
	add hl,de			;101a   ; Letra: 330+pinta_atributo_v5
	ld (hl),c			;101b   ; nombre[pinta_atributo_v5] = (char)BC
	ld a,c			;101c
	ld de,00007h		;101d   ; Color: 7
	call pon_letra		;1020   ; r5 = pon_letra(330+pinta_atributo_v5, 7)
	jp pide_nombre_106B		;1023   ; a 0x106B
pide_nombre_1026:
	ld a,c			;1026
	cp 002h		;1027
	jp z,pide_nombre_1032		;1029   ; if ((char)BC == 2) a 0x1032
	ld a,c			;102c
	cp 008h		;102d
	jp nz,pide_nombre_104E		;102f   ; if ((char)BC != 8) a 0x104E
pide_nombre_1032:
	ld hl,(00b3ah)		;1032   ; pinta_atributo_v5
	ld a,l			;1035
	or h			;1036
	jp z,pide_nombre_104E		;1037   ; if (pinta_atributo_v5 == 0) a 0x104E
	ld hl,(00b3ah)		;103a   ; pinta_atributo_v5
	dec hl			;103d
	ld (00b3ah),hl		;103e   ; pinta_atributo_v5--
	ld de,00013h		;1041
	add hl,de			;1044   ; Columna: (char)(pinta_atributo_v5+18)
	ld de,00011h		;1045   ; Renglon: 17
	call situa		;1048   ; r6 = situa((char)(pinta_atributo_v5+18), 17)
	jp pide_nombre_106B		;104b   ; a 0x106B
pide_nombre_104E:
	ld a,c			;104e
	cp 00dh		;104f
	jp nz,pide_nombre_106B		;1051   ; if ((char)BC != 13) a 0x106B
	ld hl,(00b3ah)		;1054   ; pinta_atributo_v5
	ld a,l			;1057
	or h			;1058
	jp z,pide_nombre_106B		;1059   ; if (pinta_atributo_v5 == 0) a 0x106B
	ld hl,(00b3ah)		;105c   ; pinta_atributo_v5
	ld de,0014ah		;105f
	add hl,de			;1062
	ld (hl),000h		;1063   ; nombre[pinta_atributo_v5] = 0
	ld hl,00001h		;1065
	ld (00b3ch),hl		;1068   ; pinta_atributo_v6 = 1
pide_nombre_106B:
	ld hl,(00b3ch)		;106b   ; pinta_atributo_v6
	ld a,l			;106e
	or h			;106f
	jp z,pide_nombre_0FE1		;1070   ; if (pinta_atributo_v6 == 0) a 0x0FE1
	ld de,00004h		;1073   ; Renglon: 4
	ld hl,0000bh		;1076   ; Columna: 11
	call situa		;1079   ; r7 = situa(11, 4)
	ld hl,0014ah		;107c
	jp escribe		;107f   ; vuelve con escribe(330)

; ----------------------------------------------------------------------
; DATOS txt_1082: "そのキャラクターの なまえは? :"
;   0x1082..0x1096  (20 bytes)
DATA_txt_1082:
	defb 0bfh,0c9h,040h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,040h,0c9h,020h,0c5h,0cfh,0b4h,0cah	; 1082  ..@......@. ....
	defb 03fh,020h,03ah,000h	; 1092

; ======================================================================
; CODIGO 0x1096..0x10ae  (24 bytes)
; ======================================================================


titulo_de_la_creacion:
	ld de,00000h		;1096   ; Renglon: 0
	ld hl,00009h		;1099   ; Columna: 9
	call adorno_izquierdo		;109c   ; adorno_izquierdo(9, 0)
	ld hl,010aeh		;109f   ; Primer parametro de escribe: txt_10AE
	call escribe		;10a2   ; r2 = escribe(txt_10AE)
	ld de,00000h		;10a5
	ld hl,00018h		;10a8
	jp adorno_derecho		;10ab   ; vuelve con adorno_derecho(24, 0)

; ----------------------------------------------------------------------
; DATOS txt_10AE: " キャラクターの さくせい "
;   0x10ae..0x10bf  (17 bytes)
DATA_txt_10AE:
	defb 020h,040h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,040h,0c9h,020h,0bbh,0b8h,0beh,0b2h,020h	; 10ae   @......@. .... 
	defb 000h	; 10be

; ======================================================================
; CODIGO 0x10bf..0x1108  (73 bytes)
; ======================================================================


pitido:
	ld hl,00001h		;10bf
	jp ruido		;10c2   ; vuelve con ruido(1)
pregunta_guardar:
	ld hl,00000h		;10c5
	push hl			;10c8   ; Color: 0
	ld hl,000bfh		;10c9
	push hl			;10cc   ; A y: 191
	ld bc,001dfh		;10cd   ; A x: 479
	ld de,00080h		;10d0   ; De y: 128
	ld hl,00020h		;10d3   ; De x: 32
	call rellena		;10d6   ; rellena(32, 128, 479, 191, 0)
	pop bc			;10d9   ; Fuera de la pila: A y
	pop bc			;10da   ; Fuera de la pila: Color
	ld de,00016h		;10db   ; Renglon: 22
	ld hl,00003h		;10de   ; Columna: 3
	call situa		;10e1   ; situa(3, 22)
	ld hl,01108h		;10e4   ; Primer parametro de escribe: txt_1108
	call escribe		;10e7   ; escribe(txt_1108)
pregunta_guardar_10EA:
	call espera_orden		;10ea   ; r4 = espera_orden()
	call toupper		;10ed   ; r5 = toupper(r4)
	cp 059h		;10f0
	jp nz,pregunta_guardar_10FF		;10f2   ; A = r5; if (r5 != 89'Y') a 0x10FF
	ld hl,01119h		;10f5   ; Primer parametro de escribe: txt_1119
	call escribe		;10f8   ; r6 = escribe(txt_1119)
	ld hl,00001h		;10fb
	ret			;10fe   ; vuelve con 1
pregunta_guardar_10FF:
	cp 04eh		;10ff
	jp nz,pregunta_guardar_10EA		;1101   ; if (A != 78'N') a 0x10EA
	ld hl,00000h		;1104
	ret			;1107   ; vuelve con 0

; ----------------------------------------------------------------------
; DATOS txt_1108: "ほぞんしますか? (Y-N) "
;   0x1108..0x1119  (17 bytes)
DATA_txt_1108:
	defb 0ceh,0bfh,0deh,0ddh,0bch,0cfh,0bdh,0b6h,03fh,020h,028h,059h,02dh,04eh,029h,020h	; 1108  ........? (Y-N) 
	defb 000h	; 1118

; ----------------------------------------------------------------------
; DATOS txt_1119: "Yes"
;   0x1119..0x111d  (4 bytes)
DATA_txt_1119:
	defb 059h,065h,073h,000h	; 1119

; ======================================================================
; CODIGO 0x111d..0x1145  (40 bytes)
; ======================================================================


borra_flechas:
	ld (00b3eh),hl		;111d   ; pinta_atributo_v7 = HL
	ld de,00006h		;1120
	add hl,de			;1123   ; Renglon: (char)(HL+6)
	ex de,hl			;1124
	ld hl,00003h		;1125   ; Columna: 3
	call situa		;1128   ; situa(3, (char)(HL+6))
	ld hl,01145h		;112b   ; Primer parametro de escribe: txt_1145
	call escribe		;112e   ; escribe(txt_1145)
	ld hl,(00b3eh)		;1131   ; pinta_atributo_v7
	ld de,00006h		;1134
	add hl,de			;1137   ; Renglon: (char)(pinta_atributo_v7+6)
	ex de,hl			;1138
	ld hl,0001bh		;1139   ; Columna: 27
	call situa		;113c   ; r3 = situa(27, (char)(pinta_atributo_v7+6))
	ld hl,01147h		;113f   ; txt_1147
	jp escribe		;1142   ; vuelve con escribe(txt_1147)

; ----------------------------------------------------------------------
; DATOS txt_1145: " "
;   0x1145..0x1147  (2 bytes)
DATA_txt_1145:
	defb 020h,000h	; 1145

; ----------------------------------------------------------------------
; DATOS txt_1147: " "
;   0x1147..0x1149  (2 bytes)
DATA_txt_1147:
	defb 020h,000h	; 1147

; ======================================================================
; CODIGO 0x1149..0x1312  (457 bytes)
; ======================================================================


pon_flechas:
	ld (00b40h),hl		;1149   ; pinta_atributo_v8 = HL
	ld de,00006h		;114c
	add hl,de			;114f   ; Renglon: (char)(HL+6)
	ex de,hl			;1150
	ld hl,00003h		;1151   ; Columna: 3
	call adorno_izquierdo		;1154   ; r1 = adorno_izquierdo(3, (char)(HL+6))
	ld hl,(00b40h)		;1157   ; pinta_atributo_v8
	ld de,00006h		;115a
	add hl,de			;115d
	ex de,hl			;115e
	ld hl,0001bh		;115f
	jp adorno_derecho		;1162   ; vuelve con adorno_derecho(27, (char)(pinta_atributo_v8+6))
baja_atributo:		; No baja de 10
	ld (00b42h),hl		;1165   ; pinta_atributo_v9 = HL
	add hl,hl			;1168
	ld de,00162h		;1169
	add hl,de			;116c
	ld e,(hl)			;116d
	inc hl			;116e
	ld d,(hl)			;116f
	ld hl,0000ah		;1170
	call compara_con_signo		;1173
	jp nc,baja_atributo_1194		;1176   ; if (10 >= atributos[HL]) a 0x1194
	ld hl,(00b42h)		;1179   ; pinta_atributo_v9
	add hl,hl			;117c
	ld de,00162h		;117d
	add hl,de			;1180
	ld a,(hl)			;1181
	sub 001h		;1182
	ld (hl),a			;1184
	inc hl			;1185
	ld a,(hl)			;1186
	sbc a,000h		;1187
	ld (hl),a			;1189   ; atributos[pinta_atributo_v9]--
	ld hl,(00b42h)		;118a   ; Primer parametro de pinta_atributo: pinta_atributo_v9
	call pinta_atributo		;118d   ; r1 = pinta_atributo(pinta_atributo_v9)
	ld hl,00001h		;1190
	ret			;1193   ; vuelve con 1
baja_atributo_1194:
	ld hl,00000h		;1194
	ret			;1197   ; vuelve con 0
sube_atributo:		; No pasa de 25, y hacen falta puntos por repartir
	ld (00b44h),hl		;1198   ; pinta_atributo_v10 = HL
	add hl,hl			;119b
	ld de,00162h		;119c
	add hl,de			;119f
	ld e,(hl)			;11a0
	inc hl			;11a1
	ld d,(hl)			;11a2
	ex de,hl			;11a3
	ld de,00019h		;11a4
	call compara_con_signo		;11a7
	jp nc,sube_atributo_11D0		;11aa   ; if (atributos[HL] >= 25) a 0x11D0
	ld hl,(00b30h)		;11ad   ; puntos_por_repartir
	ld a,l			;11b0
	or h			;11b1
	jp z,sube_atributo_11D0		;11b2   ; if (puntos_por_repartir == 0) a 0x11D0
	ld hl,(00b44h)		;11b5   ; pinta_atributo_v10
	add hl,hl			;11b8
	ld de,00162h		;11b9
	add hl,de			;11bc
	ld a,(hl)			;11bd
	add a,001h		;11be
	ld (hl),a			;11c0
	inc hl			;11c1
	ld a,(hl)			;11c2
	adc a,000h		;11c3
	ld (hl),a			;11c5   ; atributos[pinta_atributo_v10]++
	ld hl,(00b44h)		;11c6   ; Primer parametro de pinta_atributo: pinta_atributo_v10
	call pinta_atributo		;11c9   ; r1 = pinta_atributo(pinta_atributo_v10)
	ld hl,00001h		;11cc
	ret			;11cf   ; vuelve con 1
sube_atributo_11D0:
	ld hl,00000h		;11d0
	ret			;11d3   ; vuelve con 0
atributo_de_arriba:
	push hl			;11d4
	call borra_flechas		;11d5   ; borra_flechas(HL)
	pop hl			;11d8
	dec hl			;11d9
	inc h			;11da
	dec h			;11db
	jp p,atributo_de_arriba_11E2		;11dc   ; HL = HL-1; if (HL >= 0) a 0x11E2
	ld hl,00005h		;11df   ; HL = 5
atributo_de_arriba_11E2:
	push hl			;11e2
	call pon_flechas		;11e3   ; r2 = pon_flechas(HL)
	pop hl			;11e6
	ret			;11e7   ; vuelve con HL
atributo_de_abajo:
	ld (00b46h),hl		;11e8   ; pinta_atributo_v11 = HL
	call borra_flechas		;11eb   ; borra_flechas(HL)
	ld hl,(00b46h)		;11ee   ; pinta_atributo_v11
	inc hl			;11f1
	ld (00b46h),hl		;11f2   ; pinta_atributo_v11++
	ex de,hl			;11f5
	ld hl,00005h		;11f6
	call compara_con_signo		;11f9
	jp nc,atributo_de_abajo_1205		;11fc   ; if (5 >= pinta_atributo_v11+1) a 0x1205
	ld hl,00000h		;11ff
	ld (00b46h),hl		;1202   ; pinta_atributo_v11 = 0
atributo_de_abajo_1205:
	ld hl,(00b46h)		;1205   ; Primer parametro de pon_flechas: pinta_atributo_v11
	call pon_flechas		;1208   ; r2 = pon_flechas(pinta_atributo_v11)
	ld hl,(00b46h)		;120b   ; pinta_atributo_v11
	ret			;120e   ; vuelve con pinta_atributo_v11
pantalla_atributos:
	ld hl,00000h		;120f
	push hl			;1212   ; Color: 0
	ld hl,000b7h		;1213
	push hl			;1216   ; A y: 183
	ld bc,001dfh		;1217   ; A x: 479
	ld de,00008h		;121a   ; De y: 8
	ld hl,00020h		;121d   ; De x: 32
	call rellena		;1220   ; rellena(32, 8, 479, 183, 0)
	pop bc			;1223   ; Fuera de la pila: A y
	pop bc			;1224   ; Fuera de la pila: Color
	ld de,00004h		;1225   ; Renglon: 4
	ld hl,00005h		;1228   ; Columna: 5
	call situa		;122b   ; situa(5, 4)
	ld hl,01312h		;122e   ; Primer parametro de escribe: txt_1312
	call escribe		;1231   ; escribe(txt_1312)
	ld de,00006h		;1234   ; Renglon: 6
	ld hl,00005h		;1237   ; Columna: 5
	call situa		;123a   ; situa(5, 6)
	ld hl,01327h		;123d   ; Primer parametro de escribe: txt_1327
	call escribe		;1240   ; escribe(txt_1327)
	ld de,00007h		;1243   ; Renglon: 7
	ld hl,00005h		;1246   ; Columna: 5
	call situa		;1249   ; situa(5, 7)
	ld hl,0133dh		;124c   ; Primer parametro de escribe: txt_133D
	call escribe		;124f   ; escribe(txt_133D)
	ld de,00008h		;1252   ; Renglon: 8
	ld hl,00005h		;1255   ; Columna: 5
	call situa		;1258   ; situa(5, 8)
	ld hl,01353h		;125b   ; Primer parametro de escribe: txt_1353
	call escribe		;125e   ; escribe(txt_1353)
	ld de,00009h		;1261   ; Renglon: 9
	ld hl,00005h		;1264   ; Columna: 5
	call situa		;1267   ; situa(5, 9)
	ld hl,01369h		;126a   ; Primer parametro de escribe: txt_1369
	call escribe		;126d   ; escribe(txt_1369)
	ld de,0000ah		;1270   ; Renglon: 10
	ld hl,00005h		;1273   ; Columna: 5
	call situa		;1276   ; situa(5, 10)
	ld hl,0137fh		;1279   ; Primer parametro de escribe: txt_137F
	call escribe		;127c   ; escribe(txt_137F)
	ld de,0000bh		;127f   ; Renglon: 11
	ld hl,00005h		;1282   ; Columna: 5
	call situa		;1285   ; situa(5, 11)
	ld hl,01395h		;1288   ; Primer parametro de escribe: txt_1395
	call escribe		;128b   ; escribe(txt_1395)
	ld de,00011h		;128e   ; Renglon: 17
	ld hl,00002h		;1291   ; Columna: 2
	call situa		;1294   ; situa(2, 17)
	ld hl,013abh		;1297   ; Primer parametro de escribe: txt_13AB
	call escribe		;129a   ; escribe(txt_13AB)
	ld de,00012h		;129d   ; Renglon: 18
	ld hl,00002h		;12a0   ; Columna: 2
	call situa		;12a3   ; situa(2, 18)
	ld hl,013cah		;12a6   ; Primer parametro de escribe: txt_13CA
	call escribe		;12a9   ; escribe(txt_13CA)
	ld de,00013h		;12ac   ; Renglon: 19
	ld hl,00002h		;12af   ; Columna: 2
	call situa		;12b2   ; situa(2, 19)
	ld hl,013e4h		;12b5   ; Primer parametro de escribe: txt_13E4
	call escribe		;12b8   ; escribe(txt_13E4)
	ld de,00014h		;12bb   ; Renglon: 20
	ld hl,00002h		;12be   ; Columna: 2
	call situa		;12c1   ; situa(2, 20)
	ld hl,013f5h		;12c4   ; Primer parametro de escribe: txt_13F5
	call escribe		;12c7   ; escribe(txt_13F5)
	ld de,00015h		;12ca   ; Renglon: 21
	ld hl,00002h		;12cd   ; Columna: 2
	call situa		;12d0   ; situa(2, 21)
	ld hl,01406h		;12d3   ; Primer parametro de escribe: txt_1406
	call escribe		;12d6   ; escribe(txt_1406)
	ld de,00016h		;12d9   ; Renglon: 22
	ld hl,00002h		;12dc   ; Columna: 2
	call situa		;12df   ; situa(2, 22)
	ld hl,01416h		;12e2   ; Primer parametro de escribe: txt_1416
	call escribe		;12e5   ; escribe(txt_1416)
	ld de,00017h		;12e8   ; Renglon: 23
	ld hl,00002h		;12eb   ; Columna: 2
	call situa		;12ee   ; situa(2, 23)
	ld hl,01430h		;12f1   ; Primer parametro de escribe: txt_1430
	call escribe		;12f4   ; escribe(txt_1430)
	ld bc,00000h		;12f7   ; BC = 0
pantalla_atributos_12FA:
	ld hl,00005h		;12fa
	call compara_bc_con_signo		;12fd
	ret c			;1300   ; if (5 < BC) vuelve
	ld l,c			;1301
	ld h,b			;1302
	add hl,hl			;1303
	ld de,00162h		;1304
	add hl,de			;1307
	ld de,0000ah		;1308
	ld (hl),e			;130b
	inc hl			;130c
	ld (hl),d			;130d   ; atributos[BC] = 10
	inc bc			;130e
	jp pantalla_atributos_12FA		;130f   ; BC = BC+1; a 0x12FA

; ----------------------------------------------------------------------
; DATOS txt_1312: "のこっている のうりょくポイント:"
;   0x1312..0x1327  (21 bytes)
DATA_txt_1312:
	defb 0c9h,0bah,0afh,0c3h,0b2h,0d9h,020h,0c9h,0b3h,0d8h,0aeh,0b8h,040h,0ceh,0dfh,0b2h	; 1312  ...... .....@...
	defb 0ddh,0c4h,040h,03ah,000h	; 1322

; ----------------------------------------------------------------------
; DATOS txt_1327: "Strength(つよさ)......10"
;   0x1327..0x133d  (22 bytes)
DATA_txt_1327:
	defb 053h,074h,072h,065h,06eh,067h,074h,068h,028h,0c2h,0d6h,0bbh,029h,02eh,02eh,02eh	; 1327  Strength(...)...
	defb 02eh,02eh,02eh,031h,030h,000h	; 1337

; ----------------------------------------------------------------------
; DATOS txt_133D: "Agility(すばやさ).....10"
;   0x133d..0x1353  (22 bytes)
DATA_txt_133D:
	defb 041h,067h,069h,06ch,069h,074h,079h,028h,0bdh,0cah,0deh,0d4h,0bbh,029h,02eh,02eh	; 133d  Agility(.....)..
	defb 02eh,02eh,02eh,031h,030h,000h	; 134d

; ----------------------------------------------------------------------
; DATOS txt_1353: "Stamina(たいりょく).....10"
;   0x1353..0x1369  (22 bytes)
DATA_txt_1353:
	defb 053h,074h,061h,06dh,069h,06eh,061h,028h,0c0h,0b2h,0d8h,0aeh,0b8h,029h,02eh,02eh	; 1353  Stamina(.....)..
	defb 02eh,02eh,02eh,031h,030h,000h	; 1363

; ----------------------------------------------------------------------
; DATOS txt_1369: "Charisma(みりょく).....10"
;   0x1369..0x137f  (22 bytes)
DATA_txt_1369:
	defb 043h,068h,061h,072h,069h,073h,06dh,061h,028h,0d0h,0d8h,0aeh,0b8h,029h,02eh,02eh	; 1369  Charisma(....)..
	defb 02eh,02eh,02eh,031h,030h,000h	; 1379

; ----------------------------------------------------------------------
; DATOS txt_137F: "Wisdom(けんめいさ)......10"
;   0x137f..0x1395  (22 bytes)
DATA_txt_137F:
	defb 057h,069h,073h,064h,06fh,06dh,028h,0b9h,0ddh,0d2h,0b2h,0bbh,029h,02eh,02eh,02eh	; 137f  Wisdom(.....)...
	defb 02eh,02eh,02eh,031h,030h,000h	; 138f

; ----------------------------------------------------------------------
; DATOS txt_1395: "Intelligence(ちりょく).10"
;   0x1395..0x13ab  (22 bytes)
DATA_txt_1395:
	defb 049h,06eh,074h,065h,06ch,06ch,069h,067h,065h,06eh,063h,065h,028h,0c1h,0d8h,0aeh	; 1395  Intelligence(...
	defb 0b8h,029h,02eh,031h,030h,000h	; 13a5

; ----------------------------------------------------------------------
; DATOS txt_13AB: "じょうげの カーソルキーで のうりょくを えらび"
;   0x13ab..0x13ca  (31 bytes)
DATA_txt_13AB:
	defb 0bch,0deh,0aeh,0b3h,0b9h,0deh,0c9h,020h,040h,0b6h,0b0h,0bfh,0d9h,0b7h,0b0h,040h	; 13ab  ....... @......@
	defb 0c3h,0deh,020h,0c9h,0b3h,0d8h,0aeh,0b8h,0a6h,020h,0b4h,0d7h,0cbh,0deh,000h	; 13bb  .. ...... .....

; ----------------------------------------------------------------------
; DATOS txt_13CA: "みぎひだりの カーソルキーで のうりょく"
;   0x13ca..0x13e4  (26 bytes)
DATA_txt_13CA:
	defb 0d0h,0b7h,0deh,0cbh,0c0h,0deh,0d8h,0c9h,020h,040h,0b6h,0b0h,0bfh,0d9h,0b7h,0b0h	; 13ca  ........ @......
	defb 040h,0c3h,0deh,020h,0c9h,0b3h,0d8h,0aeh,0b8h,000h	; 13da  @.. ......

; ----------------------------------------------------------------------
; DATOS txt_13E4: "ポイントを かげんします"
;   0x13e4..0x13f5  (17 bytes)
DATA_txt_13E4:
	defb 040h,0ceh,0dfh,0b2h,0ddh,0c4h,040h,0a6h,020h,0b6h,0b9h,0deh,0ddh,0bch,0cfh,0bdh	; 13e4  @.....@. .......
	defb 000h	; 13f4

; ----------------------------------------------------------------------
; DATOS txt_13F5: "せっていが しゅうりょうしたら"
;   0x13f5..0x1406  (17 bytes)
DATA_txt_13F5:
	defb 0beh,0afh,0c3h,0b2h,0b6h,0deh,020h,0bch,0adh,0b3h,0d8h,0aeh,0b3h,0bch,0c0h,0d7h	; 13f5  ...... .........
	defb 000h	; 1405

; ----------------------------------------------------------------------
; DATOS txt_1406: "スペースキーを おします"
;   0x1406..0x1416  (16 bytes)
DATA_txt_1406:
	defb 040h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,040h,0a6h,020h,0b5h,0bch,0cfh,0bdh,000h	; 1406  @.......@. .....

; ----------------------------------------------------------------------
; DATOS txt_1416: "ちゅうだんするときは ESCキーを おせば"
;   0x1416..0x1430  (26 bytes)
DATA_txt_1416:
	defb 0c1h,0adh,0b3h,0c0h,0deh,0ddh,0bdh,0d9h,0c4h,0b7h,0cah,020h,045h,053h,043h,040h	; 1416  ........... ESC@
	defb 0b7h,0b0h,040h,0a6h,020h,0b5h,0beh,0cah,0deh,000h	; 1426  ..@. .....

; ----------------------------------------------------------------------
; DATOS txt_1430: "さいしょの メインメニューに もどります"
;   0x1430..0x1448  (24 bytes)
DATA_txt_1430:
	defb 0bbh,0b2h,0bch,0aeh,0c9h,020h,040h,0d2h,0b2h,0ddh,0d2h,0c6h,0adh,0b0h,040h,0c6h	; 1430  ..... @.......@.
	defb 020h,0d3h,0c4h,0deh,0d8h,0cfh,0bdh,000h	; 1440   .......

; ======================================================================
; CODIGO 0x1448..0x1481  (57 bytes)
; ======================================================================


no_se_ha_podido_grabar:
	ld de,00012h		;1448   ; Renglon: 18
	ld hl,00002h		;144b   ; Columna: 2
	call situa		;144e   ; situa(2, 18)
	ld de,00002h		;1451   ; Color: 2
	ld hl,01481h		;1454   ; Texto: txt_1481
	call pon_texto		;1457   ; pon_texto(txt_1481, 2)
	ld de,00013h		;145a   ; Renglon: 19
	ld hl,00003h		;145d   ; Columna: 3
	call situa		;1460   ; situa(3, 19)
	ld hl,0149bh		;1463   ; Primer parametro de escribe: txt_149B
	call escribe		;1466   ; escribe(txt_149B)
	ld de,00014h		;1469   ; Renglon: 20
	ld hl,00007h		;146c   ; Columna: 7
	call situa		;146f   ; situa(7, 20)
	ld hl,014b9h		;1472   ; Primer parametro de escribe: txt_14B9
	call escribe		;1475   ; escribe(txt_14B9)
no_se_ha_podido_grabar_1478:
	call espera_orden		;1478   ; r7 = espera_orden()
	cp 00dh		;147b
	jp nz,no_se_ha_podido_grabar_1478		;147d   ; if (r7 != 13) a 0x1478
	ret			;1480

; ----------------------------------------------------------------------
; DATOS txt_1481: "キャラクターの かきこみに しっぱいしました"
;   0x1481..0x149b  (26 bytes)
DATA_txt_1481:
	defb 040h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,040h,0c9h,020h,0b6h,0b7h,0bah,0d0h,0c6h,020h	; 1481  @......@. ..... 
	defb 0bch,0afh,0cah,0dfh,0b2h,0bch,0cfh,0bch,0c0h,000h	; 1491  ..........

; ----------------------------------------------------------------------
; DATOS txt_149B: "ドライブ1に キャラクターディスクを いれて"
;   0x149b..0x14b9  (30 bytes)
DATA_txt_149B:
	defb 040h,0c4h,0deh,0d7h,0b2h,0cch,0deh,040h,031h,0c6h,020h,040h,0b7h,0ach,0d7h,0b8h	; 149b  @......@1. @....
	defb 0c0h,0b0h,0c3h,0deh,0a8h,0bdh,0b8h,040h,0a6h,020h,0b2h,0dah,0c3h,000h	; 14ab  .......@. ....

; ----------------------------------------------------------------------
; DATOS txt_14B9: "リターンキーを おしてください"
;   0x14b9..0x14cc  (19 bytes)
DATA_txt_14B9:
	defb 040h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,040h,0a6h,020h,0b5h,0bch,0c3h,0b8h,0c0h,0deh	; 14b9  @......@. ......
	defb 0bbh,0b2h,000h	; 14c9

; ======================================================================
; CODIGO 0x14cc..0x175a  (654 bytes)
; ======================================================================


crea_personaje:		; 30 puntos que repartir; 400 de vida, de comida y de dinero, en la casilla (20, 20) del ano 1423 a. C.
	ld (00b4ah),hl		;14cc   ; pinta_atributo_v13 = HL
crea_personaje_14CF:
	call titulo_de_la_creacion		;14cf   ; titulo_de_la_creacion()
	call pantalla_atributos		;14d2   ; pantalla_atributos()
	ld bc,00000h		;14d5
	push bc			;14d8
	ld l,c			;14d9   ; Primer parametro de pon_flechas: 0
	ld h,b			;14da
	call pon_flechas		;14db   ; pon_flechas(0)
	ld hl,0001eh		;14de
	ld (00b30h),hl		;14e1   ; puntos_por_repartir = 30
	ld de,00000h		;14e4
	ld l,e			;14e7
	ld h,d			;14e8
	pop bc			;14e9   ; HL = 0; DE = 0; BC = 0
crea_personaje_14EA:
	push hl			;14ea
	push bc			;14eb
	push de			;14ec
	ld de,00004h		;14ed   ; Renglon: 4
	ld hl,00017h		;14f0   ; Columna: 23
	call situa		;14f3   ; situa(23, 4)
	ld hl,00007h		;14f6
	push hl			;14f9   ; Color: 7
	ld c,020h		;14fa   ; Relleno: 32
	ld de,00003h		;14fc   ; Cifras: 3
	ld hl,(00b30h)		;14ff   ; Numero: puntos_por_repartir
	call pon_numero		;1502   ; pon_numero(puntos_por_repartir, 3, 32, 7)
	pop bc			;1505   ; s0 = HL; s1 = BC; s2 = DE
crea_personaje_1506:
	ld hl,00000h		;1506   ; Color del cursor: 0
	call lee_tecla		;1509   ; r6 = lee_tecla(0)
	or a			;150c
	jp z,crea_personaje_1506		;150d   ; A = r6; if (!r6) a 0x1506
	pop de			;1510
	pop bc			;1511
	pop hl			;1512
	cp 002h		;1513
	jp z,crea_personaje_1534		;1515   ; HL = s0; DE = s2; BC = s1; if (A == 2) a 0x1534
	cp 001h		;1518
	jp z,crea_personaje_154E		;151a   ; if (A == 1) a 0x154E
	cp 003h		;151d
	jp z,crea_personaje_1568		;151f   ; if (A == 3) a 0x1568
	cp 004h		;1522
	jp z,crea_personaje_1576		;1524   ; if (A == 4) a 0x1576
	cp 01bh		;1527
	jp z,crea_personaje_1584		;1529   ; if (A == 27) a 0x1584
	cp 020h		;152c
	jp z,crea_personaje_158A		;152e   ; if (A == 32) a 0x158A
	jp crea_personaje_15A9		;1531   ; a 0x15A9
crea_personaje_1534:
	push hl			;1534
	push bc			;1535
	push de			;1536
	ld l,c			;1537   ; Primer parametro de sube_atributo: BC
	ld h,b			;1538
	call sube_atributo		;1539   ; r7 = sube_atributo(BC)
	ld a,l			;153c
	or h			;153d
	jp z,crea_personaje_1548		;153e   ; s0 = HL; s1 = BC; s2 = DE; if (r7 == 0) a 0x1548
	ld hl,(00b30h)		;1541   ; puntos_por_repartir
	dec hl			;1544
	ld (00b30h),hl		;1545   ; puntos_por_repartir--
crea_personaje_1548:
	pop de			;1548
	pop bc			;1549
	pop hl			;154a
	jp crea_personaje_15A9		;154b   ; HL = s0; DE = s2; BC = s1; a 0x15A9
crea_personaje_154E:
	push hl			;154e
	push bc			;154f
	push de			;1550
	ld l,c			;1551   ; Primer parametro de baja_atributo: BC
	ld h,b			;1552
	call baja_atributo		;1553   ; r8 = baja_atributo(BC)
	ld a,l			;1556
	or h			;1557
	jp z,crea_personaje_1562		;1558   ; s0 = HL; s1 = BC; s2 = DE; if (r8 == 0) a 0x1562
	ld hl,(00b30h)		;155b   ; puntos_por_repartir
	inc hl			;155e
	ld (00b30h),hl		;155f   ; puntos_por_repartir++
crea_personaje_1562:
	pop de			;1562
	pop bc			;1563
	pop hl			;1564
	jp crea_personaje_15A9		;1565   ; HL = s0; DE = s2; BC = s1; a 0x15A9
crea_personaje_1568:
	push hl			;1568
	push de			;1569
	ld l,c			;156a   ; Primer parametro de atributo_de_arriba: BC
	ld h,b			;156b
	call atributo_de_arriba		;156c   ; r9 = atributo_de_arriba(BC)
	ld c,l			;156f
	ld b,h			;1570
	pop de			;1571
	pop hl			;1572
	jp crea_personaje_15A9		;1573   ; BC = r9; a 0x15A9
crea_personaje_1576:
	push hl			;1576
	push de			;1577
	ld l,c			;1578   ; Primer parametro de atributo_de_abajo: BC
	ld h,b			;1579
	call atributo_de_abajo		;157a   ; r10 = atributo_de_abajo(BC)
	ld c,l			;157d
	ld b,h			;157e
	pop de			;157f
	pop hl			;1580
	jp crea_personaje_15A9		;1581   ; BC = r10; a 0x15A9
crea_personaje_1584:
	ld de,00001h		;1584
	jp crea_personaje_15A9		;1587   ; DE = 1; a 0x15A9
crea_personaje_158A:
	ld hl,(00b30h)		;158a   ; puntos_por_repartir
	ld a,l			;158d
	or h			;158e
	jp nz,crea_personaje_1598		;158f   ; if (puntos_por_repartir != 0) a 0x1598
	ld hl,00001h		;1592
	jp crea_personaje_159B		;1595   ; HL = 1; a 0x159B
crea_personaje_1598:
	ld hl,00000h		;1598   ; HL = 0
crea_personaje_159B:
	ld a,l			;159b
	or h			;159c
	jp nz,crea_personaje_15A9		;159d   ; if (HL != 0) a 0x15A9
	push hl			;15a0
	push bc			;15a1
	push de			;15a2
	call pitido		;15a3   ; pitido()
	pop de			;15a6
	pop bc			;15a7
	pop hl			;15a8
crea_personaje_15A9:
	ld a,l			;15a9
	or h			;15aa
	jp nz,crea_personaje_15B3		;15ab   ; if (HL != 0) a 0x15B3
	ld a,e			;15ae
	or d			;15af
	jp z,crea_personaje_14EA		;15b0   ; if (DE == 0) a 0x14EA
crea_personaje_15B3:
	ld a,e			;15b3
	or d			;15b4
	ret nz			;15b5   ; if (DE != 0) vuelve
	ld l,c			;15b6   ; Primer parametro de borra_flechas: BC
	ld h,b			;15b7
	call borra_flechas		;15b8   ; borra_flechas(BC)
	call elige_raza		;15bb   ; elige_raza()
	ld (0015eh),hl		;15be   ; raza = r13
	call elige_sexo		;15c1   ; elige_sexo()
	ld (0015ah),hl		;15c4   ; sexo = r14
	call elige_oficio		;15c7   ; elige_oficio()
	ld (0015ch),hl		;15ca   ; oficio = r15
	call pide_nombre		;15cd   ; pide_nombre()
	call pregunta_guardar		;15d0   ; r17 = pregunta_guardar()
	ld (00b48h),hl		;15d3   ; pinta_atributo_v12 = r17
	ld a,l			;15d6
	or h			;15d7
	jp z,crea_personaje_1751		;15d8   ; if (r17 == 0) a 0x1751
	call numero_del_reloj		;15db   ; numero_del_reloj()
	ex de,hl			;15de
	ld hl,(0016ah)		;15df   ; sabiduria
	add hl,de			;15e2
	ex de,hl			;15e3
	ld hl,(0015ch)		;15e4   ; oficio
	add hl,de			;15e7
	ld (001e5h),hl		;15e8   ; semilla_guardada = oficio+(sabiduria+r18)
	ld hl,00190h		;15eb
	ld (0016eh),hl		;15ee   ; vida = 400
	ld hl,00190h		;15f1
	ld (00174h),hl		;15f4   ; dinero = 400
	ld hl,00000h		;15f7
	ld (00172h),hl		;15fa   ; experiencia = 0
	ld hl,00190h		;15fd
	ld (00170h),hl		;1600   ; comida = 400
	ld a,014h		;1603
	ld (00176h),a		;1605   ; x_guardada = 20
	ld a,014h		;1608
	ld (00177h),a		;160a   ; y_guardada = 20
	ld a,003h		;160d
	ld (0017ah),a		;160f   ; terreno = 3
	ld hl,00000h		;1612
	ld (001e1h),hl		;1615   ; planeta = 0
	ld hl,00002h		;1618
	ld (00160h),hl		;161b   ; epoca = 2
	ld hl,00000h		;161e
	ld (0017fh),hl		;1621   ; arma = 0
	ld hl,00000h		;1624
	ld (00181h),hl		;1627   ; armadura = 0
	ld hl,00006h		;162a
	ld (00183h),hl		;162d   ; hechizo = 6
	ld hl,00000h		;1630
	ld (0017dh),hl		;1633   ; transporte = 0
	ld hl,00001h		;1636
	ld (0017bh),hl		;1639   ; con_ruido = 1
	ld bc,00000h		;163c   ; BC = 0
crea_personaje_163F:
	ld hl,00009h		;163f
	call compara_bc_con_signo		;1642
	jp c,crea_personaje_1659		;1645   ; if (9 < BC) a 0x1659
	ld l,c			;1648
	ld h,b			;1649
	add hl,hl			;164a
	ld de,00185h		;164b
	add hl,de			;164e
	ld de,00000h		;164f
	ld (hl),e			;1652
	inc hl			;1653
	ld (hl),d			;1654   ; armas[BC] = 0
	inc bc			;1655
	jp crea_personaje_163F		;1656   ; BC = BC+1; a 0x163F
crea_personaje_1659:
	ld bc,00000h		;1659   ; BC = 0
crea_personaje_165C:
	ld hl,00006h		;165c
	call compara_bc_con_signo		;165f
	jp c,crea_personaje_1676		;1662   ; if (6 < BC) a 0x1676
	ld l,c			;1665
	ld h,b			;1666
	add hl,hl			;1667
	ld de,00199h		;1668
	add hl,de			;166b
	ld de,00000h		;166c
	ld (hl),e			;166f
	inc hl			;1670
	ld (hl),d			;1671   ; armaduras[BC] = 0
	inc bc			;1672
	jp crea_personaje_165C		;1673   ; BC = BC+1; a 0x165C
crea_personaje_1676:
	ld bc,00001h		;1676   ; BC = 1
crea_personaje_1679:
	ld hl,00009h		;1679
	call compara_bc_con_signo		;167c
	jp c,crea_personaje_1693		;167f   ; if (9 < BC) a 0x1693
	ld l,c			;1682
	ld h,b			;1683
	add hl,hl			;1684
	ld de,001a7h		;1685
	add hl,de			;1688
	ld de,00000h		;1689
	ld (hl),e			;168c
	inc hl			;168d
	ld (hl),d			;168e   ; hechizos[BC] = 0
	inc bc			;168f
	jp crea_personaje_1679		;1690   ; BC = BC+1; a 0x1679
crea_personaje_1693:
	ld bc,00000h		;1693   ; BC = 0
crea_personaje_1696:
	ld hl,0000fh		;1696
	call compara_bc_con_signo		;1699
	jp c,crea_personaje_16B0		;169c   ; if (15 < BC) a 0x16B0
	ld l,c			;169f
	ld h,b			;16a0
	add hl,hl			;16a1
	ld de,001bbh		;16a2
	add hl,de			;16a5
	ld de,00000h		;16a6
	ld (hl),e			;16a9
	inc hl			;16aa
	ld (hl),d			;16ab   ; objetos[BC] = 0
	inc bc			;16ac
	jp crea_personaje_1696		;16ad   ; BC = BC+1; a 0x1696
crea_personaje_16B0:
	ld hl,00000h		;16b0
	ld (001dbh),hl		;16b3   ; antorchas = 0
	ld hl,00000h		;16b6
	ld (001ddh),hl		;16b9   ; llaves = 0
	ld hl,00000h		;16bc
	ld (001dfh),hl		;16bf   ; herramientas = 0
	ld hl,00000h		;16c2
	ld (001e3h),hl		;16c5   ; cuantos_han_nacido = 0
	ld hl,00000h		;16c8
	ld (001e7h),hl		;16cb   ; bendicion = 0
	ld hl,00001h		;16ce
	ld (001e9h),hl		;16d1   ; turnos = 1
	ld hl,00000h		;16d4
	ld (001ebh),hl		;16d7   ; turnos_por_10000 = 0
	call nada		;16da   ; nada()
	ld hl,(00b4ah)		;16dd   ; pinta_atributo_v13
	inc hl			;16e0   ; Primer parametro de vacia_partida: pinta_atributo_v13+1
	call vacia_partida		;16e1   ; r20 = vacia_partida(pinta_atributo_v13+1)
	ld a,l			;16e4
	or h			;16e5
	jp nz,crea_personaje_174E		;16e6   ; if (r20 != 0) a 0x174E
	ld hl,(00b4ah)		;16e9   ; pinta_atributo_v13
	add hl,hl			;16ec
	ld de,0027eh		;16ed
	add hl,de			;16f0
	ld e,(hl)			;16f1   ; Primer parametro de open: ficheros_de_fichas+2[pinta_atributo_v13]
	inc hl			;16f2
	ld d,(hl)			;16f3
	ex de,hl			;16f4
	ld de,00002h		;16f5   ; Segundo parametro de open: 2
	call open		;16f8   ; r21 = open(ficheros_de_fichas+2[pinta_atributo_v13], 2)
	ld a,l			;16fb
	and h			;16fc
	inc a			;16fd
	jp z,crea_personaje_1748		;16fe   ; HL = r21; if (HL == -1) a 0x1748
	push hl			;1701
	ld de,0014ah		;1702   ; Segundo parametro de write: 330
	ld bc,000a3h		;1705   ; Tercer parametro de write: 163
	call write		;1708   ; write(HL, 330, 163)
	pop hl			;170b   ; Primer parametro de close: HL
	call close		;170c   ; close(HL, DE?)
	ld hl,(00b4ah)		;170f   ; pinta_atributo_v13
	add hl,hl			;1712
	ld de,00231h		;1713
	add hl,de			;1716
	ld de,00001h		;1717
	ld (hl),e			;171a
	inc hl			;171b
	ld (hl),d			;171c   ; hay_personaje[pinta_atributo_v13] = 1
	ld hl,(001edh)		;171d   ; cuantos_personajes
	inc hl			;1720
	ld (001edh),hl		;1721   ; cuantos_personajes++
	ld bc,00000h		;1724   ; BC = 0
crea_personaje_1727:
	ld l,c			;1727
	ld h,b			;1728
	ld de,0000fh		;1729
	call compara_con_signo		;172c
	jp nc,crea_personaje_1751		;172f   ; if (BC >= 15) a 0x1751
	ld hl,0014ah		;1732
	add hl,bc			;1735
	ld a,(hl)			;1736
	ld hl,(00b4ah)		;1737   ; pinta_atributo_v13
	add hl,hl			;173a
	add hl,hl			;173b
	add hl,hl			;173c
	add hl,hl			;173d
	ld de,001efh		;173e
	add hl,de			;1741
	add hl,bc			;1742
	ld (hl),a			;1743   ; nombres_en_el_disco[pinta_atributo_v13*16+BC] = nombre[BC]
	inc bc			;1744
	jp crea_personaje_1727		;1745   ; BC = BC+1; a 0x1727
crea_personaje_1748:
	call no_se_ha_podido_grabar		;1748   ; r24 = no_se_ha_podido_grabar()
	jp crea_personaje_1751		;174b   ; a 0x1751
crea_personaje_174E:
	call no_se_ha_podido_grabar		;174e   ; no_se_ha_podido_grabar()
crea_personaje_1751:
	ld hl,(00b48h)		;1751   ; pinta_atributo_v12
	ld a,l			;1754
	or h			;1755
	jp z,crea_personaje_14CF		;1756   ; if (pinta_atributo_v12 == 0) a 0x14CF
	ret			;1759

; ----------------------------------------------------------------------
; DATOS fichero_a_vram_v1: Datos de fichero_a_vram
;   0x175a..0x1e00  (1702 bytes)
DATA_fichero_a_vram_v1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 175a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 176a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 177a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 178a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 179a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 17aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 17ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 17ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 17da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 17ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 17fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 180a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 181a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 182a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 183a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 184a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 185a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 186a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 187a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 188a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 189a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 18aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 18ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 18ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 18da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 18ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 18fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 190a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 191a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 192a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 193a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 194a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 195a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 196a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 197a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 198a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 199a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 19aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 19ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 19ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 19da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 19ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 19fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a7a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1aaa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1aba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1aca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ada  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1aea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1afa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b7a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1baa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1bba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1bca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1bda  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1bea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1bfa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c7a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1caa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1cba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1cca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1cda  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1cea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1cfa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d7a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1daa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1dba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1dca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1dda  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1dea  ................
	defb 000h,000h,000h,000h,000h,000h	; 1dfa

; ----------------------------------------------------------------------
; DATOS fichero_a_vram_v2: Datos de fichero_a_vram
;   0x1e00..0x355a  (5978 bytes)
DATA_fichero_a_vram_v2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e40  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e50  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e70  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e80  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ea0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1eb0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ec0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ed0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ee0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ef0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f40  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f50  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f70  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f80  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fa0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fb0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fc0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fd0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fe0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ff0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2000  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2010  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2020  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2030  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2040  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2050  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2060  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2070  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2080  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2090  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2100  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2110  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2120  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2130  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2140  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2150  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2160  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2170  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2180  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2190  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2200  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2210  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2220  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2230  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2240  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2250  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2260  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2270  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2280  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2290  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2300  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2310  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2320  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2330  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2340  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2350  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2360  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2370  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2380  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2390  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2400  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2410  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2420  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2430  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2440  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2450  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2460  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2470  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2480  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2490  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2500  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2510  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2520  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2530  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2540  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2550  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2560  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2570  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2580  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2590  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2600  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2610  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2620  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2630  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2640  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2650  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2660  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2670  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2680  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2690  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2700  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2710  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2720  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2730  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2740  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2750  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2760  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2770  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2780  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2790  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2800  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2810  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2820  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2830  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2840  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2850  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2860  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2870  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2880  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2890  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2900  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2910  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2920  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2930  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2940  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2950  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2960  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2970  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2980  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2990  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a40  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a50  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a70  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a80  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2aa0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ab0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ac0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ad0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ae0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2af0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b40  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b50  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b70  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b80  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ba0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2bb0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2bc0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2bd0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2be0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2bf0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c40  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c50  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c70  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c80  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ca0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2cb0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2cc0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2cd0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ce0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2cf0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d40  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d50  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d70  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d80  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2da0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2db0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2dc0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2dd0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2de0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2df0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e40  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e50  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e70  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e80  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ea0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2eb0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ec0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ed0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ee0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ef0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2f00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2f10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2f20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2f30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2f40  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2f50  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2f60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2f70  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2f80  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2f90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2fa0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2fb0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2fc0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2fd0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2fe0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ff0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3000  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3010  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3020  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3030  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3040  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3050  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3060  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3070  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3080  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3090  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 30a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 30b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 30c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 30d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 30e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 30f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3100  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3110  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3120  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3130  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3140  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3150  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3160  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3170  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3180  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3190  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 31a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 31b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 31c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 31d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 31e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 31f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3200  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3210  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3220  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3230  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3240  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3250  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3260  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3270  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3280  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3290  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 32a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 32b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 32c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 32d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 32e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 32f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3300  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3310  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3320  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3330  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3340  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3350  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3360  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3370  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3380  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3390  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 33a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 33b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 33c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 33d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 33e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 33f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3400  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3410  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3420  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3430  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3440  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3450  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3460  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3470  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3480  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3490  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 34a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 34b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 34c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 34d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 34e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 34f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3500  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3510  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3520  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3530  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3540  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3550  ..........

; ----------------------------------------------------------------------
; DATOS fichero_a_vram_v3: Variable de fichero_a_vram
;   0x355a..0x355c  (2 bytes)
DATA_fichero_a_vram_v3:
	defb 000h,000h	; 355a

; ----------------------------------------------------------------------
; DATOS fichero_a_vram_v4: Variable de fichero_a_vram
;   0x355c..0x355e  (2 bytes)
DATA_fichero_a_vram_v4:
	defb 000h,000h	; 355c

; ----------------------------------------------------------------------
; DATOS fichero_a_vram_v5: Variable de fichero_a_vram
;   0x355e..0x3560  (2 bytes)
DATA_fichero_a_vram_v5:
	defb 000h,000h	; 355e

; ----------------------------------------------------------------------
; DATOS fichero_a_vram_v6: Variable de fichero_a_vram
;   0x3560..0x3562  (2 bytes)
DATA_fichero_a_vram_v6:
	defb 000h,000h	; 3560

; ----------------------------------------------------------------------
; DATOS fichero_a_vram_v7: Variable de fichero_a_vram
;   0x3562..0x3564  (2 bytes)
DATA_fichero_a_vram_v7:
	defb 000h,000h	; 3562

; ----------------------------------------------------------------------
; DATOS arg_de_out: El numero de la ficha, en letra
;   0x3564..0x3566  (2 bytes)
DATA_arg_de_out:
	defb 066h,035h	; 3564

; ----------------------------------------------------------------------
; DATOS fichero_a_vram_v8: Variable de fichero_a_vram
;   0x3566..0x3568  (2 bytes)
DATA_fichero_a_vram_v8:
	defb 030h,000h	; 3566

; ======================================================================
; CODIGO 0x3568..0x35e3  (123 bytes)
; ======================================================================


fichero_a_vram:
	ld (03562h),hl		;3568   ; fichero_a_vram_v7 = HL
	ex de,hl			;356b
	ld (03560h),hl		;356c   ; fichero_a_vram_v6 = DE
	ld l,c			;356f
	ld h,b			;3570
	ld (0355eh),hl		;3571   ; fichero_a_vram_v5 = BC
	ld de,00002h		;3574
	call divide		;3577
	ld (0355eh),hl		;357a   ; fichero_a_vram_v5 = BC/2
fichero_a_vram_357D:
	ld de,035e3h		;357d   ; Modo: txt_35E3
	ld hl,(03562h)		;3580   ; Fichero: fichero_a_vram_v7
	call fopen		;3583   ; r1 = fopen(fichero_a_vram_v7, txt_35E3)
	ld (0355ah),hl		;3586   ; fichero_a_vram_v3 = r1
	ld a,l			;3589
	or h			;358a
	jp nz,fichero_a_vram_3594		;358b   ; if (r1 != 0) a 0x3594
	call pide_disco_del_juego		;358e   ; r2 = pide_disco_del_juego()
	jp fichero_a_vram_357D		;3591   ; a 0x357D
fichero_a_vram_3594:
	ld bc,00000h		;3594   ; BC = 0
fichero_a_vram_3597:
	call pila_4		;3597
	ex de,hl			;359a
	ld l,c			;359b
	ld h,b			;359c
	call compara_con_signo		;359d
	jp nc,fichero_a_vram_35DD		;35a0   ; DE = arg4; if (BC >= DE) a 0x35DD
	push bc			;35a3
	ld hl,(03560h)		;35a4   ; fichero_a_vram_v6
	ld (0355ch),hl		;35a7   ; fichero_a_vram_v4 = fichero_a_vram_v6
	ld hl,(03560h)		;35aa   ; fichero_a_vram_v6
	inc h			;35ad
	ld (03560h),hl		;35ae   ; fichero_a_vram_v6 = (hi(fichero_a_vram_v6)+1:fichero_a_vram_v6)
	ld bc,00000h		;35b1   ; s0 = BC; BC = 0
fichero_a_vram_35B4:
	ld hl,(0355eh)		;35b4   ; fichero_a_vram_v5
	ex de,hl			;35b7
	ld l,c			;35b8
	ld h,b			;35b9
	call compara_con_signo		;35ba
	jp nc,fichero_a_vram_35D8		;35bd   ; if (BC >= fichero_a_vram_v5) a 0x35D8
	push bc			;35c0   ; Tercer parametro de vram_pon_byte: BC
	ld hl,(0355ah)		;35c1   ; Primer parametro de fgetc: fichero_a_vram_v3
	call fgetc		;35c4   ; r3 = fgetc(fichero_a_vram_v3)
	ex de,hl			;35c7
	ld hl,(0355ch)		;35c8   ; fichero_a_vram_v4
	inc hl			;35cb
	ld (0355ch),hl		;35cc   ; fichero_a_vram_v4++
	dec hl			;35cf   ; Primer parametro de vram_pon_byte: fichero_a_vram_v4
	call vram_pon_byte		;35d0   ; r4 = vram_pon_byte(fichero_a_vram_v4, (char)r3, BC)
	pop bc			;35d3   ; Fuera de la pila: un parametro
	inc bc			;35d4
	jp fichero_a_vram_35B4		;35d5   ; BC = BC+1; a 0x35B4
fichero_a_vram_35D8:
	pop bc			;35d8
	inc bc			;35d9
	jp fichero_a_vram_3597		;35da   ; BC = s0+1; a 0x3597
fichero_a_vram_35DD:
	ld hl,(0355ah)		;35dd   ; fichero_a_vram_v3
	jp fclose		;35e0   ; vuelve con fclose(fichero_a_vram_v3)

; ----------------------------------------------------------------------
; DATOS txt_35E3: "rb"
;   0x35e3..0x35e6  (3 bytes)
DATA_txt_35E3:
	defb 072h,062h,000h	; 35e3

; ======================================================================
; CODIGO 0x35e6..0x361a  (52 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El 128 es la fila de los dibujos en la segunda pagina: ahi los encuentran OUT.COM y DNG.COM.
; ----------------------------------------------------------------------
carga_dibujos:		; MSXTILES, SKULL y DG, a la VRAM: los otros programas ya los encuentran ahi
	ld hl,00080h		;35e6
	push hl			;35e9   ; Cuarto parametro de fichero_a_vram: 128
	ld bc,00180h		;35ea   ; Tercer parametro de fichero_a_vram: 384
	ld de,00000h		;35ed   ; Segundo parametro de fichero_a_vram: 0
	ld hl,0361ah		;35f0   ; Primer parametro de fichero_a_vram: txt_361A
	call fichero_a_vram		;35f3   ; fichero_a_vram(txt_361A, 0, 384, 128)
	pop bc			;35f6   ; Fuera de la pila: un parametro
	ld hl,00067h		;35f7
	push hl			;35fa   ; Cuarto parametro de fichero_a_vram: 103
	ld bc,0007ah		;35fb   ; Tercer parametro de fichero_a_vram: 122
	ld de,000c0h		;35fe   ; Segundo parametro de fichero_a_vram: 192
	ld hl,03627h		;3601   ; Primer parametro de fichero_a_vram: txt_3627
	call fichero_a_vram		;3604   ; fichero_a_vram(txt_3627, 192, 122, 103)
	pop bc			;3607   ; Fuera de la pila: un parametro
	ld hl,00060h		;3608
	push hl			;360b   ; Cuarto parametro de fichero_a_vram: 96
	ld bc,00180h		;360c   ; Tercer parametro de fichero_a_vram: 384
	ld de,08000h		;360f   ; Segundo parametro de fichero_a_vram: 0x8000
	ld hl,03631h		;3612   ; Primer parametro de fichero_a_vram: txt_3631
	call fichero_a_vram		;3615   ; r3 = fichero_a_vram(txt_3631, 0x8000, 384, 96)
	pop bc			;3618   ; Fuera de la pila: un parametro
	ret			;3619

; ----------------------------------------------------------------------
; DATOS txt_361A: "msxtiles.bin"
;   0x361a..0x3627  (13 bytes)
DATA_txt_361A:
	defb 06dh,073h,078h,074h,069h,06ch,065h,073h,02eh,062h,069h,06eh,000h	; 361a  msxtiles.bin.

; ----------------------------------------------------------------------
; DATOS txt_3627: "skull.bin"
;   0x3627..0x3631  (10 bytes)
DATA_txt_3627:
	defb 073h,06bh,075h,06ch,06ch,02eh,062h,069h,06eh,000h	; 3627  skull.bin.

; ----------------------------------------------------------------------
; DATOS txt_3631: "dg.bin"
;   0x3631..0x3638  (7 bytes)
DATA_txt_3631:
	defb 064h,067h,02eh,062h,069h,06eh,000h	; 3631

; ======================================================================
; CODIGO 0x3638..0x36b9  (129 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La partida, 15 bloques de 512 bytes, pasa del fichero a la VRAM desde la 0x1C000. Los bloques: 0, la ficha; del 1 al 14, lo que anda por cada epoca y cada planeta.
; ----------------------------------------------------------------------
empieza_partida:		; Copia la partida elegida a la VRAM, desde la 0x1C000: asi la recibe OUT.COM
	push hl			;3638
	ld a,l			;3639
	ld hl,(03564h)		;363a   ; arg_de_out
	add a,(hl)			;363d
	ld (hl),a			;363e   ; *arg_de_out = (char)HL+*arg_de_out
	ld hl,00003h		;363f
	call borra_todo		;3642   ; borra_todo()
	call marco_del_juego		;3645   ; marco_del_juego()
	pop hl			;3648
empieza_partida_3649:
	push hl			;3649
	add hl,hl			;364a
	ld de,0027ch		;364b
	add hl,de			;364e
	ld e,(hl)			;364f   ; Fichero: ficheros_de_fichas[HL]
	inc hl			;3650
	ld d,(hl)			;3651
	ex de,hl			;3652
	ld de,036b9h		;3653   ; Modo: txt_36B9
	call fopen		;3656   ; r3 = fopen(ficheros_de_fichas[HL], txt_36B9)
	ld e,l			;3659
	ld d,h			;365a
	ld a,e			;365b
	or d			;365c
	jp z,empieza_partida_3685		;365d   ; s0 = HL; HL = r3; DE = r3; if (DE == 0) a 0x3685
	push hl			;3660
	push hl			;3661   ; Fichero abierto: HL
	ld bc,00001h		;3662   ; Cuantos: 1
	ld de,01e00h		;3665   ; De cuantos bytes: fichero_a_vram_v2
	ld hl,0175ah		;3668   ; A donde: fichero_a_vram_v1
	call fread		;366b   ; r4 = fread(fichero_a_vram_v1, fichero_a_vram_v2, 1, HL)
	pop bc			;366e   ; Fuera de la pila: Fichero abierto
	ex de,hl			;366f
	pop hl			;3670   ; Fichero abierto: HL
	push de			;3671
	call fclose		;3672   ; fclose(HL)
	ld bc,01e00h		;3675   ; Tercer parametro: fichero_a_vram_v2
	ld de,0175ah		;3678   ; Cuantos bytes: fichero_a_vram_v1
	ld hl,0e000h		;367b   ; De donde: 0xE000
	call copia_a_vram		;367e   ; r6 = copia_a_vram(0xE000, fichero_a_vram_v1, fichero_a_vram_v2)
	pop de			;3681
	jp empieza_partida_368A		;3682   ; DE = r4; a 0x368A
empieza_partida_3685:
	push de			;3685
	call pide_disco_de_personajes		;3686   ; pide_disco_de_personajes()
	pop de			;3689
empieza_partida_368A:
	pop hl			;368a
	ld a,e			;368b
	or d			;368c
	jp z,empieza_partida_3649		;368d   ; HL = s0; if (DE == 0) a 0x3649
empieza_partida_3690:
	call pide_disco_del_juego		;3690   ; pide_disco_del_juego()
	ld de,036c9h		;3693   ; Modo: txt_36C9
	ld hl,036bch		;3696   ; Fichero: txt_36BC
	call fopen		;3699   ; r9 = fopen(txt_36BC, txt_36C9)
	ld a,l			;369c
	or h			;369d
	jp z,empieza_partida_3690		;369e   ; if (r9 == 0) a 0x3690
	ld de,0000ah		;36a1   ; Renglon: 10
	ld hl,00009h		;36a4   ; Columna: 9
	call situa		;36a7   ; situa(9, 10)
	ld hl,036cch		;36aa   ; Primer parametro de escribe: txt_36CC
	call escribe		;36ad   ; escribe(txt_36CC)
	call carga_dibujos		;36b0   ; r12 = carga_dibujos()
	ld hl,(03564h)		;36b3   ; arg_de_out
	jp pasa_a_out		;36b6   ; vuelve con pasa_a_out(arg_de_out)

; ----------------------------------------------------------------------
; DATOS txt_36B9: "rb"
;   0x36b9..0x36bc  (3 bytes)
DATA_txt_36B9:
	defb 072h,062h,000h	; 36b9

; ----------------------------------------------------------------------
; DATOS txt_36BC: "msxtiles.bin"
;   0x36bc..0x36c9  (13 bytes)
DATA_txt_36BC:
	defb 06dh,073h,078h,074h,069h,06ch,065h,073h,02eh,062h,069h,06eh,000h	; 36bc  msxtiles.bin.

; ----------------------------------------------------------------------
; DATOS txt_36C9: "rb"
;   0x36c9..0x36cc  (3 bytes)
DATA_txt_36C9:
	defb 072h,062h,000h	; 36c9

; ----------------------------------------------------------------------
; DATOS txt_36CC: "しばらく おまちください"
;   0x36cc..0x36db  (15 bytes)
DATA_txt_36CC:
	defb 0bch,0cah,0deh,0d7h,0b8h,020h,0b5h,0cfh,0c1h,0b8h,0c0h,0deh,0bbh,0b2h,000h	; 36cc  ..... .........

; ======================================================================
; CODIGO 0x36db..0x37c6  (235 bytes)
; ======================================================================


elige_personaje:
	ld hl,00000h		;36db
	push hl			;36de   ; Color: 0
	ld hl,000bfh		;36df
	push hl			;36e2   ; A y: 191
	ld bc,001dfh		;36e3   ; A x: 479
	ld de,00008h		;36e6   ; De y: 8
	ld hl,00020h		;36e9   ; De x: 32
	call rellena		;36ec   ; rellena(32, 8, 479, 191, 0)
	pop bc			;36ef   ; Fuera de la pila: A y
	pop bc			;36f0   ; Fuera de la pila: Color
	ld de,00000h		;36f1   ; Renglon: 0
	ld hl,00009h		;36f4   ; Columna: 9
	call adorno_izquierdo		;36f7   ; adorno_izquierdo(9, 0)
	ld hl,037c6h		;36fa   ; Primer parametro de escribe: txt_37C6
	call escribe		;36fd   ; escribe(txt_37C6)
	ld de,00000h		;3700   ; Renglon: 0
	ld hl,00018h		;3703   ; Columna: 24
	call adorno_derecho		;3706   ; adorno_derecho(24, 0)
	ld hl,(001edh)		;3709   ; cuantos_personajes
	ld a,l			;370c
	or h			;370d
	jp nz,elige_personaje_3763		;370e   ; if (cuantos_personajes != 0) a 0x3763
	ld de,00008h		;3711   ; Renglon: 8
	ld hl,00003h		;3714   ; Columna: 3
	call situa		;3717   ; situa(3, 8)
	ld hl,037d7h		;371a   ; Primer parametro de escribe: txt_37D7
	call escribe		;371d   ; escribe(txt_37D7)
	ld de,0000ch		;3720   ; Renglon: 12
	ld hl,00003h		;3723   ; Columna: 3
	call situa		;3726   ; situa(3, 12)
	ld hl,037f2h		;3729   ; Primer parametro de escribe: txt_37F2
	call escribe		;372c   ; escribe(txt_37F2)
	ld de,0000eh		;372f   ; Renglon: 14
	ld hl,00003h		;3732   ; Columna: 3
	call situa		;3735   ; situa(3, 14)
	ld hl,0380bh		;3738   ; Primer parametro de escribe: txt_380B
	call escribe		;373b   ; escribe(txt_380B)
	ld de,00010h		;373e   ; Renglon: 16
	ld hl,00003h		;3741   ; Columna: 3
	call situa		;3744   ; situa(3, 16)
	ld hl,03828h		;3747   ; Primer parametro de escribe: txt_3828
	call escribe		;374a   ; escribe(txt_3828)
elige_personaje_374D:
	call espera_orden		;374d   ; r13 = espera_orden()
	cp 00dh		;3750
	jp z,elige_personaje_375A		;3752   ; A = r13; if (r13 == 13) a 0x375A
	cp 01bh		;3755
	jp nz,elige_personaje_374D		;3757   ; if (A != 27) a 0x374D
elige_personaje_375A:
	cp 00dh		;375a
	ret nz			;375c   ; if (A != 13) vuelve
	ld hl,00000h		;375d
	jp crea_personaje		;3760   ; vuelve con crea_personaje(0)
elige_personaje_3763:
	call lista_personajes		;3763   ; lista_personajes()
	ld de,0000eh		;3766   ; Renglon: 14
	ld hl,00006h		;3769   ; Columna: 6
	call situa		;376c   ; situa(6, 14)
	ld hl,03836h		;376f   ; Primer parametro de escribe: txt_3836
	call escribe		;3772   ; escribe(txt_3836)
	ld de,0000fh		;3775   ; Renglon: 15
	ld hl,00006h		;3778   ; Columna: 6
	call situa		;377b   ; situa(6, 15)
	ld hl,03848h		;377e   ; Primer parametro de escribe: txt_3848
	call escribe		;3781   ; escribe(txt_3848)
	ld de,00010h		;3784   ; Renglon: 16
	ld hl,00004h		;3787   ; Columna: 4
	call situa		;378a   ; situa(4, 16)
	ld hl,0385bh		;378d   ; Primer parametro de escribe: txt_385B
	call escribe		;3790   ; escribe(txt_385B)
elige_personaje_3793:
	call espera_orden		;3793   ; r21 = espera_orden()
	ld c,a			;3796
	push bc			;3797
	ld a,c			;3798
	cp 031h		;3799
	jp c,elige_personaje_37BE		;379b   ; s0 = (hi(BC?):r21); C = r21; if (r21 < 49'1') a 0x37BE
	ld a,c			;379e
	cp 035h		;379f
	jp nc,elige_personaje_37BE		;37a1   ; if ((char)BC >= 53'5') a 0x37BE
	ld a,c			;37a4
	add a,0cfh		;37a5
	ld l,a			;37a7
	ld h,000h		;37a8
	add hl,hl			;37aa
	ld de,00231h		;37ab
	add hl,de			;37ae
	ld a,(hl)			;37af
	inc hl			;37b0
	or (hl)			;37b1
	jp z,elige_personaje_37BE		;37b2   ; if (hay_personaje[(char)BC-49] == 0) a 0x37BE
	ld a,c			;37b5
	add a,0d0h		;37b6
	ld l,a			;37b8   ; Primer parametro de empieza_partida: (char)BC-48
	ld h,000h		;37b9
	call empieza_partida		;37bb   ; empieza_partida((char)BC-48, s0)
elige_personaje_37BE:
	pop bc			;37be   ; Fuera de la pila: un parametro
	ld a,c			;37bf
	cp 01bh		;37c0
	jp nz,elige_personaje_3793		;37c2   ; if ((char)s0 != 27) a 0x3793
	ret			;37c5

; ----------------------------------------------------------------------
; DATOS txt_37C6: " キャラクターの せんたく "
;   0x37c6..0x37d7  (17 bytes)
DATA_txt_37C6:
	defb 020h,040h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,040h,0c9h,020h,0beh,0ddh,0c0h,0b8h,020h	; 37c6   @......@. .... 
	defb 000h	; 37d6

; ----------------------------------------------------------------------
; DATOS txt_37D7: "まず、キャラクターを さくせい してください"
;   0x37d7..0x37f2  (27 bytes)
DATA_txt_37D7:
	defb 0cfh,0bdh,0deh,0a4h,040h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,040h,0a6h,020h,0bbh,0b8h	; 37d7  ....@......@. ..
	defb 0beh,0b2h,020h,0bch,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,000h	; 37e7  .. ........

; ----------------------------------------------------------------------
; DATOS txt_37F2: "リターンキーを おせば キャラクターを"
;   0x37f2..0x380b  (25 bytes)
DATA_txt_37F2:
	defb 040h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,040h,0a6h,020h,0b5h,0beh,0cah,0deh,020h,040h	; 37f2  @......@. .... @
	defb 0b7h,0ach,0d7h,0b8h,0c0h,0b0h,040h,0a6h,000h	; 3802  ......@..

; ----------------------------------------------------------------------
; DATOS txt_380B: "さくせい します メインメニューに もどるときには"
;   0x380b..0x3828  (29 bytes)
DATA_txt_380B:
	defb 0bbh,0b8h,0beh,0b2h,020h,0bch,0cfh,0bdh,020h,040h,0d2h,0b2h,0ddh,0d2h,0c6h,0adh	; 380b  .... ... @......
	defb 0b0h,040h,0c6h,020h,0d3h,0c4h,0deh,0d9h,0c4h,0b7h,0c6h,0cah,000h	; 381b  .@. .........

; ----------------------------------------------------------------------
; DATOS txt_3828: "ESCキーを おします"
;   0x3828..0x3836  (14 bytes)
DATA_txt_3828:
	defb 045h,053h,043h,040h,0b7h,0b0h,040h,0a6h,020h,0b5h,0bch,0cfh,0bdh,000h	; 3828  ESC@..@. .....

; ----------------------------------------------------------------------
; DATOS txt_3836: "きぼうする キャラクターを "
;   0x3836..0x3848  (18 bytes)
DATA_txt_3836:
	defb 0b7h,0ceh,0deh,0b3h,0bdh,0d9h,020h,040h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,040h,0a6h	; 3836  ...... @......@.
	defb 020h,000h	; 3846

; ----------------------------------------------------------------------
; DATOS txt_3848: "すうじで えらんで ください"
;   0x3848..0x385b  (19 bytes)
DATA_txt_3848:
	defb 0bdh,0b3h,0bch,0deh,0c3h,0deh,020h,0b4h,0d7h,0ddh,0c3h,0deh,020h,0b8h,0c0h,0deh	; 3848  ...... ..... ...
	defb 0bbh,0b2h,000h	; 3858

; ----------------------------------------------------------------------
; DATOS txt_385B: "ESCキーで メインメニューに もどります"
;   0x385b..0x3877  (28 bytes)
DATA_txt_385B:
	defb 045h,053h,043h,040h,0b7h,0b0h,040h,0c3h,0deh,020h,040h,0d2h,0b2h,0ddh,0d2h,0c6h	; 385b  ESC@..@.. @.....
	defb 0adh,0b0h,040h,0c6h,020h,0d3h,0c4h,0deh,0d8h,0cfh,0bdh,000h	; 386b  ..@. .......

; ----------------------------------------------------------------------
; DATOS marco_del_juego_v1: Variable de marco_del_juego
;   0x3877..0x3879  (2 bytes)
DATA_marco_del_juego_v1:
	defb 000h,000h	; 3877

; ======================================================================
; CODIGO 0x3879..0x3a62  (489 bytes)
; ======================================================================


marco_del_juego:
	ld hl,00001h		;3879
	push hl			;387c   ; Color: 1
	ld hl,00006h		;387d
	push hl			;3880   ; A y: 6
	ld bc,001e4h		;3881   ; A x: 484
	ld de,00000h		;3884   ; De y: 0
	ld hl,0001bh		;3887   ; De x: 27
	call rellena		;388a   ; rellena(27, 0, 484, 6, 1)
	pop bc			;388d   ; Fuera de la pila: A y
	pop bc			;388e   ; Fuera de la pila: Color
	ld hl,00001h		;388f
	push hl			;3892   ; Color: 1
	ld hl,00098h		;3893
	push hl			;3896   ; A y: 152
	ld bc,0001ah		;3897   ; A x: 26
	ld de,00000h		;389a   ; De y: 0
	ld hl,0000ch		;389d   ; De x: 12
	call rellena		;38a0   ; rellena(12, 0, 26, 152, 1)
	pop bc			;38a3   ; Fuera de la pila: A y
	pop bc			;38a4   ; Fuera de la pila: Color
	ld hl,00001h		;38a5
	push hl			;38a8   ; Color: 1
	ld hl,00098h		;38a9
	push hl			;38ac   ; A y: 152
	ld bc,001f3h		;38ad   ; A x: 499
	ld de,00000h		;38b0   ; De y: 0
	ld hl,001e5h		;38b3   ; De x: 485
	call rellena		;38b6   ; rellena(485, 0, 499, 152, 1)
	pop bc			;38b9   ; Fuera de la pila: A y
	pop bc			;38ba   ; Fuera de la pila: Color
	ld hl,00001h		;38bb
	push hl			;38be   ; Color: 1
	ld hl,0009eh		;38bf
	push hl			;38c2   ; A y: 158
	ld bc,001f3h		;38c3   ; A x: 499
	ld de,00099h		;38c6   ; De y: 153
	ld hl,0000ch		;38c9   ; De x: 12
	call rellena		;38cc   ; rellena(12, 153, 499, 158, 1)
	pop bc			;38cf   ; Fuera de la pila: A y
	pop bc			;38d0   ; Fuera de la pila: Color
	ld hl,00007h		;38d1
	push hl			;38d4   ; Color: 7
	ld hl,00007h		;38d5
	push hl			;38d8   ; A y: 7
	ld bc,001e3h		;38d9   ; A x: 483
	ld de,00007h		;38dc   ; De y: 7
	ld hl,0001ch		;38df   ; De x: 28
	call linea		;38e2   ; linea(28, 7, 483, 7, 7)
	pop bc			;38e5   ; Fuera de la pila: A y
	pop bc			;38e6   ; Fuera de la pila: Color
	ld hl,00007h		;38e7
	push hl			;38ea   ; Color: 7
	ld hl,00097h		;38eb
	push hl			;38ee   ; A y: 151
	ld bc,0001bh		;38ef   ; A x: 27
	ld de,00007h		;38f2   ; De y: 7
	ld hl,0001bh		;38f5   ; De x: 27
	call linea		;38f8   ; linea(27, 7, 27, 151, 7)
	pop bc			;38fb   ; Fuera de la pila: A y
	pop bc			;38fc   ; Fuera de la pila: Color
	ld hl,00007h		;38fd
	push hl			;3900   ; Color: 7
	ld hl,00097h		;3901
	push hl			;3904   ; A y: 151
	ld bc,001e4h		;3905   ; A x: 484
	ld de,00007h		;3908   ; De y: 7
	ld hl,001e4h		;390b   ; De x: 484
	call linea		;390e   ; linea(484, 7, 484, 151, 7)
	pop bc			;3911   ; Fuera de la pila: A y
	pop bc			;3912   ; Fuera de la pila: Color
	ld hl,00007h		;3913
	push hl			;3916   ; Color: 7
	ld hl,00098h		;3917
	push hl			;391a   ; A y: 152
	ld bc,001e4h		;391b   ; A x: 484
	ld de,00098h		;391e   ; De y: 152
	ld hl,0001bh		;3921   ; De x: 27
	call linea		;3924   ; linea(27, 152, 484, 152, 7)
	pop bc			;3927   ; Fuera de la pila: A y
	pop bc			;3928   ; Fuera de la pila: Color
	ld hl,00007h		;3929
	push hl			;392c   ; Color: 7
	ld hl,0009fh		;392d
	push hl			;3930   ; A y: 159
	ld bc,001f3h		;3931   ; A x: 499
	ld de,0009fh		;3934   ; De y: 159
	ld hl,0000ch		;3937   ; De x: 12
	call linea		;393a   ; linea(12, 159, 499, 159, 7)
	pop bc			;393d   ; Fuera de la pila: A y
	pop bc			;393e   ; Fuera de la pila: Color
	ld hl,00007h		;393f
	push hl			;3942   ; Color: 7
	ld hl,000c7h		;3943
	push hl			;3946   ; A y: 199
	ld bc,00151h		;3947   ; A x: 337
	ld de,0009fh		;394a   ; De y: 159
	ld hl,00151h		;394d   ; De x: 337
	call linea		;3950   ; linea(337, 159, 337, 199, 7)
	pop bc			;3953   ; Fuera de la pila: A y
	pop bc			;3954   ; Fuera de la pila: Color
	ld hl,00001h		;3955
	push hl			;3958   ; Color: 1
	ld hl,000c7h		;3959
	push hl			;395c   ; A y: 199
	ld bc,0015dh		;395d   ; A x: 349
	ld de,0009fh		;3960   ; De y: 159
	ld hl,00152h		;3963   ; De x: 338
	call rellena		;3966   ; rellena(338, 159, 349, 199, 1)
	pop bc			;3969   ; Fuera de la pila: A y
	pop bc			;396a   ; Fuera de la pila: Color
	ld hl,00007h		;396b
	push hl			;396e   ; Color: 7
	ld hl,000c7h		;396f
	push hl			;3972   ; A y: 199
	ld bc,0015eh		;3973   ; A x: 350
	ld de,0009fh		;3976   ; De y: 159
	ld hl,0015eh		;3979   ; De x: 350
	call linea		;397c   ; linea(350, 159, 350, 199, 7)
	pop bc			;397f   ; Fuera de la pila: A y
	pop bc			;3980   ; Fuera de la pila: Color
	ld hl,00000h		;3981
	ld (03877h),hl		;3984   ; marco_del_juego_v1 = 0
marco_del_juego_3987:
	ld hl,(03877h)		;3987   ; marco_del_juego_v1
	ld de,0000bh		;398a
	call compara_con_signo		;398d
	ret nc			;3990   ; if (marco_del_juego_v1 >= 11) vuelve
	ld hl,00000h		;3991
	push hl			;3994   ; Color: 0
	ld hl,00000h		;3995
	push hl			;3998   ; A y: 0
	ld hl,(03877h)		;3999   ; marco_del_juego_v1
	ld de,0000ch		;399c
	add hl,de			;399f
	push hl			;39a0
	ld de,0000bh		;39a1
	ld hl,(03877h)		;39a4   ; marco_del_juego_v1
	ld a,e			;39a7
	sub l			;39a8
	ld l,a			;39a9   ; De y: (11-marco_del_juego_v1)/2
	ld a,d			;39aa
	sbc a,h			;39ab
	ld h,a			;39ac
	ld de,00002h		;39ad
	call divide		;39b0
	ex de,hl			;39b3
	ld hl,0000ch		;39b4   ; De x: 12
	pop bc			;39b7   ; A x: marco_del_juego_v1+12
	call linea		;39b8   ; linea(12, (11-marco_del_juego_v1)/2, marco_del_juego_v1+12, 0, 0)
	pop bc			;39bb   ; Fuera de la pila: A y
	pop bc			;39bc   ; Fuera de la pila: Color
	ld hl,00000h		;39bd
	push hl			;39c0   ; Color: 0
	ld de,0000bh		;39c1
	ld hl,(03877h)		;39c4   ; marco_del_juego_v1
	ld a,e			;39c7
	sub l			;39c8
	ld l,a			;39c9
	ld a,d			;39ca
	sbc a,h			;39cb
	ld h,a			;39cc
	ld de,00002h		;39cd
	call divide		;39d0
	push hl			;39d3   ; A y: (11-marco_del_juego_v1)/2
	ld bc,001f3h		;39d4   ; A x: 499
	ld de,001f3h		;39d7
	ld hl,(03877h)		;39da   ; marco_del_juego_v1
	ld a,e			;39dd
	sub l			;39de
	ld l,a			;39df   ; De x: 499-marco_del_juego_v1
	ld a,d			;39e0
	sbc a,h			;39e1
	ld h,a			;39e2
	ld de,00000h		;39e3   ; De y: 0
	call linea		;39e6   ; r14 = linea(499-marco_del_juego_v1, 0, 499, (11-marco_del_juego_v1)/2, 0)
	pop bc			;39e9   ; Fuera de la pila: A y
	pop bc			;39ea   ; Fuera de la pila: Color
	ld hl,(03877h)		;39eb   ; marco_del_juego_v1
	inc hl			;39ee
	ld (03877h),hl		;39ef   ; marco_del_juego_v1++
	jp marco_del_juego_3987		;39f2   ; a 0x3987
espera_orden:
	ld hl,00007h		;39f5   ; Primer parametro de lee_tecla_bis: 7
	call lee_tecla_bis		;39f8   ; r1 = lee_tecla_bis(7)
	push af			;39fb
	or a			;39fc
	jp nz,espera_orden_3A09		;39fd   ; s0 = r1; if (r1) a 0x3A09
	ld hl,00003h		;3a00   ; Cuanto: 3
	call espera		;3a03   ; r2 = espera(3)
	jp espera_orden_3A0F		;3a06   ; a 0x3A0F
espera_orden_3A09:
	ld hl,00001h		;3a09   ; Cuanto: 1
	call espera		;3a0c   ; espera(1)
espera_orden_3A0F:
	pop af			;3a0f
	ret			;3a10   ; vuelve con hi(s0)
dice:		; Una linea de los mensajes, y pasa a la siguiente
	ld de,00007h		;3a11   ; Color: 7
	call pon_texto		;3a14   ; pon_texto(HL, 7)
	call sube_mensajes		;3a17   ; sube_mensajes()
	ld hl,00000h		;3a1a
	push hl			;3a1d   ; Color: 0
	ld hl,000c7h		;3a1e
	push hl			;3a21   ; A y: 199
	ld bc,00007h		;3a22   ; A x: 7
	ld de,000c0h		;3a25   ; De y: 192
	ld hl,00000h		;3a28   ; De x: 0
	call rellena		;3a2b   ; r3 = rellena(0, 192, 7, 199, 0)
	pop bc			;3a2e   ; Fuera de la pila: A y
	pop bc			;3a2f   ; Fuera de la pila: Color
	ld de,00018h		;3a30
	ld hl,00001h		;3a33
	jp situa		;3a36   ; vuelve con situa(1, 24)
escribe:
	ld de,00007h		;3a39
	jp pon_texto		;3a3c   ; vuelve con pon_texto(HL, 7)
otra_linea:
	call sube_mensajes		;3a3f   ; sube_mensajes()
	ld hl,00000h		;3a42
	push hl			;3a45   ; Color: 0
	ld hl,000c7h		;3a46
	push hl			;3a49   ; A y: 199
	ld bc,00007h		;3a4a   ; A x: 7
	ld de,000c0h		;3a4d   ; De y: 192
	ld hl,00000h		;3a50   ; De x: 0
	call rellena		;3a53   ; r2 = rellena(0, 192, 7, 199, 0)
	pop bc			;3a56   ; Fuera de la pila: A y
	pop bc			;3a57   ; Fuera de la pila: Color
	ld de,00018h		;3a58
	ld hl,00001h		;3a5b
	jp situa		;3a5e   ; vuelve con situa(1, 24)
nada:
	ret			;3a61

; ----------------------------------------------------------------------
; DATOS vacia_partida_v1: Datos de vacia_partida
;   0x3a62..0x3c62  (512 bytes)
DATA_vacia_partida_v1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a62  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a72  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a82  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3aa2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ab2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ac2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ad2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ae2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3af2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b32  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b42  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b52  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b62  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b72  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b82  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ba2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3bb2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3bc2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3bd2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3be2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3bf2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c32  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c42  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c52  ................

; ======================================================================
; CODIGO 0x3c62..0x3ca2  (64 bytes)
; ======================================================================


vacia_partida:		; El fichero PLAYERn.U2, con 7.680 ceros
	add hl,hl			;3c62
	ld de,0027ch		;3c63
	add hl,de			;3c66
	ld e,(hl)			;3c67   ; Primer parametro de creat: ficheros_de_fichas[HL]
	inc hl			;3c68
	ld d,(hl)			;3c69
	ex de,hl			;3c6a
	call creat		;3c6b   ; r1 = creat(ficheros_de_fichas[HL])
	ld c,l			;3c6e
	ld b,h			;3c6f
	ld a,c			;3c70
	and b			;3c71
	inc a			;3c72
	jp nz,vacia_partida_3C7A		;3c73   ; BC = r1; if (BC != -1) a 0x3C7A
	ld hl,00001h		;3c76
	ret			;3c79   ; vuelve con 1
vacia_partida_3C7A:
	ld hl,00000h		;3c7a   ; HL = 0
vacia_partida_3C7D:
	ld de,0000fh		;3c7d
	call compara_con_signo		;3c80
	jp nc,vacia_partida_3C99		;3c83   ; DE = 15; if (HL >= 15) a 0x3C99
	push bc			;3c86
	push hl			;3c87
	ld l,c			;3c88   ; Primer parametro de write: BC
	ld h,b			;3c89
	ld de,03a62h		;3c8a   ; Segundo parametro de write: vacia_partida_v1
	ld bc,00200h		;3c8d   ; Tercer parametro de write: 512
	call write		;3c90   ; r2 = write(BC, vacia_partida_v1, 512)
	pop hl			;3c93
	inc hl			;3c94
	pop bc			;3c95
	jp vacia_partida_3C7D		;3c96   ; HL = HL+1; a 0x3C7D
vacia_partida_3C99:
	ld l,c			;3c99   ; Primer parametro de close: BC
	ld h,b			;3c9a
	call close		;3c9b   ; r3 = close(BC, DE)
	ld hl,00000h		;3c9e
	ret			;3ca1   ; vuelve con 0

; ----------------------------------------------------------------------
; DATOS pasa_a_out_v1: Variable de pasa_a_out
;   0x3ca2..0x3ca4  (2 bytes)
DATA_pasa_a_out_v1:
	defb 000h,000h	; 3ca2

; ======================================================================
; CODIGO 0x3ca4..0x3cbf  (27 bytes)
; ======================================================================


pasa_a_out:
	ld (03ca2h),hl		;3ca4   ; pasa_a_out_v1 = HL
pasa_a_out_3CA7:
	ld hl,00000h		;3ca7
	push hl			;3caa   ; Tercer parametro de execl: 0
	ld hl,(03ca2h)		;3cab   ; pasa_a_out_v1
	push hl			;3cae   ; Segundo parametro de execl: pasa_a_out_v1
	ld hl,03cbfh		;3caf   ; "out.com"
	push hl			;3cb2   ; Primer parametro de execl: txt_3CBF
	call execl		;3cb3   ; execl(txt_3CBF, pasa_a_out_v1, 0)
	pop bc			;3cb6   ; Fuera de la pila: un parametro
	pop bc			;3cb7   ; Fuera de la pila: un parametro
	pop bc			;3cb8   ; Fuera de la pila: un parametro
	call pide_disco_del_juego		;3cb9   ; r2 = pide_disco_del_juego()
	jp pasa_a_out_3CA7		;3cbc   ; a 0x3CA7

; ----------------------------------------------------------------------
; DATOS txt_3CBF: "out.com"
;   0x3cbf..0x3cc7  (8 bytes)
DATA_txt_3CBF:
	defb 06fh,075h,074h,02eh,063h,06fh,06dh,000h	; 3cbf  out.com.

; ======================================================================
; CODIGO 0x3cc7..0x3f13  (588 bytes)
; ======================================================================


vacia_teclado:
	push hl			;3cc7
	ld iy,(0fcc0h)		;3cc8
	ld ix,00156h		;3ccc
	call 0001ch		;3cd0   ; BIOS CALSLT - Executes inter-slot call | r1 = f001C()
	pop hl			;3cd3
	ret			;3cd4
borra_todo:
	push af			;3cd5
	push bc			;3cd6
	push de			;3cd7
	push ix		;3cd8
	push iy		;3cda
	ld iy,(0faf7h)		;3cdc
	ld ix,00115h		;3ce0
	call 0001ch		;3ce4   ; BIOS CALSLT - Executes inter-slot call | f001C()
	ei			;3ce7   ; ei
	pop iy		;3ce8
	pop ix		;3cea
	pop de			;3cec
	pop bc			;3ced
	pop af			;3cee
	ret			;3cef
linea:		; De (HL, DE) a (BC, pila), del color de la pila
	ld (03f13h),hl		;3cf0   ; pon_numero_v1 = HL
	ld (03f15h),de		;3cf3   ; pon_numero_v2 = DE
	ld (03f17h),bc		;3cf7   ; pon_numero_v3 = BC
	ld (03f1bh),bc		;3cfb   ; pon_numero_v5 = BC
	ld hl,00002h		;3cff
	add hl,sp			;3d02
	ld e,(hl)			;3d03
	inc hl			;3d04
	ld d,(hl)			;3d05
	ld (03f19h),de		;3d06   ; pon_numero_v4 = s2
	ld (03f1dh),de		;3d0a   ; pon_numero_v6 = s2
	inc hl			;3d0e
	push af			;3d0f
	ld a,(hl)			;3d10
	ld (03f1fh),a		;3d11   ; pon_numero_v7 = s4
linea_3D14:
	xor a			;3d14
	ld hl,(03f13h)		;3d15   ; pon_numero_v1
	ex de,hl			;3d18
	ld hl,(03f17h)		;3d19   ; pon_numero_v3
	push hl			;3d1c
	or a			;3d1d
	sbc hl,de		;3d1e
	pop hl			;3d20
	ld b,000h		;3d21
	jr nc,linea_3D28		;3d23   ; s0 = A; HL = pon_numero_v3; DE = pon_numero_v1; BC = (char)BC; A = 0; if (HL >= DEu) a 0x3D28
	ld b,004h		;3d25
	ex de,hl			;3d27   ; HL = DE; DE = HL; BC = (4:(char)BC)
linea_3D28:
	or a			;3d28
	sbc hl,de		;3d29
	ex de,hl			;3d2b
	push de			;3d2c
	ld hl,(03f15h)		;3d2d   ; pon_numero_v2
	ex de,hl			;3d30
	ld hl,(03f19h)		;3d31   ; pon_numero_v4
	push hl			;3d34
	or a			;3d35
	sbc hl,de		;3d36
	pop hl			;3d38
	ld c,000h		;3d39
	jr nc,linea_3D40		;3d3b   ; s1 = HL-DE; HL = pon_numero_v4; DE = pon_numero_v2; BC = (hi(BC):0); if (HL >= DEu) a 0x3D40
	ld c,008h		;3d3d
	ex de,hl			;3d3f   ; HL = DE; DE = HL; BC = (hi(BC):8)
linea_3D40:
	or a			;3d40
	sbc hl,de		;3d41
	pop de			;3d43
	push hl			;3d44
	or a			;3d45
	sbc hl,de		;3d46
	pop hl			;3d48
	push af			;3d49
	jr nc,linea_3D4D		;3d4a   ; s1 = A; HL = HL-DE; DE = s1; if (HL >= DEu) a 0x3D4D
	ex de,hl			;3d4c   ; HL = DE; DE = HL
linea_3D4D:
	ld (03f24h),hl		;3d4d   ; pon_numero_v10 = HL
	ld (03f26h),de		;3d50   ; pon_numero_v11 = DE
	pop af			;3d54
	ccf			;3d55
	rla			;3d56
	or b			;3d57
	or c			;3d58
	push af			;3d59
	di			;3d5a   ; di
	call espera_vdp		;3d5b   ; espera_vdp()
	ld c,099h		;3d5e
	ld a,024h		;3d60
	out (c),a		;3d62   ; out(153, 36)
	ld a,091h		;3d64
	out (c),a		;3d66   ; out(153, 145)
	ld c,09bh		;3d68
	ld hl,(03f13h)		;3d6a   ; pon_numero_v1
	out (c),l		;3d6d   ; out(155, pon_numero_v1)
	out (c),h		;3d6f   ; out(155, hi(pon_numero_v1))
	ld hl,(03f15h)		;3d71   ; pon_numero_v2
	out (c),l		;3d74   ; out(155, pon_numero_v2)
	out (c),h		;3d76   ; out(155, hi(pon_numero_v2))
	ld hl,(03f26h)		;3d78   ; pon_numero_v11
	ex de,hl			;3d7b
	ld hl,(03f24h)		;3d7c   ; pon_numero_v10
	out (c),l		;3d7f   ; out(155, pon_numero_v10)
	out (c),h		;3d81   ; out(155, hi(pon_numero_v10))
	out (c),e		;3d83   ; out(155, pon_numero_v11)
	out (c),d		;3d85   ; out(155, hi(pon_numero_v11))
	ld a,(03f1fh)		;3d87   ; pon_numero_v7
	out (c),a		;3d8a   ; out(155, pon_numero_v7)
	pop af			;3d8c
	out (c),a		;3d8d   ; out(155, (rla(hi(s1))|hi(BC))|(char)BC)
	ld a,(043c5h)		;3d8f   ; orden_vdp_v3
	or 070h		;3d92
	out (c),a		;3d94   ; out(155, orden_vdp_v3|112)
	ld a,08fh		;3d96
	out (c),a		;3d98   ; out(155, 143)
	ei			;3d9a   ; ei
	pop af			;3d9b
	ret			;3d9c
linea_desde_la_ultima:
	push af			;3d9d
	ld a,c			;3d9e
	ld (03f1fh),a		;3d9f   ; pon_numero_v7 = C
	push hl			;3da2
	ld hl,(03f1bh)		;3da3   ; pon_numero_v5
	ld (03f13h),hl		;3da6   ; pon_numero_v1 = pon_numero_v5
	ld hl,(03f1dh)		;3da9   ; pon_numero_v6
	ld (03f15h),hl		;3dac   ; pon_numero_v2 = pon_numero_v6
	pop hl			;3daf
	ld (03f1bh),hl		;3db0   ; pon_numero_v5 = HL
	ld (03f17h),hl		;3db3   ; pon_numero_v3 = HL
	ld (03f1dh),de		;3db6   ; pon_numero_v6 = DE
	ld (03f19h),de		;3dba   ; pon_numero_v4 = DE
	jp linea_3D14		;3dbe   ; s0 = A; -> f3D14
rellena:		; El rectangulo de (HL, DE) a (BC, pila), del color de la pila
	ld (03f13h),hl		;3dc1   ; pon_numero_v1 = HL
	ld (03f15h),de		;3dc4   ; pon_numero_v2 = DE
	ld (03f17h),bc		;3dc8   ; pon_numero_v3 = BC
	ld hl,00002h		;3dcc
	add hl,sp			;3dcf
	ld e,(hl)			;3dd0
	inc hl			;3dd1
	ld d,(hl)			;3dd2
	ld (03f19h),de		;3dd3   ; pon_numero_v4 = s2
	inc hl			;3dd7
	push af			;3dd8
	ld a,(hl)			;3dd9
	ld (03f1fh),a		;3dda   ; pon_numero_v7 = s4
	ld hl,(03f13h)		;3ddd   ; pon_numero_v1
	ex de,hl			;3de0
	ld hl,(03f17h)		;3de1   ; pon_numero_v3
	push hl			;3de4
	or a			;3de5
	sbc hl,de		;3de6
	pop hl			;3de8
	jr nc,rellena_3DEC		;3de9   ; s0 = A; HL = pon_numero_v3; DE = pon_numero_v1; A = s4; if (HL >= DEu) a 0x3DEC
	ex de,hl			;3deb   ; HL = DE; DE = HL
rellena_3DEC:
	ld (03f13h),de		;3dec   ; pon_numero_v1 = DE
	ld (03f17h),hl		;3df0   ; pon_numero_v3 = HL
	or a			;3df3
	sbc hl,de		;3df4
	inc hl			;3df6
	ld (03f20h),hl		;3df7   ; pon_numero_v8 = HL-DE+1
	ex de,hl			;3dfa
	push de			;3dfb
	ld hl,(03f15h)		;3dfc   ; pon_numero_v2
	ex de,hl			;3dff
	ld hl,(03f19h)		;3e00   ; pon_numero_v4
	push hl			;3e03
	or a			;3e04
	sbc hl,de		;3e05
	pop hl			;3e07
	jr nc,rellena_3E0B		;3e08   ; s1 = HL-DE+1; HL = pon_numero_v4; DE = pon_numero_v2; if (HL >= DEu) a 0x3E0B
	ex de,hl			;3e0a   ; HL = DE; DE = HL
rellena_3E0B:
	ld (03f15h),de		;3e0b   ; pon_numero_v2 = DE
	ld (03f19h),hl		;3e0f   ; pon_numero_v4 = HL
	or a			;3e12
	sbc hl,de		;3e13
	inc hl			;3e15
	ld (03f22h),hl		;3e16   ; pon_numero_v9 = HL-DE+1
	pop de			;3e19
	di			;3e1a   ; di
	call espera_vdp		;3e1b   ; espera_vdp()
	ld c,099h		;3e1e
	ld a,024h		;3e20
	out (c),a		;3e22   ; out(153, 36)
	ld a,091h		;3e24
	out (c),a		;3e26   ; out(153, 145)
	ld c,09bh		;3e28
	ld hl,(03f13h)		;3e2a   ; pon_numero_v1
	out (c),l		;3e2d   ; out(155, pon_numero_v1)
	out (c),h		;3e2f   ; out(155, hi(pon_numero_v1))
	ld hl,(03f15h)		;3e31   ; pon_numero_v2
	out (c),l		;3e34   ; out(155, pon_numero_v2)
	out (c),h		;3e36   ; out(155, hi(pon_numero_v2))
	ld hl,(03f22h)		;3e38   ; pon_numero_v9
	ex de,hl			;3e3b
	ld hl,(03f20h)		;3e3c   ; pon_numero_v8
	out (c),l		;3e3f   ; out(155, pon_numero_v8)
	out (c),h		;3e41   ; out(155, hi(pon_numero_v8))
	out (c),e		;3e43   ; out(155, pon_numero_v9)
	out (c),d		;3e45   ; out(155, hi(pon_numero_v9))
	ld a,(03f1fh)		;3e47   ; pon_numero_v7
	out (c),a		;3e4a   ; out(155, pon_numero_v7)
	xor a			;3e4c
	out (c),a		;3e4d   ; out(155, 0)
	ld a,(043c5h)		;3e4f   ; orden_vdp_v3
	or 080h		;3e52
	out (c),a		;3e54   ; out(155, orden_vdp_v3|128)
	pop af			;3e56
	ei			;3e57   ; ei
	ret			;3e58
punto:
	push af			;3e59
	ld (03f1bh),hl		;3e5a   ; pon_numero_v5 = HL
	ld (03f1dh),de		;3e5d   ; pon_numero_v6 = DE
	ld a,c			;3e61
	ld (03f1fh),a		;3e62   ; pon_numero_v7 = C
	di			;3e65   ; di
	call espera_vdp		;3e66   ; espera_vdp()
	ld c,099h		;3e69
	ld a,024h		;3e6b
	out (c),a		;3e6d   ; out(153, 36)
	ld a,091h		;3e6f
	out (c),a		;3e71   ; out(153, 145)
	ld c,09bh		;3e73
	ld hl,(03f1bh)		;3e75   ; pon_numero_v5
	out (c),l		;3e78   ; out(155, pon_numero_v5)
	out (c),h		;3e7a   ; out(155, hi(pon_numero_v5))
	ld hl,(03f1dh)		;3e7c   ; pon_numero_v6
	out (c),l		;3e7f   ; out(155, pon_numero_v6)
	out (c),h		;3e81   ; out(155, hi(pon_numero_v6))
	ld c,099h		;3e83
	ld a,02ch		;3e85
	out (c),a		;3e87   ; out(153, 44)
	ld a,091h		;3e89
	out (c),a		;3e8b   ; out(153, 145)
	ld c,09bh		;3e8d
	ld a,(03f1fh)		;3e8f   ; pon_numero_v7
	out (c),a		;3e92   ; out(155, pon_numero_v7)
	xor a			;3e94
	out (c),a		;3e95   ; out(155, 0)
	ld a,(043c5h)		;3e97   ; orden_vdp_v3
	or 050h		;3e9a
	out (c),a		;3e9c   ; out(155, orden_vdp_v3|80)
	ei			;3e9e   ; ei
	pop af			;3e9f
	ret			;3ea0
punto_encima:
	push af			;3ea1
	ld a,(043c5h)		;3ea2   ; orden_vdp_v3
	push af			;3ea5
	ld a,003h		;3ea6
	ld (043c5h),a		;3ea8   ; orden_vdp_v3 = 3
	call punto		;3eab   ; punto(HL, DE, C)
	pop af			;3eae
	ld (043c5h),a		;3eaf   ; orden_vdp_v3 = orden_vdp_v3
	pop af			;3eb2
	ret			;3eb3
lee_punto:
	push af			;3eb4
	push bc			;3eb5
	di			;3eb6   ; di
	call espera_vdp		;3eb7   ; espera_vdp()
	ld c,099h		;3eba
	ld a,020h		;3ebc
	out (c),a		;3ebe   ; out(153, 32)
	ld a,091h		;3ec0
	out (c),a		;3ec2   ; out(153, 145)
	ld c,09bh		;3ec4
	out (c),l		;3ec6   ; out(155, (char)r1)
	out (c),h		;3ec8   ; out(155, hi(r1))
	out (c),e		;3eca   ; out(155, (char)DE?)
	out (c),d		;3ecc   ; out(155, hi(DE?))
	ld c,099h		;3ece
	xor a			;3ed0
	out (c),a		;3ed1   ; out(153, 0)
	ld a,0adh		;3ed3
	out (c),a		;3ed5   ; out(153, 173)
	ld a,040h		;3ed7
	out (c),a		;3ed9   ; out(153, 64)
	ld a,0aeh		;3edb
	out (c),a		;3edd   ; out(153, 174)
	call espera_vdp		;3edf   ; espera_vdp()
	ld a,007h		;3ee2   ; Primer parametro de vdp_estado_bis: 7
	call vdp_estado_bis		;3ee4   ; vdp_estado_bis(7)
	ld h,000h		;3ee7
	ld l,a			;3ee9
	xor a			;3eea   ; Primer parametro de vdp_estado_bis: 0
	call vdp_estado_bis		;3eeb   ; vdp_estado_bis(0)
	ei			;3eee   ; ei
	pop bc			;3eef
	pop af			;3ef0
	ret			;3ef1
espera_vdp:
	ld a,002h		;3ef2
	out (099h),a		;3ef4   ; out(099h, 2)
	ld a,08fh		;3ef6
	out (099h),a		;3ef8   ; out(099h, 143)
	in a,(099h)		;3efa
	and 001h		;3efc
	jr nz,espera_vdp		;3efe   ; if ((in(099h)&1)) a 0x3EF2
	xor a			;3f00
	out (099h),a		;3f01   ; out(099h, 0)
	ld a,08fh		;3f03
	out (099h),a		;3f05   ; out(099h, 143)
	in a,(099h)		;3f07
	ret			;3f09   ; vuelve con HL
vdp_estado_bis:
	out (099h),a		;3f0a   ; out(099h, A)
	ld a,08fh		;3f0c
	out (099h),a		;3f0e   ; out(099h, 143)
	in a,(099h)		;3f10
	ret			;3f12   ; vuelve con in(099h)

; ----------------------------------------------------------------------
; DATOS pon_numero_v1: Variable de pon_numero
;   0x3f13..0x3f15  (2 bytes)
DATA_pon_numero_v1:
	defb 000h,000h	; 3f13

; ----------------------------------------------------------------------
; DATOS pon_numero_v2: Variable de pon_numero
;   0x3f15..0x3f17  (2 bytes)
DATA_pon_numero_v2:
	defb 000h,000h	; 3f15

; ----------------------------------------------------------------------
; DATOS pon_numero_v3: Variable de pon_numero
;   0x3f17..0x3f19  (2 bytes)
DATA_pon_numero_v3:
	defb 000h,000h	; 3f17

; ----------------------------------------------------------------------
; DATOS pon_numero_v4: Variable de pon_numero
;   0x3f19..0x3f1b  (2 bytes)
DATA_pon_numero_v4:
	defb 000h,000h	; 3f19

; ----------------------------------------------------------------------
; DATOS pon_numero_v5: Variable de pon_numero
;   0x3f1b..0x3f1d  (2 bytes)
DATA_pon_numero_v5:
	defb 000h,000h	; 3f1b

; ----------------------------------------------------------------------
; DATOS pon_numero_v6: Variable de pon_numero
;   0x3f1d..0x3f1f  (2 bytes)
DATA_pon_numero_v6:
	defb 000h,000h	; 3f1d

; ----------------------------------------------------------------------
; DATOS pon_numero_v7: Variable de pon_numero
;   0x3f1f..0x3f20  (1 bytes)
DATA_pon_numero_v7:
	defb 000h	; 3f1f

; ----------------------------------------------------------------------
; DATOS pon_numero_v8: Variable de pon_numero
;   0x3f20..0x3f22  (2 bytes)
DATA_pon_numero_v8:
	defb 002h,000h	; 3f20

; ----------------------------------------------------------------------
; DATOS pon_numero_v9: Variable de pon_numero
;   0x3f22..0x3f24  (2 bytes)
DATA_pon_numero_v9:
	defb 002h,000h	; 3f22

; ----------------------------------------------------------------------
; DATOS pon_numero_v10: Variable de pon_numero
;   0x3f24..0x3f26  (2 bytes)
DATA_pon_numero_v10:
	defb 002h,000h	; 3f24

; ----------------------------------------------------------------------
; DATOS pon_numero_v11: Variable de pon_numero
;   0x3f26..0x3f28  (2 bytes)
DATA_pon_numero_v11:
	defb 002h,000h	; 3f26

; ======================================================================
; CODIGO 0x3f28..0x3f8a  (98 bytes)
; ======================================================================


pon_numero:		; HL con E cifras; C es lo que se pone en vez de los ceros de delante, y el color va en la pila
	ld ix,03f93h		;3f28   ; ""
	push hl			;3f2c
	ld hl,00004h		;3f2d
	add hl,sp			;3f30
	ld a,(hl)			;3f31
	ld (03f92h),a		;3f32   ; adorno_izquierdo_v2 = s2
	pop hl			;3f35
	push af			;3f36
	push ix		;3f37
	push iy		;3f39
	ld a,e			;3f3b
	dec a			;3f3c
	ld b,a			;3f3d
	jr z,pon_numero_3F6E		;3f3e   ; s0 = s2; s1 = ix; s2 = iy; BC = (E-1:C); A = E-1; if (E == 1) a 0x3F6E
	dec a			;3f40
	add a,a			;3f41
	ld iy,03f8ah		;3f42   ; adorno_izquierdo_v1
	ld e,a			;3f46
	ld d,000h		;3f47
	add iy,de		;3f49   ; add iy,de
pon_numero_3F4B:
	ld d,(iy+001h)		;3f4b
	ld e,(iy+000h)		;3f4e
	xor a			;3f51   ; DE = ((iy+001h):(iy+000h)); A = 0
pon_numero_3F52:
	sbc hl,de		;3f52
	jr c,pon_numero_3F59		;3f54   ; HL = HL-DE; if (HL < DEu) a 0x3F59
	inc a			;3f56
	jr pon_numero_3F52		;3f57   ; A = A+1; a 0x3F52
pon_numero_3F59:
	add hl,de			;3f59
	or a			;3f5a
	jr nz,pon_numero_3F60		;3f5b   ; HL = HL+DE; if (A) a 0x3F60
	ld a,c			;3f5d
	jr pon_numero_3F63		;3f5e   ; A = (char)BC; a 0x3F63
pon_numero_3F60:
	ld c,030h		;3f60
	add a,c			;3f62   ; BC = (hi(BC):48); A = A+48
pon_numero_3F63:
	ld (ix+000h),a		;3f63   ; (ix+000h) = A
	inc ix		;3f66
	dec iy		;3f68
	dec iy		;3f6a
	djnz pon_numero_3F4B		;3f6c   ; si --B, a a 0x3F4B
pon_numero_3F6E:
	ld a,l			;3f6e
	add a,030h		;3f6f
	ld (ix+000h),a		;3f71   ; (ix+000h) = (char)HL+48
	ld (ix+001h),000h		;3f74   ; (ix+001h) = 0
	inc ix		;3f78
	ld a,(03f92h)		;3f7a   ; adorno_izquierdo_v2
	ld e,a			;3f7d   ; Color: adorno_izquierdo_v2
	ld hl,03f93h		;3f7e   ; Texto: ""
	call pon_texto		;3f81   ; r1 = pon_texto("", adorno_izquierdo_v2)
	pop iy		;3f84
	pop ix		;3f86
	pop af			;3f88
	ret			;3f89

; ----------------------------------------------------------------------
; DATOS adorno_izquierdo_v1: Datos de adorno_izquierdo
;   0x3f8a..0x3f92  (8 bytes)
DATA_adorno_izquierdo_v1:
	defb 00ah,000h,064h,000h,0e8h,003h,010h,027h	; 3f8a  ..d....'

; ----------------------------------------------------------------------
; DATOS adorno_izquierdo_v2: Variable de adorno_izquierdo
;   0x3f92..0x3f93  (1 bytes)
DATA_adorno_izquierdo_v2:
	defb 000h	; 3f92

; ----------------------------------------------------------------------
; DATOS vacio_3F93: Un texto vacio: solo pasa de linea
;   0x3f93..0x3f94  (1 bytes)
DATA_vacio_3F93:
	defb 000h	; 3f93

; ----------------------------------------------------------------------
; DATOS adorno_izquierdo_v3: Datos de adorno_izquierdo
;   0x3f94..0x3f99  (5 bytes)
DATA_adorno_izquierdo_v3:
	defb 000h,000h,000h,000h,000h	; 3f94

; ======================================================================
; CODIGO 0x3f99..0x3fcd  (52 bytes)
; ======================================================================


adorno_izquierdo:
	push af			;3f99
	push bc			;3f9a
	push hl			;3f9b
	ld a,00eh		;3f9c
	jr adorno_derecho_3FA5		;3f9e   ; s0 = A; s1 = BC; s2 = (hi(HL):L); -> f3FA5
adorno_derecho:
	push af			;3fa0
	push bc			;3fa1
	push hl			;3fa2
	ld a,010h		;3fa3
adorno_derecho_3FA5:
	call situa		;3fa5   ; situa(L, E)
	ld hl,03fcdh		;3fa8   ; Texto: azar_v1
	ld (hl),a			;3fab   ; azar_v1 = r1
	ld b,h			;3fac
	ld c,l			;3fad
	ld e,007h		;3fae   ; Color: 7
	call pon_texto		;3fb0   ; pon_texto(azar_v1, 7)
	ld hl,043c3h		;3fb3   ; orden_vdp_v1
	dec (hl)			;3fb6   ; orden_vdp_v1 = orden_vdp_v1-1
	ld hl,043c5h		;3fb7   ; orden_vdp_v3
	ld (hl),002h		;3fba   ; orden_vdp_v3 = 2
	ld h,b			;3fbc
	ld l,c			;3fbd
	inc (hl)			;3fbe   ; *BC? = *BC?+1
	ld e,001h		;3fbf   ; Color: 1
	call pon_texto		;3fc1   ; pon_texto(BC?, 1)
	ld hl,043c5h		;3fc4   ; orden_vdp_v3
	ld (hl),000h		;3fc7   ; orden_vdp_v3 = 0
	pop hl			;3fc9
	pop bc			;3fca
	pop af			;3fcb
	ret			;3fcc

; ----------------------------------------------------------------------
; DATOS azar_v1: Variable de azar
;   0x3fcd..0x3fcf  (2 bytes)
DATA_azar_v1:
	defb 000h,000h	; 3fcd

; ======================================================================
; CODIGO 0x3fcf..0x402b  (92 bytes)
; ======================================================================


azar:		; Un numero de HL a DE, los dos incluidos; DE no pasa de 255
	push af			;3fcf
	push bc			;3fd0
	push de			;3fd1
	push hl			;3fd2
	ld hl,(0402bh)		;3fd3   ; lee_tecla_v1
	ld bc,09248h		;3fd6
	add hl,bc			;3fd9
	ld b,003h		;3fda   ; s0 = A; s1 = BC; s2 = DE; s3 = HL; HL = 0x9248+lee_tecla_v1; BC = 840
azar_3FDC:
	ld a,l			;3fdc
	rrca			;3fdd
	rr h		;3fde
	rr l		;3fe0
	djnz azar_3FDC		;3fe2   ; HL = (rr(hi(HL)):rr((char)HL)); si --B, a a 0x3FDC
	ld (0402bh),hl		;3fe4   ; lee_tecla_v1 = HL
	ld a,h			;3fe7
	and 003h		;3fe8
	ld h,a			;3fea
	ld a,d			;3feb
	and a			;3fec
	jr z,azar_3FF2		;3fed   ; HL = (hi(HL)&3:(char)HL); A = hi(DE); if (!hi(DE)) a 0x3FF2
	ld de,000ffh		;3fef   ; DE = 255
azar_3FF2:
	ex de,hl			;3ff2
	pop bc			;3ff3
	and a			;3ff4
	sbc hl,bc		;3ff5   ; sbc hl,bc
	ex de,hl			;3ff7
	inc de			;3ff8
	or a			;3ff9   ; DE = HL+1; BC = s3
azar_3FFA:
	sbc hl,de		;3ffa
	jr nc,azar_3FFA		;3ffc   ; HL = HL-DE; if (HL >= DEu) a 0x3FFA
	add hl,de			;3ffe
	add hl,bc			;3fff
	pop de			;4000
	pop bc			;4001
	pop af			;4002
	ret			;4003
numero_del_reloj:
	push af			;4004
	push bc			;4005
	push de			;4006
	ld c,02ch		;4007
	call 00005h		;4009   ; r1 = f0005()
	sla h		;400c
	sla l		;400e
	sla l		;4010
	sla d		;4012
	sla d		;4014
	sla d		;4016
	add hl,de			;4018
	ld a,h			;4019
	xor 091h		;401a
	and 00fh		;401c
	ld h,a			;401e
	ld a,l			;401f
	xor 0ebh		;4020
	ld l,a			;4022
	pop de			;4023
	pop bc			;4024
	pop af			;4025
	ret			;4026   ; vuelve con ((hi((sla(hi(r1)):sla(sla((char)r1)))+(sla(sla(sla(hi(DE?)))):(char)DE?))^145)&15:(char)((sla(hi(r1)):sla(sla((char)r1)))+(sla(sla(sla(hi(DE?)))):(char)DE?))^235)
siembra:
	ld (0402bh),hl		;4027   ; lee_tecla_v1 = HL
	ret			;402a

; ----------------------------------------------------------------------
; DATOS lee_tecla_v1: Variable de lee_tecla
;   0x402b..0x402f  (4 bytes)
DATA_lee_tecla_v1:
	defb 000h,000h,000h,000h	; 402b

; ======================================================================
; CODIGO 0x402f..0x40bd  (142 bytes)
; ======================================================================


lee_tecla:		; Una tecla, o 0: 1 derecha, 2 izquierda, 3 arriba, 4 abajo. Pinta el cursor
	push bc			;402f
	push de			;4030
	push ix		;4031
	push iy		;4033
	ld a,l			;4035
	ld (040bdh),a		;4036   ; lee_tecla_bis_v1 = L
	ld e,0ffh		;4039
	ld c,006h		;403b
	call 00005h		;403d   ; r1 = f0005()
	or a			;4040
	jp z,lee_tecla_408C		;4041   ; s0 = BC; s1 = DE; s2 = ix; s3 = iy; HL = r1; A = (char)r1; if (!(char)HL) a 0x408C
	cp 01ch		;4044
	jr z,lee_tecla_405A		;4046   ; if (A == 28) a 0x405A
	cp 01dh		;4048
	jr z,lee_tecla_4056		;404a   ; if (A == 29) a 0x4056
	cp 01eh		;404c
	jr z,lee_tecla_405E		;404e   ; if (A == 30) a 0x405E
	cp 01fh		;4050
	jr z,lee_tecla_4062		;4052   ; if (A == 31) a 0x4062
	jr lee_tecla_4064		;4054   ; a 0x4064
lee_tecla_4056:
	ld a,001h		;4056
	jr lee_tecla_4064		;4058   ; a 0x4064
lee_tecla_405A:
	ld a,002h		;405a
	jr lee_tecla_4064		;405c   ; a 0x4064
lee_tecla_405E:
	ld a,003h		;405e
	jr lee_tecla_4064		;4060   ; a 0x4064
lee_tecla_4062:
	ld a,004h		;4062
lee_tecla_4064:
	push af			;4064
	ld a,020h		;4065
	ld e,000h		;4067   ; Segundo parametro de pon_letra_quieta: 0
	call pon_letra_quieta		;4069   ; pon_letra_quieta(HL, 0)
	pop af			;406c
lee_tecla_406D:
	pop iy		;406d
	pop ix		;406f
	pop de			;4071
	pop bc			;4072
	ei			;4073   ; ei
	ret			;4074   ; vuelve con A
lee_tecla_4075:
	ld a,(040bdh)		;4075   ; lee_tecla_bis_v1
	ld e,a			;4078   ; Segundo parametro de pon_letra_quieta: lee_tecla_bis_v1
	ld a,(040beh)		;4079   ; lee_tecla_bis_v2
	call pon_letra_quieta		;407c   ; pon_letra_quieta(HL, lee_tecla_bis_v1)
	ld a,(040beh)		;407f   ; lee_tecla_bis_v2
	inc a			;4082
	and 003h		;4083
	ld (040beh),a		;4085   ; lee_tecla_bis_v2 = (lee_tecla_bis_v2+1)&3
	ld a,000h		;4088
	jr lee_tecla_406D		;408a   ; A = 0; a 0x406D
lee_tecla_408C:
	ld a,006h		;408c
	call letra_a_control		;408e   ; r4 = letra_a_control()
	ld e,a			;4091
	and 020h		;4092
	jr z,lee_tecla_409D		;4094   ; HL = r4; E = (char)r4; if (!((char)HL&32)) a 0x409D
	ld a,e			;4096
	and 040h		;4097
	jr z,lee_tecla_40A1		;4099   ; if (!((char)DE&64)) a 0x40A1
	jr lee_tecla_4075		;409b   ; a 0x4075
lee_tecla_409D:
	ld a,010h		;409d
	jr lee_tecla_4064		;409f   ; a 0x4064
lee_tecla_40A1:
	ld a,011h		;40a1
	jr lee_tecla_4064		;40a3   ; a 0x4064
letra_a_control:
	push ix		;40a5
	ld ix,00141h		;40a7
	call llama_bios_teclado		;40ab   ; r1 = llama_bios_teclado()
	pop ix		;40ae
	ret			;40b0   ; vuelve con r1
llama_bios_teclado:
	push iy		;40b1
	ld iy,(0fcc0h)		;40b3
	call 0001ch		;40b7   ; BIOS CALSLT - Executes inter-slot call | r1 = f001C()
	pop iy		;40ba
	ret			;40bc   ; vuelve con r1

; ----------------------------------------------------------------------
; DATOS lee_tecla_bis_v1: Variable de lee_tecla_bis
;   0x40bd..0x40be  (1 bytes)
DATA_lee_tecla_bis_v1:
	defb 000h	; 40bd

; ----------------------------------------------------------------------
; DATOS lee_tecla_bis_v2: Variable de lee_tecla_bis
;   0x40be..0x40bf  (1 bytes)
DATA_lee_tecla_bis_v2:
	defb 000h	; 40be

; ======================================================================
; CODIGO 0x40bf..0x414b  (140 bytes)
; ======================================================================


lee_tecla_bis:		; Una tecla, o 0: 1 derecha, 2 izquierda, 3 arriba, 4 abajo. Pinta el cursor
	push bc			;40bf
	push de			;40c0
	push ix		;40c1
	push iy		;40c3
	ld a,l			;40c5
	ld (0414bh),a		;40c6   ; sube_mensajes_v1 = L
	ld e,0ffh		;40c9
	ld c,006h		;40cb
	call 00005h		;40cd   ; r1 = f0005()
	or a			;40d0
	jp z,lee_tecla_bis_4109		;40d1   ; s0 = BC; s1 = DE; s2 = ix; s3 = iy; HL = r1; A = (char)r1; if (!(char)HL) a 0x4109
	cp 0feh		;40d4
	jp z,lee_tecla_bis_4120		;40d6   ; if (A == 254) a 0x4120
	cp 01ch		;40d9
	jr z,lee_tecla_bis_40EF		;40db   ; if (A == 28) a 0x40EF
	cp 01dh		;40dd
	jr z,lee_tecla_bis_40EB		;40df   ; if (A == 29) a 0x40EB
	cp 01eh		;40e1
	jr z,lee_tecla_bis_40F3		;40e3   ; if (A == 30) a 0x40F3
	cp 01fh		;40e5
	jr z,lee_tecla_bis_40F7		;40e7   ; if (A == 31) a 0x40F7
	jr lee_tecla_bis_40F9		;40e9   ; a 0x40F9
lee_tecla_bis_40EB:
	ld a,001h		;40eb
	jr lee_tecla_bis_40F9		;40ed   ; a 0x40F9
lee_tecla_bis_40EF:
	ld a,002h		;40ef
	jr lee_tecla_bis_40F9		;40f1   ; a 0x40F9
lee_tecla_bis_40F3:
	ld a,003h		;40f3
	jr lee_tecla_bis_40F9		;40f5   ; a 0x40F9
lee_tecla_bis_40F7:
	ld a,004h		;40f7
lee_tecla_bis_40F9:
	push af			;40f9
	ld a,020h		;40fa
	ld e,000h		;40fc   ; Segundo parametro de pon_letra_quieta: 0
	call pon_letra_quieta		;40fe   ; pon_letra_quieta(HL, 0)
	pop af			;4101
lee_tecla_bis_4102:
	pop iy		;4102
	pop ix		;4104
	pop de			;4106
	pop bc			;4107
	ret			;4108   ; vuelve con A
lee_tecla_bis_4109:
	ld a,(0414bh)		;4109   ; sube_mensajes_v1
	ld e,a			;410c   ; Segundo parametro de pon_letra_quieta: sube_mensajes_v1
	ld a,(0414ch)		;410d   ; sube_mensajes_v2
	call pon_letra_quieta		;4110   ; pon_letra_quieta(HL, sube_mensajes_v1)
	ld a,(0414ch)		;4113   ; sube_mensajes_v2
	inc a			;4116
	and 003h		;4117
	ld (0414ch),a		;4119   ; sube_mensajes_v2 = (sube_mensajes_v2+1)&3
	ld a,000h		;411c
	jr lee_tecla_bis_4102		;411e   ; A = 0; a 0x4102
lee_tecla_bis_4120:
	ld a,(0fcach)		;4120
	and a			;4123
	jr z,lee_tecla_bis_4134		;4124   ; if (![FCAC]) a 0x4134
	xor a			;4126
	ld (0fcach),a		;4127   ; [FCAC] = 0
	ld a,(0fafch)		;412a
	or 001h		;412d
	ld (0fafch),a		;412f   ; [FAFC] = [FAFC]|1
	jr lee_tecla_bis_4148		;4132   ; a 0x4148
lee_tecla_bis_4134:
	ld a,(0fafch)		;4134
	bit 0,a		;4137   ; bit 0,a
	jr z,lee_tecla_bis_4148		;4139   ; if (z?) a 0x4148
	ld a,001h		;413b
	ld (0fcach),a		;413d   ; [FCAC] = 1
	ld a,(0fafch)		;4140
	and 0feh		;4143
	ld (0fafch),a		;4145   ; [FAFC] = [FAFC]&254
lee_tecla_bis_4148:
	xor a			;4148
	jr lee_tecla_bis_4102		;4149   ; A = 0; a 0x4102

; ----------------------------------------------------------------------
; DATOS sube_mensajes_v1: Variable de sube_mensajes
;   0x414b..0x414c  (1 bytes)
DATA_sube_mensajes_v1:
	defb 000h	; 414b

; ----------------------------------------------------------------------
; DATOS sube_mensajes_v2: Variable de sube_mensajes
;   0x414c..0x414d  (1 bytes)
DATA_sube_mensajes_v2:
	defb 000h	; 414c

; ======================================================================
; CODIGO 0x414d..0x4172  (37 bytes)
; ======================================================================


sube_mensajes:
	push af			;414d
	push hl			;414e
	push de			;414f
	push bc			;4150
	ld hl,04172h		;4151   ; Primer parametro de orden_vdp: quita_teclas_de_funcion_v1
	call orden_vdp		;4154   ; orden_vdp(quita_teclas_de_funcion_v1)
	ld hl,00000h		;4157
	push hl			;415a
	ld hl,000c7h		;415b
	push hl			;415e
	ld bc,0014fh		;415f   ; A x: 335
	ld de,000c0h		;4162   ; De y: 192
	ld hl,00000h		;4165   ; De x: 0
	call rellena		;4168   ; rellena(0, 192, 335)
	pop hl			;416b
	pop hl			;416c
	pop bc			;416d
	pop de			;416e
	pop hl			;416f
	pop af			;4170
	ret			;4171

; ----------------------------------------------------------------------
; DATOS quita_teclas_de_funcion_v1: Datos de quita_teclas_de_funcion
;   0x4172..0x4180  (14 bytes)
DATA_quita_teclas_de_funcion_v1:
	defb 000h,000h,0a8h,000h,000h,000h,0a0h,000h,050h,001h,020h,000h,000h,0d0h	; 4172  ........P. ...

; ======================================================================
; CODIGO 0x4180..0x41bc  (60 bytes)
; ======================================================================


quita_teclas_de_funcion:		; Las deja vacias, menos F10, que da 0xFE y cambia de letras
	push af			;4180
	push bc			;4181
	push de			;4182
	push hl			;4183
	xor a			;4184
	ld (0f3dbh),a		;4185   ; [F3DB] = 0
	ld hl,0f87fh		;4188
	ld de,00010h		;418b
	ld b,009h		;418e
	xor a			;4190   ; s0 = A; s1 = BC; s2 = DE; s3 = HL; HL = 0xF87F; DE = 16; BC = (9:(char)BC); A = 0
quita_teclas_de_funcion_4191:
	ld (hl),a			;4191   ; *HL = A
	add hl,de			;4192
	djnz quita_teclas_de_funcion_4191		;4193   ; HL = HL+DE; si --B, a a 0x4191
	ld (hl),0feh		;4195
	inc hl			;4197
	ld (hl),000h		;4198   ; *(int*)HL = 254
	pop hl			;419a
	pop de			;419b
	pop bc			;419c
	pop af			;419d
	ret			;419e
ruido:		; El numero HL de los diez que salen por el altavoz de las teclas
	push af			;419f
	push bc			;41a0
	push de			;41a1
	push ix		;41a2
	push iy		;41a4
	ld a,l			;41a6
	add a,a			;41a7
	ld l,a			;41a8
	ld h,000h		;41a9
	ld de,041bch		;41ab   ; ruidos
	add hl,de			;41ae
	ld e,(hl)			;41af
	inc hl			;41b0
	ld d,(hl)			;41b1
	ex de,hl			;41b2
	jp (hl)			;41b3   ; jp (hl)
quita_teclas_de_funcion_41B4:
	pop iy		;41b4
	pop ix		;41b6
	pop de			;41b8
	pop bc			;41b9
	pop af			;41ba
	ret			;41bb

; ----------------------------------------------------------------------
; DATOS ruidos: Las diez rutinas de ruido
;   0x41bc..0x41d0  (20 bytes)
DATA_ruidos:
	defw 04280h,041d0h,0422eh,041d5h,0424ch	; 41bc
	defw 04296h,04211h,0429dh,04262h,041f9h	; 41c6

; ======================================================================
; CODIGO 0x41d0..0x43c3  (499 bytes)
; ======================================================================


ruido_1:		; Cuando: orden que no vale
	ld h,01eh		;41d0
	jp ruido_1_4213		;41d2   ; a 0x4213
ruido_1_41D5:
	ld b,064h		;41d5
	ld c,0c8h		;41d7
	jp ruido_1_4284		;41d9   ; a 0x4284
ruido_1_41DC:
	ld c,e			;41dc
ruido_1_41DD:
	ld b,d			;41dd
	ld a,080h		;41de   ; Primer parametro de altavoz: 128
	call altavoz		;41e0   ; altavoz(128)
ruido_1_41E3:
	djnz ruido_1_41E3		;41e3   ; si --B, a a 0x41E3
	ld a,000h		;41e5   ; Primer parametro de altavoz: 0
	ld b,d			;41e7
	call altavoz		;41e8   ; altavoz(0)
ruido_1_41EB:
	djnz ruido_1_41EB		;41eb   ; si --B, a a 0x41EB
	dec c			;41ed
	jr nz,ruido_1_41DD		;41ee   ; if ((char)BC != 1) a 0x41DD
	inc d			;41f0
	ld a,d			;41f1
	cp 0cfh		;41f2
	jr nz,ruido_1_41DC		;41f4   ; DE = (hi(DE)+1:(char)DE); if ((hi(DE)+1) != 207) a 0x41DC
	jp quita_teclas_de_funcion_41B4		;41f6   ; -> f41B4
ruido_1_41F9:
	ld h,002h		;41f9
ruido_1_41FB:
	ld d,00ah		;41fb
	ld e,00ah		;41fd
	ld a,080h		;41ff   ; Primer parametro de altavoz: 128
	call altavoz		;4201   ; altavoz(128)
	ld b,d			;4204
	ld a,000h		;4205   ; Primer parametro de altavoz: 0
	call altavoz		;4207   ; r4 = altavoz(0)
	ld b,e			;420a
	dec h			;420b
	jr nz,ruido_1_41FB		;420c   ; if (hi(r4) != 1) a 0x41FB
	jp quita_teclas_de_funcion_41B4		;420e   ; -> f41B4
ruido_1_4211:
	ld h,057h		;4211
ruido_1_4213:
	ld d,028h		;4213
	ld e,00ah		;4215
	ld a,080h		;4217   ; Primer parametro de altavoz: 128
	call altavoz		;4219   ; altavoz(128)
	ld b,d			;421c   ; BC = (hi(DE?):(char)BC?)
ruido_1_421D:
	djnz ruido_1_421D		;421d   ; si --B, a a 0x421D
	ld a,000h		;421f   ; Primer parametro de altavoz: 0
	call altavoz		;4221   ; r6 = altavoz(0)
	ld c,e			;4224   ; HL = r6; C = (char)DE?
ruido_1_4225:
	dec c			;4225
	jr nz,ruido_1_4225		;4226   ; C = (char)BC-1; if ((char)BC != 1) a 0x4225
	dec h			;4228
	jr nz,ruido_1_4213		;4229   ; if (hi(HL) != 1) a 0x4213
	jp quita_teclas_de_funcion_41B4		;422b   ; -> f41B4
ruido_1_422E:
	ld h,032h		;422e
	ld d,03ch		;4230
ruido_1_4232:
	ld e,00ah		;4232
	ld a,080h		;4234   ; Primer parametro de altavoz: 128
	call altavoz		;4236   ; altavoz(128)
	ld b,d			;4239   ; BC = (hi(DE?):(char)BC?)
ruido_1_423A:
	djnz ruido_1_423A		;423a   ; si --B, a a 0x423A
	ld a,000h		;423c   ; Primer parametro de altavoz: 0
	call altavoz		;423e   ; r8 = altavoz(0)
	ld c,d			;4241   ; HL = r8; C = hi(DE?)
ruido_1_4242:
	dec c			;4242
	jr nz,ruido_1_4242		;4243   ; C = (char)BC-1; if ((char)BC != 1) a 0x4242
	inc d			;4245
	dec h			;4246
	jr nz,ruido_1_4232		;4247   ; if (hi(HL) != 1) a 0x4232
	jp quita_teclas_de_funcion_41B4		;4249   ; -> f41B4
ruido_1_424C:
	ld c,014h		;424c
ruido_1_424E:
	ld a,080h		;424e   ; Primer parametro de altavoz: 128
	call altavoz		;4250   ; altavoz(128)
	ld b,01eh		;4253   ; BC = (30:(char)BC?)
ruido_1_4255:
	djnz ruido_1_4255		;4255   ; si --B, a a 0x4255
	ld a,000h		;4257   ; Primer parametro de altavoz: 0
	call altavoz		;4259   ; altavoz(0)
	dec c			;425c
	jr nz,ruido_1_424E		;425d   ; if ((char)BC? != 1) a 0x424E
	jp quita_teclas_de_funcion_41B4		;425f   ; -> f41B4
ruido_1_4262:
	ld h,032h		;4262
	ld d,014h		;4264
ruido_1_4266:
	ld e,00ah		;4266
	ld a,080h		;4268   ; Primer parametro de altavoz: 128
	call altavoz		;426a   ; altavoz(128)
	ld b,d			;426d   ; BC = (hi(DE?):(char)BC?)
ruido_1_426E:
	djnz ruido_1_426E		;426e   ; si --B, a a 0x426E
	ld a,000h		;4270   ; Primer parametro de altavoz: 0
	call altavoz		;4272   ; r12 = altavoz(0)
	ld c,d			;4275   ; HL = r12; C = hi(DE?)
ruido_1_4276:
	dec c			;4276
	jr nz,ruido_1_4276		;4277   ; C = (char)BC-1; if ((char)BC != 1) a 0x4276
	dec d			;4279
	dec h			;427a
	jr nz,ruido_1_4266		;427b   ; if (hi(HL) != 1) a 0x4266
	jp quita_teclas_de_funcion_41B4		;427d   ; -> f41B4
ruido_1_4280:
	ld b,0ffh		;4280
	ld c,01eh		;4282
ruido_1_4284:
	ld a,080h		;4284   ; Primer parametro de altavoz: 128
	call altavoz		;4286   ; altavoz(128)
ruido_1_4289:
	djnz ruido_1_4289		;4289   ; si --B, a a 0x4289
	ld a,000h		;428b   ; Primer parametro de altavoz: 0
	call altavoz		;428d   ; altavoz(0)
	dec c			;4290
	jr nz,ruido_1_4284		;4291   ; if ((char)BC? != 1) a 0x4284
	jp quita_teclas_de_funcion_41B4		;4293   ; -> f41B4
ruido_1_4296:
	ld d,002h		;4296
	ld e,001h		;4298
	jp ruido_1_41DC		;429a   ; DE = 513; a 0x41DC
ruido_1_429D:
	ld d,001h		;429d
	ld e,001h		;429f
	jp ruido_1_41DC		;42a1   ; DE = 257; a 0x41DC
altavoz:		; El bit 7 del registro C del PPI: el chasquido de las teclas
	ld ix,00135h		;42a4
llama_bios:
	ld iy,(0fcc0h)		;42a8
	call 0001ch		;42ac   ; BIOS CALSLT - Executes inter-slot call | r1 = f001C()
	ei			;42af   ; ei
	ret			;42b0   ; vuelve con r1
pon_texto:		; El texto HL, del color E. Cambia hiragana y katakana, salvo entre arrobas
	push af			;42b1
	push bc			;42b2
	push ix		;42b3
	push iy		;42b5
	call elige_color		;42b7   ; r1 = elige_color(HL, E)
	xor a			;42ba
	ld (04467h),a		;42bb   ; orden_vdp_v11 = 0; s0 = A; s1 = BC; s2 = ix; s3 = iy; HL = r1
pon_texto_42BE:
	ld a,(hl)			;42be
	or a			;42bf
	jr z,pon_texto_42F9		;42c0   ; A = *HL; if (!*HL) a 0x42F9
	cp 040h		;42c2
	jr nz,pon_texto_42CF		;42c4   ; if (A != 64'@') a 0x42CF
	ld a,(04467h)		;42c6   ; orden_vdp_v11
	cpl			;42c9
	ld (04467h),a		;42ca   ; orden_vdp_v11 = orden_vdp_v11^255
	jr pon_texto_42F5		;42cd   ; a 0x42F5
pon_texto_42CF:
	cp 0a6h		;42cf
	jr c,pon_texto_42EC		;42d1   ; if (A < 166) a 0x42EC
	cp 0b0h		;42d3
	jr z,pon_texto_42EC		;42d5   ; if (A == 176) a 0x42EC
	cp 0deh		;42d7
	jr nc,pon_texto_42EC		;42d9   ; if (A >= 222) a 0x42EC
	ld (04468h),a		;42db   ; orden_vdp_v12 = A
	ld a,(04467h)		;42de   ; orden_vdp_v11
	or a			;42e1
	ld (04467h),a		;42e2   ; orden_vdp_v11 = orden_vdp_v11
	ld a,(04468h)		;42e5   ; orden_vdp_v12
	jr nz,pon_texto_42EC		;42e8   ; A = orden_vdp_v12; if (orden_vdp_v11) a 0x42EC
	xor 020h		;42ea   ; A = A^32
pon_texto_42EC:
	push hl			;42ec
	call dibuja_letra		;42ed   ; dibuja_letra(A)
	ld hl,043c3h		;42f0   ; orden_vdp_v1
	inc (hl)			;42f3   ; orden_vdp_v1 = orden_vdp_v1+1
	pop hl			;42f4
pon_texto_42F5:
	inc hl			;42f5
	jp pon_texto_42BE		;42f6   ; HL = HL+1; a 0x42BE
pon_texto_42F9:
	pop iy		;42f9
	pop ix		;42fb
	pop bc			;42fd
	pop af			;42fe
	ret			;42ff
pon_letra:
	push hl			;4300
	push bc			;4301
	push ix		;4302
	push iy		;4304
	push af			;4306
	call elige_color		;4307   ; elige_color(HL, E)
	pop af			;430a   ; Primer parametro de dibuja_letra: A
	call dibuja_letra		;430b   ; dibuja_letra(A)
	ld hl,043c3h		;430e   ; orden_vdp_v1
	inc (hl)			;4311   ; orden_vdp_v1 = orden_vdp_v1+1
	pop iy		;4312
	pop ix		;4314
	pop bc			;4316
	pop hl			;4317
	ret			;4318
pon_letra_quieta:
	push hl			;4319
	push bc			;431a
	push ix		;431b
	push iy		;431d
	push af			;431f
	call elige_color		;4320   ; elige_color(HL, E)
	pop af			;4323   ; Primer parametro de dibuja_letra: A
	call dibuja_letra		;4324   ; r2 = dibuja_letra(A)
	pop iy		;4327
	pop ix		;4329
	pop bc			;432b
	pop hl			;432c
	ret			;432d
dibuja_letra:		; Lee sus 16 bytes de la VRAM 0x1D400 y la pinta punto a punto
	cp 008h		;432e
	jp z,elige_color_43B2		;4330   ; if (A == 8) -> f43B2
	ld h,000h		;4333
	ld l,a			;4335
	add hl,hl			;4336
	add hl,hl			;4337
	add hl,hl			;4338
	add hl,hl			;4339
	ld de,0d400h		;433a
	add hl,de			;433d
	di			;433e   ; di
	ld a,h			;433f
	and 0c0h		;4340
	rlca			;4342
	rlca			;4343
	out (099h),a		;4344   ; out(099h, rlca(rlca(hi(0xD400+A*16)&192)))
	ld a,08eh		;4346
	out (099h),a		;4348   ; out(099h, 142)
	ld a,l			;434a
	out (099h),a		;434b   ; out(099h, (char)(0xD400+A*16))
	ld a,h			;434d
	and 03fh		;434e
	out (099h),a		;4350   ; out(099h, hi(0xD400+A*16)&63)
	ld hl,043d3h		;4352   ; orden_vdp_v9
	ld b,010h		;4355   ; HL = orden_vdp_v9; BC = (16:(char)BC)
dibuja_letra_4357:
	in a,(098h)		;4357
	ld (hl),a			;4359   ; *HL = in(098h)
	inc hl			;435a
	djnz dibuja_letra_4357		;435b   ; HL = HL+1; si --B, a a 0x4357
	ei			;435d   ; ei
	ld de,043d3h		;435e   ; orden_vdp_v9
	ld hl,043e7h		;4361   ; orden_vdp_v10
	ld c,010h		;4364   ; HL = orden_vdp_v10; DE = orden_vdp_v9; C = 16
dibuja_letra_4366:
	ld a,(de)			;4366
	ld b,008h		;4367   ; BC = (8:(char)BC); A = *DE
dibuja_letra_4369:
	rlca			;4369
	jr nc,dibuja_letra_4374		;436a   ; A = rlca(A); if (nc?) a 0x4374
	push af			;436c
	ld a,(043d2h)		;436d   ; orden_vdp_v8
	ld (hl),a			;4370   ; *HL = orden_vdp_v8
	pop af			;4371
	jr dibuja_letra_4376		;4372   ; a 0x4376
dibuja_letra_4374:
	ld (hl),000h		;4374   ; *HL = 0
dibuja_letra_4376:
	inc hl			;4376
	djnz dibuja_letra_4369		;4377   ; HL = HL+1; si --B, a a 0x4369
	inc de			;4379
	dec c			;437a
	jr nz,dibuja_letra_4366		;437b   ; DE = DE+1; C = (char)BC-1; if ((char)BC != 1) a 0x4366
	ld a,(043c4h)		;437d   ; orden_vdp_v2
	ld h,000h		;4380
	ld l,a			;4382
	add hl,hl			;4383
	add hl,hl			;4384
	add hl,hl			;4385
	ld (043c8h),hl		;4386   ; orden_vdp_v5 = orden_vdp_v2*8
	ld a,(043c3h)		;4389   ; orden_vdp_v1
	ld h,000h		;438c
	ld l,a			;438e
	add hl,hl			;438f
	add hl,hl			;4390
	add hl,hl			;4391
	add hl,hl			;4392
	ld (043c6h),hl		;4393   ; orden_vdp_v4 = orden_vdp_v1*16
	ld a,(043c5h)		;4396   ; orden_vdp_v3
	or 0b0h		;4399
	ld (043cfh),a		;439b   ; orden_vdp_v7 = orden_vdp_v3|176
	ld a,000h		;439e
	ld (043ceh),a		;43a0   ; orden_vdp_v6 = 0
	ld hl,043c6h		;43a3   ; orden_vdp_v4
	ld de,043e7h		;43a6   ; orden_vdp_v10
	call pon_rectangulo		;43a9   ; r1 = pon_rectangulo()
	ret			;43ac
elige_color:
	ld a,e			;43ad
	ld (043d2h),a		;43ae   ; orden_vdp_v8 = E
	ret			;43b1   ; vuelve con HL
elige_color_43B2:
	ld hl,043c3h		;43b2   ; orden_vdp_v1
	dec (hl)			;43b5   ; orden_vdp_v1 = orden_vdp_v1-1
	dec (hl)			;43b6   ; orden_vdp_v1 = orden_vdp_v1-1
	ret			;43b7   ; vuelve con orden_vdp_v1
situa:		; El cursor en la columna HL y el renglon DE
	push af			;43b8
	ld a,l			;43b9
	ld (043c3h),a		;43ba   ; orden_vdp_v1 = L
	ld a,e			;43bd
	ld (043c4h),a		;43be   ; orden_vdp_v2 = E
	pop af			;43c1
	ret			;43c2   ; vuelve con A

; ----------------------------------------------------------------------
; DATOS orden_vdp_v1: Variable de orden_vdp
;   0x43c3..0x43c4  (1 bytes)
DATA_orden_vdp_v1:
	defb 000h	; 43c3

; ----------------------------------------------------------------------
; DATOS orden_vdp_v2: Variable de orden_vdp
;   0x43c4..0x43c5  (1 bytes)
DATA_orden_vdp_v2:
	defb 000h	; 43c4

; ----------------------------------------------------------------------
; DATOS orden_vdp_v3: Variable de orden_vdp
;   0x43c5..0x43c6  (1 bytes)
DATA_orden_vdp_v3:
	defb 000h	; 43c5

; ----------------------------------------------------------------------
; DATOS orden_vdp_v4: Variable de orden_vdp
;   0x43c6..0x43c8  (2 bytes)
DATA_orden_vdp_v4:
	defb 000h,000h	; 43c6

; ----------------------------------------------------------------------
; DATOS orden_vdp_v5: Datos de orden_vdp
;   0x43c8..0x43ce  (6 bytes)
DATA_orden_vdp_v5:
	defb 000h,000h,010h,000h,008h,000h	; 43c8

; ----------------------------------------------------------------------
; DATOS orden_vdp_v6: Variable de orden_vdp
;   0x43ce..0x43cf  (1 bytes)
DATA_orden_vdp_v6:
	defb 000h	; 43ce

; ----------------------------------------------------------------------
; DATOS orden_vdp_v7: Variable de orden_vdp
;   0x43cf..0x43d2  (3 bytes)
DATA_orden_vdp_v7:
	defb 000h,000h,000h	; 43cf

; ----------------------------------------------------------------------
; DATOS orden_vdp_v8: Variable de orden_vdp
;   0x43d2..0x43d3  (1 bytes)
DATA_orden_vdp_v8:
	defb 000h	; 43d2

; ----------------------------------------------------------------------
; DATOS orden_vdp_v9: Datos de orden_vdp
;   0x43d3..0x43e7  (20 bytes)
DATA_orden_vdp_v9:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 43d3  ................
	defb 010h,000h,008h,000h	; 43e3

; ----------------------------------------------------------------------
; DATOS orden_vdp_v10: Datos de orden_vdp
;   0x43e7..0x4467  (128 bytes)
DATA_orden_vdp_v10:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 43e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 43f7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4407  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4417  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4427  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4437  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4447  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4457  ................

; ----------------------------------------------------------------------
; DATOS orden_vdp_v11: Variable de orden_vdp
;   0x4467..0x4468  (1 bytes)
DATA_orden_vdp_v11:
	defb 000h	; 4467

; ----------------------------------------------------------------------
; DATOS orden_vdp_v12: Variable de orden_vdp
;   0x4468..0x4469  (1 bytes)
DATA_orden_vdp_v12:
	defb 000h	; 4468

; ======================================================================
; CODIGO 0x4469..0x457e  (277 bytes)
; ======================================================================


orden_vdp:		; Los 15 registros de una orden de copiar, desde HL
	push af			;4469
	push bc			;446a
	call vdp_libre		;446b   ; vdp_libre()
	di			;446e   ; di
	ld a,020h		;446f
	out (099h),a		;4471   ; out(099h, 32)
	ld a,091h		;4473
	out (099h),a		;4475   ; out(099h, 145)
	ld b,00ch		;4477
	ld c,09bh		;4479
	otir		;447b   ; otir
	ld a,02dh		;447d
	out (099h),a		;447f   ; out(099h, 45)
	ld a,091h		;4481
	out (099h),a		;4483   ; out(099h, 145)
	ld b,002h		;4485
	ld c,09bh		;4487
	otir		;4489   ; otir
	ei			;448b   ; ei
	pop bc			;448c
	pop af			;448d
	ret			;448e
copia_de_pantalla:
	push af			;448f
	push bc			;4490
	call vdp_libre		;4491   ; vdp_libre()
	call vdp_libre		;4494   ; r2 = vdp_libre()
	di			;4497   ; di
	ld a,020h		;4498
	out (099h),a		;449a   ; out(099h, 32)
	ld a,091h		;449c
	out (099h),a		;449e   ; out(099h, 145)
	ld b,004h		;44a0   ; s0 = A; s1 = BC; HL = r2; BC = (4:(char)BC?)
copia_de_pantalla_44A2:
	djnz copia_de_pantalla_44A2		;44a2   ; si --B, a a 0x44A2
	ld b,004h		;44a4
	ld c,09bh		;44a6   ; BC = 1179
copia_de_pantalla_44A8:
	outi		;44a8   ; outi
	nop			;44aa
	ld a,b			;44ab
	or a			;44ac
	jr nz,copia_de_pantalla_44A8		;44ad   ; if (hi(BC)) a 0x44A8
	ld b,004h		;44af   ; BC = (4:(char)BC)
copia_de_pantalla_44B1:
	djnz copia_de_pantalla_44B1		;44b1   ; si --B, a a 0x44B1
	ld a,028h		;44b3
	out (099h),a		;44b5   ; out(099h, 40)
	ld a,091h		;44b7
	out (099h),a		;44b9   ; out(099h, 145)
	ld b,004h		;44bb
	ld c,09bh		;44bd   ; BC = 1179
copia_de_pantalla_44BF:
	outi		;44bf   ; outi
	nop			;44c1
	ld a,b			;44c2
	or a			;44c3
	jr nz,copia_de_pantalla_44BF		;44c4   ; if (hi(BC)) a 0x44BF
	ld b,004h		;44c6   ; BC = (4:(char)BC)
copia_de_pantalla_44C8:
	djnz copia_de_pantalla_44C8		;44c8   ; si --B, a a 0x44C8
	ld a,007h		;44ca   ; Primer parametro de vdp_estado: 7
	call vdp_estado		;44cc   ; r3 = vdp_estado(7)
	ld b,004h		;44cf   ; HL = r3; BC = (4:(char)BC?)
copia_de_pantalla_44D1:
	djnz copia_de_pantalla_44D1		;44d1   ; si --B, a a 0x44D1
	ld a,02dh		;44d3
	out (099h),a		;44d5   ; out(099h, 45)
	ld a,091h		;44d7
	out (099h),a		;44d9   ; out(099h, 145)
	ld b,004h		;44db   ; BC = (4:(char)BC)
copia_de_pantalla_44DD:
	djnz copia_de_pantalla_44DD		;44dd   ; si --B, a a 0x44DD
	ld b,002h		;44df
	ld c,09bh		;44e1   ; BC = 667
copia_de_pantalla_44E3:
	outi		;44e3   ; outi
	nop			;44e5
	ld a,b			;44e6
	and a			;44e7
	jr nz,copia_de_pantalla_44E3		;44e8   ; if (hi(BC)) a 0x44E3
	ei			;44ea   ; ei
	ex de,hl			;44eb
copia_de_pantalla_44EC:
	ld a,002h		;44ec   ; Primer parametro de vdp_estado: 2
	call vdp_estado		;44ee   ; r4 = vdp_estado(2)
	ld c,a			;44f1
	bit 7,a		;44f2   ; bit 7,a
	jr z,copia_de_pantalla_44FF		;44f4   ; C = (char)r4; if (z?) a 0x44FF
	ld a,007h		;44f6   ; Primer parametro de vdp_estado: 7
	call vdp_estado		;44f8   ; vdp_estado(7)
	di			;44fb   ; di
	ld (hl),a			;44fc   ; *r5 = (char)r5
	inc hl			;44fd
	ei			;44fe   ; ei; C = (char)BC?
copia_de_pantalla_44FF:
	bit 0,c		;44ff   ; bit 0,c
	jr nz,copia_de_pantalla_44EC		;4501   ; if (nz?) a 0x44EC
	pop bc			;4503
	pop af			;4504
	ret			;4505
pon_rectangulo:
	push af			;4506
	push bc			;4507
	call vdp_libre		;4508   ; vdp_libre()
	di			;450b   ; di
	ld a,024h		;450c
	out (099h),a		;450e   ; out(099h, 36)
	ld a,091h		;4510
	out (099h),a		;4512   ; out(099h, 145)
	ld b,008h		;4514
	ld c,09bh		;4516
	otir		;4518   ; otir
	ld a,(de)			;451a
	out (c),a		;451b   ; out(155, *DE?)
	ld b,002h		;451d
	ld c,09bh		;451f
	otir		;4521   ; otir
	ei			;4523   ; ei
	ex de,hl			;4524
	inc hl			;4525
	ld c,099h		;4526   ; s0 = A; s1 = BC
pon_rectangulo_4528:
	ld a,002h		;4528   ; Primer parametro de vdp_estado: 2
	call vdp_estado		;452a   ; r2 = vdp_estado(2)
	bit 0,a		;452d   ; bit 0,a
	jr z,pon_rectangulo_453F		;452f   ; HL = r2; A = (char)r2; if (z?) a 0x453F
	bit 7,a		;4531   ; bit 7,a
	jr z,pon_rectangulo_4528		;4533   ; if (z?) a 0x4528
	di			;4535   ; di
	outi		;4536   ; outi
	ld a,0ach		;4538
	out (099h),a		;453a   ; out(099h, 172)
	ei			;453c   ; ei
	jr pon_rectangulo_4528		;453d   ; a 0x4528
pon_rectangulo_453F:
	pop bc			;453f
	pop af			;4540
	ret			;4541
vdp_estado:
	di			;4542   ; di
	push bc			;4543
	out (099h),a		;4544   ; out(099h, A)
	nop			;4546
	ld a,08fh		;4547
	out (099h),a		;4549   ; out(099h, 143)
	ld b,006h		;454b   ; s0 = BC; BC = (6:(char)BC)
vdp_estado_454D:
	djnz vdp_estado_454D		;454d   ; si --B, a a 0x454D
	in a,(099h)		;454f
	ld c,a			;4551
	ld b,004h		;4552   ; BC = (4:in(099h))
vdp_estado_4554:
	djnz vdp_estado_4554		;4554   ; si --B, a a 0x4554
	xor a			;4556
	out (099h),a		;4557   ; out(099h, 0)
	nop			;4559
	ld a,08fh		;455a
	out (099h),a		;455c   ; out(099h, 143)
	ld a,c			;455e
	pop bc			;455f
	ei			;4560   ; ei
	ret			;4561   ; vuelve con HL
vdp_libre:
	push af			;4562   ; s0 = A
vdp_libre_4563:
	ld a,002h		;4563   ; Primer parametro de vdp_estado: 2
	call vdp_estado		;4565   ; r1 = vdp_estado(2)
	and 001h		;4568
	jr nz,vdp_libre_4563		;456a   ; HL = r1; if (((char)HL&1)) a 0x4563
	pop af			;456c
	ret			;456d   ; vuelve con HL
vdp_paleta_0:
	push af			;456e
	call vdp_libre		;456f   ; vdp_libre()
	di			;4572   ; di
	ld a,03fh		;4573
	out (099h),a		;4575   ; out(099h, 63)
	ld a,082h		;4577
	out (099h),a		;4579   ; out(099h, 130)
	ei			;457b   ; ei
	pop af			;457c
	ret			;457d

; ----------------------------------------------------------------------
; DATOS espera_cuadros_v1: Variable de espera_cuadros
;   0x457e..0x457f  (1 bytes)
DATA_espera_cuadros_v1:
	defb 0c9h	; 457e

; ======================================================================
; CODIGO 0x457f..0x461b  (156 bytes)
; ======================================================================


espera_cuadros:
	push af			;457f
	push hl			;4580
	ld a,h			;4581
	or l			;4582
	jr z,espera_cuadros_459E		;4583   ; s0 = A; s1 = HL; if (HL == 0) a 0x459E
espera_cuadros_4585:
	ld a,002h		;4585   ; Primer parametro de vdp_estado: 2
	call vdp_estado		;4587   ; r1 = vdp_estado(2)
	bit 6,a		;458a   ; bit 6,a
	jr z,espera_cuadros_4585		;458c   ; HL = r1; if (z?) a 0x4585
	dec hl			;458e
	ld a,h			;458f
	or l			;4590
	jr z,espera_cuadros_459E		;4591   ; if (HL-1 == 0) a 0x459E
espera_cuadros_4593:
	ld a,002h		;4593   ; Primer parametro de vdp_estado: 2
	call vdp_estado		;4595   ; vdp_estado(2)
	bit 6,a		;4598   ; bit 6,a
	jr nz,espera_cuadros_4593		;459a   ; if (nz?) a 0x4593
	jr espera_cuadros_4585		;459c   ; a 0x4585
espera_cuadros_459E:
	pop hl			;459e
	pop af			;459f
	ret			;45a0
vram_pon_byte:
	di			;45a1   ; di
	push af			;45a2
	push hl			;45a3
	ld a,h			;45a4
	and 0c0h		;45a5
	rlca			;45a7
	rlca			;45a8
	or 004h		;45a9
	out (099h),a		;45ab   ; out(099h, rlca(rlca(hi(HL)&192))|4)
	ld a,08eh		;45ad
	out (099h),a		;45af   ; out(099h, 142)
	pop hl			;45b1
	ld a,l			;45b2
	out (099h),a		;45b3   ; out(099h, (char)HL)
	ld a,h			;45b5
	and 03fh		;45b6
	or 040h		;45b8
	out (099h),a		;45ba   ; out(099h, (hi(HL)&63)|64)
	nop			;45bc
	ld a,e			;45bd
	out (098h),a		;45be   ; out(098h, E)
	ei			;45c0   ; ei
	pop af			;45c1
	ret			;45c2
copia_a_vram:
	di			;45c3   ; di
	push af			;45c4
	call vram_direccion		;45c5   ; vram_direccion(HL)
	or 040h		;45c8
	out (099h),a		;45ca   ; out(099h, r1|64); s0 = A
copia_a_vram_45CC:
	ld a,(de)			;45cc
	out (098h),a		;45cd   ; out(098h, *DE)
	inc de			;45cf
	dec bc			;45d0
	ld a,c			;45d1
	or b			;45d2
	jr nz,copia_a_vram_45CC		;45d3   ; DE = DE+1; BC = BC-1; if (BC != 0) a 0x45CC
	pop af			;45d5
	ei			;45d6   ; ei
	ret			;45d7
copia_de_vram:
	di			;45d8   ; di
	push af			;45d9
	call vram_direccion		;45da   ; vram_direccion(HL)
	out (099h),a		;45dd   ; out(099h, r1)
	nop			;45df
	nop			;45e0
	nop			;45e1   ; s0 = A
copia_de_vram_45E2:
	in a,(098h)		;45e2
	ld (de),a			;45e4   ; *DE = in(098h)
	inc de			;45e5
	dec bc			;45e6
	ld a,c			;45e7
	or b			;45e8
	jr nz,copia_de_vram_45E2		;45e9   ; DE = DE+1; BC = BC-1; if (BC != 0) a 0x45E2
	pop af			;45eb
	ei			;45ec   ; ei
	ret			;45ed
vram_direccion:
	ld a,h			;45ee
	and 0c0h		;45ef
	rlca			;45f1
	rlca			;45f2
	or 004h		;45f3
	out (099h),a		;45f5   ; out(099h, rlca(rlca(hi(HL)&192))|4)
	ld a,08eh		;45f7
	out (099h),a		;45f9   ; out(099h, 142)
	ld a,l			;45fb
	out (099h),a		;45fc   ; out(099h, (char)HL)
	ld a,h			;45fe
	and 03fh		;45ff
	ret			;4601   ; vuelve con hi(HL)&63
espera:		; HL vueltas de 2.000
	ld de,007d0h		;4602   ; DE = 2000
espera_4605:
	ld a,l			;4605
	or h			;4606
	ret z			;4607   ; if (HL == 0) vuelve
	push hl			;4608
	ld hl,00000h		;4609   ; s0 = HL; HL = 0
espera_460C:
	call compara_con_signo		;460c
	jp nc,espera_4616		;460f   ; if (HL >= DE) a 0x4616
	inc hl			;4612
	jp espera_460C		;4613   ; HL = HL+1; a 0x460C
espera_4616:
	pop hl			;4616
	dec hl			;4617
	jp espera_4605		;4618   ; HL = s0-1; a 0x4605

; ----------------------------------------------------------------------
; DATOS disco_se_deja_escribir_v1: Datos de disco_se_deja_escribir
;   0x461b..0x4641  (38 bytes)
DATA_disco_se_deja_escribir_v1:
	defb 001h,043h,048h,045h,043h,04bh,045h,052h,053h,020h,020h,020h,000h,000h,000h,000h	; 461b  .CHECKERS   ....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 462b  ................
	defb 000h,000h,000h,000h,000h,000h	; 463b

; ----------------------------------------------------------------------
; DATOS disco_se_deja_escribir_v2: Datos de disco_se_deja_escribir
;   0x4641..0x4667  (38 bytes)
DATA_disco_se_deja_escribir_v2:
	defb 001h,043h,048h,045h,043h,04bh,045h,052h,053h,020h,020h,020h,000h,000h,000h,000h	; 4641  .CHECKERS   ....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4651  ................
	defb 000h,000h,000h,000h,000h,000h	; 4661

; ======================================================================
; CODIGO 0x4667..0x4696  (47 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Escribe CHECKERS en el disco para saber si se puede guardar.
; ----------------------------------------------------------------------
disco_se_deja_escribir:		; Crea y borra el fichero CHECKERS: 0 si el disco no deja
	push de			;4667
	push bc			;4668
	ld de,0461bh		;4669   ; disco_se_deja_escribir_v1
	ld c,011h		;466c
	call 00005h		;466e   ; r1 = f0005()
	or a			;4671
	jr nz,disco_se_deja_escribir_467F		;4672   ; s0 = DE; s1 = BC; if ((char)r1) a 0x467F
	ld de,0461bh		;4674   ; disco_se_deja_escribir_v1
	ld c,013h		;4677
	call 00005h		;4679   ; r2 = f0005()
	inc a			;467c
	jr z,disco_se_deja_escribir_4693		;467d   ; if ((char)r2 == 255) a 0x4693
disco_se_deja_escribir_467F:
	ld de,04641h		;467f   ; disco_se_deja_escribir_v2
	ld c,016h		;4682
	call 00005h		;4684   ; r3 = f0005()
	inc a			;4687
	jr z,disco_se_deja_escribir_4693		;4688   ; if ((char)r3 == 255) a 0x4693
	ld de,04641h		;468a   ; disco_se_deja_escribir_v2
	ld c,010h		;468d
	call 00005h		;468f   ; f0005()
	inc a			;4692
disco_se_deja_escribir_4693:
	pop bc			;4693
	pop de			;4694
	ret			;4695

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v1: Datos de devuelve_letra
;   0x4696..0x4796  (256 bytes)
DATA_devuelve_letra_v1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4696  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 46a6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 46b6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 46c6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 46d6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 46e6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 46f6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4706  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4716  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4726  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4736  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4746  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4756  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4766  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4776  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4786  ................

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v2: Variable de devuelve_letra
;   0x4796..0x4797  (1 bytes)
DATA_devuelve_letra_v2:
	defb 000h	; 4796

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v3: Datos de devuelve_letra
;   0x4797..0x47b5  (30 bytes)
DATA_devuelve_letra_v3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4797  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 47a7  ..............

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v4: Datos de devuelve_letra
;   0x47b5..0x47d3  (30 bytes)
DATA_devuelve_letra_v4:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 47b5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 47c5  ..............

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v5: Variable de devuelve_letra
;   0x47d3..0x47d6  (3 bytes)
DATA_devuelve_letra_v5:
	defb 000h,000h,000h	; 47d3

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v6: Variable de devuelve_letra
;   0x47d6..0x47d7  (1 bytes)
DATA_devuelve_letra_v6:
	defb 000h	; 47d6

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v7: Variable de devuelve_letra
;   0x47d7..0x47d9  (2 bytes)
DATA_devuelve_letra_v7:
	defb 000h,000h	; 47d7

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v8: Variable de devuelve_letra
;   0x47d9..0x47db  (2 bytes)
DATA_devuelve_letra_v8:
	defb 000h,000h	; 47d9

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v9: Datos de devuelve_letra
;   0x47db..0x47ef  (20 bytes)
DATA_devuelve_letra_v9:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 47db  ................
	defb 000h,000h,000h,000h	; 47eb

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v10: Variable de devuelve_letra
;   0x47ef..0x47f1  (2 bytes)
DATA_devuelve_letra_v10:
	defb 000h,000h	; 47ef

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v11: Datos de devuelve_letra
;   0x47f1..0x48f1  (256 bytes)
DATA_devuelve_letra_v11:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 47f1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4801  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4811  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4821  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4831  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4841  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4851  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4861  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4871  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4881  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4891  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 48a1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 48b1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 48c1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 48d1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 48e1  ................

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v12: Datos de devuelve_letra
;   0x48f1..0x4971  (128 bytes)
DATA_devuelve_letra_v12:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 48f1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4901  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4911  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4921  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4931  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4941  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4951  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4961  ................

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v13: Variable de devuelve_letra
;   0x4971..0x4972  (1 bytes)
DATA_devuelve_letra_v13:
	defb 000h	; 4971

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v14: Variable de devuelve_letra
;   0x4972..0x4973  (1 bytes)
DATA_devuelve_letra_v14:
	defb 000h	; 4972

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v15: Variable de devuelve_letra
;   0x4973..0x4975  (2 bytes)
DATA_devuelve_letra_v15:
	defb 000h,000h	; 4973

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v16: Datos de devuelve_letra
;   0x4975..0x49b5  (64 bytes)
DATA_devuelve_letra_v16:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4975  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4985  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4995  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 49a5  ................

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v17: Variable de devuelve_letra
;   0x49b5..0x49b7  (2 bytes)
DATA_devuelve_letra_v17:
	defb 000h,000h	; 49b5

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v18: Variable de devuelve_letra
;   0x49b7..0x49b9  (2 bytes)
DATA_devuelve_letra_v18:
	defb 0d3h,047h	; 49b7

; ======================================================================
; CODIGO 0x49b9..0x4b10  (343 bytes)
; ======================================================================


devuelve_letra:		; De la biblioteca de MSX-C: lee la linea de ordenes
	ld hl,(049b7h)		;49b9   ; devuelve_letra_v18
	ld (hl),a			;49bc   ; *devuelve_letra_v18 = A
	inc hl			;49bd
	ld (049b7h),hl		;49be   ; devuelve_letra_v18++
	ret			;49c1
lee_letra_de_la_linea:
	ld de,047d3h		;49c2   ; devuelve_letra_v5
	ld hl,(049b7h)		;49c5   ; devuelve_letra_v18
	ld a,e			;49c8
	sub l			;49c9
	ld a,d			;49ca
	sbc a,h			;49cb
	jp nc,lee_letra_de_la_linea_49D8		;49cc   ; if (devuelve_letra_v18 <= devuelve_letra_v5) a 0x49D8
	ld hl,(049b7h)		;49cf   ; devuelve_letra_v18
	dec hl			;49d2
	ld (049b7h),hl		;49d3   ; devuelve_letra_v18--
	ld a,(hl)			;49d6
	ret			;49d7   ; vuelve con *(devuelve_letra_v18-1)
lee_letra_de_la_linea_49D8:
	ld hl,(049b5h)		;49d8   ; devuelve_letra_v17
	ld a,l			;49db
	or h			;49dc
	jp nz,lee_letra_de_la_linea_49F9		;49dd   ; if (devuelve_letra_v17 != 0) a 0x49F9
	ld e,03eh		;49e0
	ld a,002h		;49e2   ; Funcion de MSX-DOS: 2
	call bdos		;49e4   ; bdos(2)
	ld de,000ffh		;49e7   ; Segundo parametro de lee_del_teclado: 255
	ld hl,04696h		;49ea   ; Primer parametro de lee_del_teclado: devuelve_letra_v1
	ld (049b5h),hl		;49ed   ; devuelve_letra_v17 = devuelve_letra_v1
	call lee_del_teclado		;49f0   ; lee_del_teclado(devuelve_letra_v1, 255)
	ld de,04696h		;49f3   ; devuelve_letra_v1
	add hl,de			;49f6
	ld (hl),000h		;49f7   ; devuelve_letra_v1[r2] = 0
lee_letra_de_la_linea_49F9:
	ld hl,(049b5h)		;49f9   ; devuelve_letra_v17
	ld a,(hl)			;49fc
	inc hl			;49fd
	ld (049b5h),hl		;49fe   ; devuelve_letra_v17++
	cp 00dh		;4a01
	jp z,lee_letra_de_la_linea_49F9		;4a03   ; A = *devuelve_letra_v17; if (*devuelve_letra_v17 == 13) a 0x49F9
	or a			;4a06
	jp z,lee_letra_de_la_linea_4A0D		;4a07   ; if (!A) a 0x4A0D
	cp 00ah		;4a0a
	ret nz			;4a0c   ; if (A != 10) vuelve con A
lee_letra_de_la_linea_4A0D:
	ld a,00ah		;4a0d
	ld hl,00000h		;4a0f
	ld (049b5h),hl		;4a12   ; devuelve_letra_v17 = 0
	ret			;4a15   ; vuelve con 10
salta_blancos:
	call lee_letra_de_la_linea		;4a16   ; r1 = lee_letra_de_la_linea()
	cp 020h		;4a19
	jp z,salta_blancos		;4a1b   ; A = r1; if (r1 == 32) a 0x4A16
	cp 009h		;4a1e
	jp z,salta_blancos		;4a20   ; if (A == 9) a 0x4A16
	ret			;4a23   ; vuelve con A
lee_palabra:
	push hl			;4a24
	ld (047d7h),hl		;4a25   ; devuelve_letra_v7 = HL
	call salta_blancos		;4a28   ; r1 = salta_blancos()
	ld l,a			;4a2b
	xor a			;4a2c
	ld (047d6h),a		;4a2d   ; devuelve_letra_v6 = 0; s0 = HL; L = r1
lee_palabra_4A30:
	ld a,(047d6h)		;4a30   ; devuelve_letra_v6
	or a			;4a33
	jp nz,lee_palabra_4A49		;4a34   ; if (devuelve_letra_v6) a 0x4A49
	ld a,l			;4a37
	cp 020h		;4a38
	jp z,lee_palabra_4AE9		;4a3a   ; if ((char)HL == 32) a 0x4AE9
	ld a,l			;4a3d
	cp 009h		;4a3e
	jp z,lee_palabra_4AE9		;4a40   ; if ((char)HL == 9) a 0x4AE9
	ld a,l			;4a43
	cp 00ah		;4a44
	jp z,lee_palabra_4AE9		;4a46   ; if ((char)HL == 10) a 0x4AE9
lee_palabra_4A49:
	ld a,l			;4a49
	cp 022h		;4a4a
	jp nz,lee_palabra_4A62		;4a4c   ; if ((char)HL != 34'"') a 0x4A62
	ld a,(047d6h)		;4a4f   ; devuelve_letra_v6
	or a			;4a52
	jp nz,lee_palabra_4A5B		;4a53   ; if (devuelve_letra_v6) a 0x4A5B
	ld a,001h		;4a56
	jp lee_palabra_4A5C		;4a58   ; A = 1; a 0x4A5C
lee_palabra_4A5B:
	xor a			;4a5b   ; A = 0
lee_palabra_4A5C:
	ld (047d6h),a		;4a5c   ; devuelve_letra_v6 = A
	jp lee_palabra_4AE2		;4a5f   ; a 0x4AE2
lee_palabra_4A62:
	ld a,l			;4a62
	cp 027h		;4a63
	jp nz,lee_palabra_4A7D		;4a65   ; if ((char)HL != 39''') a 0x4A7D
lee_palabra_4A68:
	call lee_letra_de_la_linea		;4a68   ; r2 = lee_letra_de_la_linea()
	ld l,a			;4a6b
	cp 027h		;4a6c
	jp z,lee_palabra_4AE2		;4a6e   ; L = r2; if (r2 == 39''') a 0x4AE2
	ld a,l			;4a71
	ld hl,(047d7h)		;4a72   ; devuelve_letra_v7
	ld (hl),a			;4a75   ; *devuelve_letra_v7 = (char)HL
	inc hl			;4a76
	ld (047d7h),hl		;4a77   ; devuelve_letra_v7++
	jp lee_palabra_4A68		;4a7a   ; a 0x4A68
lee_palabra_4A7D:
	ld a,l			;4a7d
	cp 05ch		;4a7e
	jp nz,lee_palabra_4AB2		;4a80   ; if ((char)HL != 92'\') a 0x4AB2
	call lee_letra_de_la_linea		;4a83   ; r3 = lee_letra_de_la_linea()
	ld l,a			;4a86
	cp 00ah		;4a87
	jp z,lee_palabra_4AE2		;4a89   ; L = r3; if (r3 == 10) a 0x4AE2
	ld a,l			;4a8c
	or 020h		;4a8d
	cp 06eh		;4a8f
	jp nz,lee_palabra_4A99		;4a91   ; if (((char)HL|32) != 110'n') a 0x4A99
	ld a,00ah		;4a94
	jp lee_palabra_4AA7		;4a96   ; A = 10; a 0x4AA7
lee_palabra_4A99:
	ld a,l			;4a99
	or 020h		;4a9a
	cp 074h		;4a9c
	jp nz,lee_palabra_4AA6		;4a9e   ; if (((char)HL|32) != 116't') a 0x4AA6
	ld a,009h		;4aa1
	jp lee_palabra_4AA7		;4aa3   ; A = 9; a 0x4AA7
lee_palabra_4AA6:
	ld a,l			;4aa6   ; A = (char)HL
lee_palabra_4AA7:
	ld hl,(047d7h)		;4aa7   ; devuelve_letra_v7
	ld (hl),a			;4aaa   ; *devuelve_letra_v7 = A
	inc hl			;4aab
	ld (047d7h),hl		;4aac   ; devuelve_letra_v7++
	jp lee_palabra_4AE2		;4aaf   ; a 0x4AE2
lee_palabra_4AB2:
	ld a,(047d6h)		;4ab2   ; devuelve_letra_v6
	or a			;4ab5
	jp nz,lee_palabra_4AD9		;4ab6   ; if (devuelve_letra_v6) a 0x4AD9
	ld a,l			;4ab9
	cp 02ah		;4aba
	jp z,lee_palabra_4ACB		;4abc   ; if ((char)HL == 42'*') a 0x4ACB
	ld a,l			;4abf
	cp 03fh		;4ac0
	jp z,lee_palabra_4ACB		;4ac2   ; if ((char)HL == 63'?') a 0x4ACB
	ld a,l			;4ac5
	cp 05bh		;4ac6
	jp nz,lee_palabra_4AD9		;4ac8   ; if ((char)HL != 91'[') a 0x4AD9
lee_palabra_4ACB:
	ld a,l			;4acb
	or 080h		;4acc
	ld hl,(047d7h)		;4ace   ; devuelve_letra_v7
	ld (hl),a			;4ad1   ; *devuelve_letra_v7 = (char)HL|128
	inc hl			;4ad2
	ld (047d7h),hl		;4ad3   ; devuelve_letra_v7++
	jp lee_palabra_4AE2		;4ad6   ; a 0x4AE2
lee_palabra_4AD9:
	ld a,l			;4ad9
	ld hl,(047d7h)		;4ada   ; devuelve_letra_v7
	ld (hl),a			;4add   ; *devuelve_letra_v7 = (char)HL
	inc hl			;4ade
	ld (047d7h),hl		;4adf   ; devuelve_letra_v7++
lee_palabra_4AE2:
	call lee_letra_de_la_linea		;4ae2   ; r4 = lee_letra_de_la_linea()
	ld l,a			;4ae5
	jp lee_palabra_4A30		;4ae6   ; L = r4; a 0x4A30
lee_palabra_4AE9:
	ld a,l			;4ae9   ; Primer parametro de devuelve_letra: (char)HL
	call devuelve_letra		;4aea   ; r5 = devuelve_letra((char)HL)
	ld hl,(047d7h)		;4aed   ; devuelve_letra_v7
	ld (hl),000h		;4af0   ; *devuelve_letra_v7 = 0
	pop hl			;4af2
	ret			;4af3
sin_unidad:
	ld (047d9h),hl		;4af4   ; devuelve_letra_v8 = HL
	ld a,(hl)			;4af7
	or a			;4af8
	jp z,sin_unidad_4B0C		;4af9   ; if (!*HL) a 0x4B0C
	ld hl,(047d9h)		;4afc   ; devuelve_letra_v8
	inc hl			;4aff
	ld a,(hl)			;4b00
	cp 03ah		;4b01
	jp nz,sin_unidad_4B0C		;4b03   ; if (*(devuelve_letra_v8+1) != 58':') a 0x4B0C
	ld hl,(047d9h)		;4b06   ; devuelve_letra_v8
	inc hl			;4b09
	inc hl			;4b0a
	ret			;4b0b   ; vuelve con devuelve_letra_v8+2
sin_unidad_4B0C:
	ld hl,(047d9h)		;4b0c   ; devuelve_letra_v8
	ret			;4b0f   ; vuelve con devuelve_letra_v8

; ----------------------------------------------------------------------
; DATOS _exit_v1: Variable de _exit
;   0x4b10..0x4b11  (1 bytes)
DATA__exit_v1:
	defb 03ch	; 4b10

; ----------------------------------------------------------------------
; DATOS _exit_v2: Datos de _exit
;   0x4b11..0x4b1a  (9 bytes)
DATA__exit_v2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b11  .........

; ======================================================================
; CODIGO 0x4b1a..0x4bec  (210 bytes)
; ======================================================================


_exit:		; exit() de MSX-C, con las tuberias de la linea de ordenes
	push hl			;4b1a
	call cierra_todo		;4b1b   ; cierra_todo()
	ld bc,00000h		;4b1e   ; s0 = HL; BC = 0
_exit_4B21:
	ld a,c			;4b21
	sub 020h		;4b22
	ld a,b			;4b24
	sbc a,000h		;4b25
	jp nc,_exit_4B4D		;4b27   ; if (BC >= 32) a 0x4B4D
	push bc			;4b2a
	ld l,c			;4b2b
	ld h,b			;4b2c
	add hl,hl			;4b2d
	ld de,04975h		;4b2e   ; devuelve_letra_v16
	add hl,de			;4b31
	ld a,(hl)			;4b32
	inc hl			;4b33
	or (hl)			;4b34
	jp z,_exit_4B48		;4b35   ; s1 = BC; DE = devuelve_letra_v16; if (devuelve_letra_v16[BC] == 0) a 0x4B48
	ld hl,_exit_4B48		;4b38
	push hl			;4b3b
	ld l,c			;4b3c
	ld h,b			;4b3d
	add hl,hl			;4b3e
	ld de,04975h		;4b3f   ; devuelve_letra_v16
	add hl,de			;4b42
	ld e,(hl)			;4b43
	inc hl			;4b44
	ld d,(hl)			;4b45
	push de			;4b46
	ret			;4b47
_exit_4B48:
	pop bc			;4b48
	inc bc			;4b49
	jp _exit_4B21		;4b4a   ; BC = s1+1; a 0x4B21
_exit_4B4D:
	pop hl			;4b4d
	ld a,l			;4b4e
	or h			;4b4f
	jp z,_exit_4B5C		;4b50   ; if (s0 == 0) a 0x4B5C
	ld hl,04beeh		;4b53   ; Primer parametro de unlink: txt_4BEE
	call unlink		;4b56   ; r2 = unlink(txt_4BEE, DE)
	jp _exit_4BE8		;4b59   ; a 0x4BE8
_exit_4B5C:
	ld hl,(049b5h)		;4b5c   ; HL = devuelve_letra_v17
_exit_4B5F:
	ld a,(hl)			;4b5f
	or a			;4b60
	jp z,_exit_4B74		;4b61   ; if (!*HL) a 0x4B74
	ld a,(hl)			;4b64
	cp 00dh		;4b65
	jp z,_exit_4B74		;4b67   ; if (*HL == 13) a 0x4B74
	ld a,(hl)			;4b6a
	cp 00ah		;4b6b
	jp z,_exit_4B74		;4b6d   ; if (*HL == 10) a 0x4B74
	inc hl			;4b70
	jp _exit_4B5F		;4b71   ; HL = HL+1; a 0x4B5F
_exit_4B74:
	xor a			;4b74
	ld (hl),a			;4b75   ; *HL = 0
	ld hl,04797h		;4b76   ; Primer parametro de sin_unidad: devuelve_letra_v3
	call sin_unidad		;4b79   ; r3 = sin_unidad(devuelve_letra_v3)
	ld a,(hl)			;4b7c
	cp 07ch		;4b7d
	jp nz,_exit_4B88		;4b7f   ; if (*r3 != 124'|') a 0x4B88
	ld hl,04797h		;4b82   ; Primer parametro de unlink: devuelve_letra_v3
	call unlink		;4b85   ; unlink(devuelve_letra_v3, DE)
_exit_4B88:
	ld a,(04796h)		;4b88   ; devuelve_letra_v2
	cp 03bh		;4b8b
	jp nz,_exit_4BA8		;4b8d   ; if (devuelve_letra_v2 != 59';') a 0x4BA8
	ld hl,047dbh		;4b90   ; Primer parametro de lee_palabra: devuelve_letra_v9
	call lee_palabra		;4b93   ; lee_palabra(devuelve_letra_v9)
	ld hl,00000h		;4b96
	push hl			;4b99   ; Tercer parametro de execl: 0
	ld hl,(049b5h)		;4b9a   ; devuelve_letra_v17
	push hl			;4b9d   ; Segundo parametro de execl: devuelve_letra_v17
	ld hl,047dbh		;4b9e   ; devuelve_letra_v9
	push hl			;4ba1   ; Primer parametro de execl: devuelve_letra_v9
	call execl		;4ba2   ; execl(devuelve_letra_v9, devuelve_letra_v17, 0)
	pop bc			;4ba5   ; Fuera de la pila: un parametro
	pop bc			;4ba6   ; Fuera de la pila: un parametro
	pop bc			;4ba7   ; Fuera de la pila: un parametro
_exit_4BA8:
	ld a,(04796h)		;4ba8   ; devuelve_letra_v2
	cp 07ch		;4bab
	jp nz,_exit_4BE8		;4bad   ; if (devuelve_letra_v2 != 124'|') a 0x4BE8
	ld hl,047dbh		;4bb0   ; Primer parametro de lee_palabra: devuelve_letra_v9
	call lee_palabra		;4bb3   ; lee_palabra(devuelve_letra_v9)
	ld de,04bech		;4bb6   ; Segundo parametro de rename: al_acabar_v1
	ld hl,047b5h		;4bb9   ; Primer parametro de rename: devuelve_letra_v4
	call rename		;4bbc   ; rename(devuelve_letra_v4, al_acabar_v1)
	ld hl,047b5h		;4bbf   ; Primer parametro de sin_unidad: devuelve_letra_v4
	call sin_unidad		;4bc2   ; sin_unidad(devuelve_letra_v4)
	inc hl			;4bc5
	ld (hl),000h		;4bc6   ; *(r9+1) = 0
	ld de,047b5h		;4bc8   ; De donde: devuelve_letra_v4
	ld hl,04b11h		;4bcb   ; A donde: _exit_v2
	call strcpy		;4bce   ; strcpy(_exit_v2, devuelve_letra_v4)
	ld hl,00000h		;4bd1
	push hl			;4bd4   ; Cuarto parametro de execl: 0
	ld hl,(049b5h)		;4bd5   ; devuelve_letra_v17
	push hl			;4bd8   ; Tercer parametro de execl: devuelve_letra_v17
	ld hl,04b10h		;4bd9   ; _exit_v1
	push hl			;4bdc   ; Segundo parametro de execl: _exit_v1
	ld hl,047dbh		;4bdd   ; devuelve_letra_v9
	push hl			;4be0   ; Primer parametro de execl: devuelve_letra_v9
	call execl		;4be1   ; execl(devuelve_letra_v9, _exit_v1, devuelve_letra_v17, 0)
	pop bc			;4be4   ; Fuera de la pila: un parametro
	pop bc			;4be5   ; Fuera de la pila: un parametro
	pop bc			;4be6   ; Fuera de la pila: un parametro
	pop bc			;4be7   ; Fuera de la pila: un parametro
_exit_4BE8:
	xor a			;4be8
	jp bdos		;4be9   ; vuelve con bdos(0)

; ----------------------------------------------------------------------
; DATOS al_acabar_v1: Variable de al_acabar
;   0x4bec..0x4bee  (2 bytes)
DATA_al_acabar_v1:
	defb 07ch,000h	; 4bec

; ----------------------------------------------------------------------
; DATOS txt_4BEE: "a:$$$.sub"
;   0x4bee..0x4bf8  (10 bytes)
DATA_txt_4BEE:
	defb 061h,03ah,024h,024h,024h,02eh,073h,075h,062h,000h	; 4bee  a:$$$.sub.

; ----------------------------------------------------------------------
; DATOS al_acabar_v2: Datos de al_acabar
;   0x4bf8..0x4bfe  (6 bytes)
DATA_al_acabar_v2:
	defb 021h,001h,000h,0c3h,01ah,04bh	; 4bf8

; ======================================================================
; CODIGO 0x4bfe..0x4c33  (53 bytes)
; ======================================================================


al_acabar:
	ld (047efh),hl		;4bfe   ; devuelve_letra_v10 = HL
	ld bc,00000h		;4c01   ; BC = 0
al_acabar_4C04:
	ld a,c			;4c04
	sub 020h		;4c05
	ld a,b			;4c07
	sbc a,000h		;4c08
	jp nc,al_acabar_4C2F		;4c0a   ; if (BC >= 32) a 0x4C2F
	ld l,c			;4c0d
	ld h,b			;4c0e
	add hl,hl			;4c0f
	ld de,04975h		;4c10   ; devuelve_letra_v16
	add hl,de			;4c13
	ld a,(hl)			;4c14
	inc hl			;4c15
	or (hl)			;4c16
	jp nz,al_acabar_4C2B		;4c17   ; if (devuelve_letra_v16[BC] != 0) a 0x4C2B
	ld hl,(047efh)		;4c1a   ; devuelve_letra_v10
	push hl			;4c1d
	ld l,c			;4c1e
	ld h,b			;4c1f
	add hl,hl			;4c20
	ld de,04975h		;4c21   ; devuelve_letra_v16
	add hl,de			;4c24
	pop de			;4c25
	ld (hl),e			;4c26
	inc hl			;4c27
	ld (hl),d			;4c28   ; devuelve_letra_v16[BC] = devuelve_letra_v10
	ex de,hl			;4c29
	ret			;4c2a
al_acabar_4C2B:
	inc bc			;4c2b
	jp al_acabar_4C04		;4c2c   ; BC = BC+1; a 0x4C04
al_acabar_4C2F:
	ld hl,00000h		;4c2f
	ret			;4c32

; ----------------------------------------------------------------------
; DATOS txt_4C33: "_:|out"
;   0x4c33..0x4c3a  (7 bytes)
DATA_txt_4C33:
	defb 05fh,03ah,07ch,06fh,075h,074h,000h	; 4c33

; ======================================================================
; CODIGO 0x4c3a..0x4da9  (367 bytes)
; ======================================================================


_main:		; Prepara argc y argv, abre la entrada y la salida y llama a principal
	push hl			;4c3a
	ld de,04de8h		;4c3b   ; De donde: txt_4DE8
	ld hl,04797h		;4c3e   ; A donde: devuelve_letra_v3
	call strcpy		;4c41   ; r1 = strcpy(devuelve_letra_v3, txt_4DE8)
	ex de,hl			;4c44
	ld hl,047b5h		;4c45   ; A donde: devuelve_letra_v4
	call strcpy		;4c48   ; strcpy(devuelve_letra_v4, r1)
	ld bc,064f6h		;4c4b   ; Tercer parametro de freopen: free_v5
	ld de,04de6h		;4c4e   ; Segundo parametro de freopen: compara_cadenas_indirecto_v3
	ld hl,047b5h		;4c51   ; Primer parametro de freopen: devuelve_letra_v4
	call freopen		;4c54   ; r3 = freopen(devuelve_letra_v4, compara_cadenas_indirecto_v3, free_v5)
	ld a,l			;4c57
	or h			;4c58
	jp nz,_main_4C66		;4c59   ; s0 = HL; if (r3 != 0) a 0x4C66
	ld hl,04dd3h		;4c5c   ; Primer parametro de mensaje_de_error: txt_4DD3
	call mensaje_de_error		;4c5f   ; mensaje_de_error(txt_4DD3)
	xor a			;4c62   ; Funcion de MSX-DOS: 0
	call bdos		;4c63   ; bdos(0)
_main_4C66:
	ld a,077h		;4c66
	ld (04971h),a		;4c68   ; devuelve_letra_v13 = 119
	xor a			;4c6b
	ld (04972h),a		;4c6c   ; devuelve_letra_v14 = 0
	ld hl,00000h		;4c6f
	ld (04973h),hl		;4c72   ; devuelve_letra_v15 = 0
	inc hl			;4c75
	ld (04973h),hl		;4c76   ; devuelve_letra_v15 = 1
	add hl,hl			;4c79
	ld de,047efh		;4c7a   ; devuelve_letra_v10
	add hl,de			;4c7d
	ld de,04dd2h		;4c7e   ; compara_cadenas_indirecto_v2
	ld (hl),e			;4c81
	inc hl			;4c82
	ld (hl),d			;4c83   ; devuelve_letra_v11 = compara_cadenas_indirecto_v2
	pop hl			;4c84
	ld (049b5h),hl		;4c85   ; devuelve_letra_v17 = s0
_main_4C88:
	call salta_blancos		;4c88   ; r6 = salta_blancos()
	ld l,a			;4c8b
	cp 00ah		;4c8c
	jp z,_main_4D1A		;4c8e   ; L = r6; if (r6 == 10) a 0x4D1A
	ld a,l			;4c91
	cp 03bh		;4c92
	jp z,_main_4D1A		;4c94   ; if ((char)HL == 59';') a 0x4D1A
	ld a,l			;4c97
	cp 07ch		;4c98
	jp z,_main_4D1A		;4c9a   ; if ((char)HL == 124'|') a 0x4D1A
	ld a,l			;4c9d
	cp 03ch		;4c9e
	jp nz,_main_4CAC		;4ca0   ; if ((char)HL != 60'<') a 0x4CAC
	ld hl,04797h		;4ca3   ; Primer parametro de lee_palabra: devuelve_letra_v3
	call lee_palabra		;4ca6   ; r7 = lee_palabra(devuelve_letra_v3)
	jp _main_4C88		;4ca9   ; a 0x4C88
_main_4CAC:
	ld a,l			;4cac
	cp 03eh		;4cad
	jp nz,_main_4CD5		;4caf   ; if ((char)HL != 62'>') a 0x4CD5
	call lee_letra_de_la_linea		;4cb2   ; r8 = lee_letra_de_la_linea()
	ld l,a			;4cb5
	cp 03eh		;4cb6
	jp nz,_main_4CC3		;4cb8   ; L = r8; if (r8 != 62'>') a 0x4CC3
	ld a,061h		;4cbb
	ld (04971h),a		;4cbd   ; devuelve_letra_v13 = 97
	jp _main_4CCC		;4cc0   ; a 0x4CCC
_main_4CC3:
	ld a,l			;4cc3   ; Primer parametro de devuelve_letra: (char)HL
	call devuelve_letra		;4cc4   ; devuelve_letra((char)HL)
	ld a,077h		;4cc7
	ld (04971h),a		;4cc9   ; devuelve_letra_v13 = 119
_main_4CCC:
	ld hl,047b5h		;4ccc   ; Primer parametro de lee_palabra: devuelve_letra_v4
	call lee_palabra		;4ccf   ; r10 = lee_palabra(devuelve_letra_v4)
	jp _main_4C88		;4cd2   ; a 0x4C88
_main_4CD5:
	ld a,l			;4cd5   ; Primer parametro de devuelve_letra: (char)HL
	call devuelve_letra		;4cd6   ; devuelve_letra((char)HL)
	ld hl,048f1h		;4cd9   ; Primer parametro de lee_palabra: devuelve_letra_v12
	call lee_palabra		;4cdc   ; lee_palabra(devuelve_letra_v12)
	ld hl,(04973h)		;4cdf   ; devuelve_letra_v15
	add hl,hl			;4ce2
	ld de,047f1h		;4ce3   ; devuelve_letra_v11
	add hl,de			;4ce6
	ld c,l			;4ce7   ; Tercer parametro de expande_comodines: devuelve_letra_v11+devuelve_letra_v15*2
	ld b,h			;4ce8
	ld de,00080h		;4ce9
	ld hl,(04973h)		;4cec   ; devuelve_letra_v15
	ld a,e			;4cef
	sub l			;4cf0
	ld e,a			;4cf1   ; Segundo parametro de expande_comodines: 128-devuelve_letra_v15
	ld a,d			;4cf2
	sbc a,h			;4cf3
	ld d,a			;4cf4
	ld hl,048f1h		;4cf5   ; Primer parametro de expande_comodines: devuelve_letra_v12
	call expande_comodines		;4cf8   ; r13 = expande_comodines(devuelve_letra_v12, 128-devuelve_letra_v15, devuelve_letra_v11+devuelve_letra_v15*2)
	ex de,hl			;4cfb
	ld a,e			;4cfc
	and d			;4cfd
	inc a			;4cfe
	jp nz,_main_4D10		;4cff   ; DE = r13; if (DE != -1) a 0x4D10
	push de			;4d02
	ld hl,04dc5h		;4d03   ; Primer parametro de mensaje_de_error: txt_4DC5
	call mensaje_de_error		;4d06   ; mensaje_de_error(txt_4DC5)
	ld hl,00001h		;4d09   ; Primer parametro de _exit: 1
	call _exit		;4d0c   ; _exit(1)
	pop de			;4d0f
_main_4D10:
	ld hl,(04973h)		;4d10   ; devuelve_letra_v15
	add hl,de			;4d13
	ld (04973h),hl		;4d14   ; devuelve_letra_v15 += DE
	jp _main_4C88		;4d17   ; a 0x4C88
_main_4D1A:
	ld a,l			;4d1a
	ld (04796h),a		;4d1b   ; devuelve_letra_v2 = (char)HL
	ld a,l			;4d1e
	cp 07ch		;4d1f
	jp nz,_main_4D54		;4d21   ; if ((char)HL != 124'|') a 0x4D54
	call lee_letra_de_la_linea		;4d24   ; r16 = lee_letra_de_la_linea()
	ld l,a			;4d27
	or 020h		;4d28
	cp 061h		;4d2a
	jp c,_main_4D47		;4d2c   ; L = r16; if ((r16|32) < 97'a') a 0x4D47
	ld a,l			;4d2f
	or 020h		;4d30
	cp 071h		;4d32
	jp nc,_main_4D47		;4d34   ; if (((char)HL|32) >= 113'q') a 0x4D47
	ld a,l			;4d37
	ld (04c33h),a		;4d38   ; txt_4C33 = (char)HL
	ld de,04c33h		;4d3b   ; De donde: txt_4C33
	ld hl,047b5h		;4d3e   ; A donde: devuelve_letra_v4
	call strcpy		;4d41   ; r17 = strcpy(devuelve_letra_v4, txt_4C33)
	jp _main_4D54		;4d44   ; a 0x4D54
_main_4D47:
	ld a,l			;4d47   ; Primer parametro de devuelve_letra: (char)HL
	call devuelve_letra		;4d48   ; devuelve_letra((char)HL)
	ld de,04c35h		;4d4b   ; De donde: v4C35
	ld hl,047b5h		;4d4e   ; A donde: devuelve_letra_v4
	call strcpy		;4d51   ; strcpy(devuelve_letra_v4, v4C35)
_main_4D54:
	ld bc,064d8h		;4d54   ; Tercer parametro de freopen: free_v3
	ld de,04dc3h		;4d57   ; Segundo parametro de freopen: compara_cadenas_indirecto_v1
	ld hl,04797h		;4d5a   ; Primer parametro de freopen: devuelve_letra_v3
	call freopen		;4d5d   ; r20 = freopen(devuelve_letra_v3, compara_cadenas_indirecto_v1, free_v3)
	ld a,l			;4d60
	or h			;4d61
	jp nz,_main_4D77		;4d62   ; if (r20 != 0) a 0x4D77
	ld hl,04db6h		;4d65   ; Primer parametro de mensaje_de_error: txt_4DB6
	call mensaje_de_error		;4d68   ; mensaje_de_error(txt_4DB6)
	ld hl,04797h		;4d6b   ; Primer parametro de mensaje_de_error: devuelve_letra_v3
	call mensaje_de_error		;4d6e   ; mensaje_de_error(devuelve_letra_v3)
	ld hl,00001h		;4d71   ; Primer parametro de _exit: 1
	call _exit		;4d74   ; _exit(1)
_main_4D77:
	ld bc,064e7h		;4d77   ; Tercer parametro de freopen: free_v4
	ld de,04971h		;4d7a   ; Segundo parametro de freopen: devuelve_letra_v13
	ld hl,047b5h		;4d7d   ; Primer parametro de freopen: devuelve_letra_v4
	call freopen		;4d80   ; r24 = freopen(devuelve_letra_v4, devuelve_letra_v13, free_v4)
	ld a,l			;4d83
	or h			;4d84
	jp nz,_main_4D9A		;4d85   ; if (r24 != 0) a 0x4D9A
	ld hl,04da9h		;4d88   ; Primer parametro de mensaje_de_error: txt_4DA9
	call mensaje_de_error		;4d8b   ; mensaje_de_error(txt_4DA9)
	ld hl,047b5h		;4d8e   ; Primer parametro de mensaje_de_error: devuelve_letra_v4
	call mensaje_de_error		;4d91   ; mensaje_de_error(devuelve_letra_v4)
	ld hl,00001h		;4d94   ; Primer parametro de _exit: 1
	call _exit		;4d97   ; _exit(1)
_main_4D9A:
	ld de,047f1h		;4d9a   ; devuelve_letra_v11
	ld hl,(04973h)		;4d9d   ; devuelve_letra_v15
	call principal		;4da0   ; r28 = principal()
	ld hl,00000h		;4da3
	jp _exit		;4da6   ; vuelve con _exit(0)

; ----------------------------------------------------------------------
; DATOS txt_4DA9: "can't make: "
;   0x4da9..0x4db6  (13 bytes)
DATA_txt_4DA9:
	defb 063h,061h,06eh,027h,074h,020h,06dh,061h,06bh,065h,03ah,020h,000h	; 4da9  can't make: .

; ----------------------------------------------------------------------
; DATOS txt_4DB6: "can't open: "
;   0x4db6..0x4dc3  (13 bytes)
DATA_txt_4DB6:
	defb 063h,061h,06eh,027h,074h,020h,06fh,070h,065h,06eh,03ah,020h,000h	; 4db6  can't open: .

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v1: Variable de compara_cadenas_indirecto
;   0x4dc3..0x4dc5  (2 bytes)
DATA_compara_cadenas_indirecto_v1:
	defb 072h,000h	; 4dc3

; ----------------------------------------------------------------------
; DATOS txt_4DC5: "can't expand"
;   0x4dc5..0x4dd2  (13 bytes)
DATA_txt_4DC5:
	defb 063h,061h,06eh,027h,074h,020h,065h,078h,070h,061h,06eh,064h,000h	; 4dc5  can't expand.

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v2: Variable de compara_cadenas_indirecto
;   0x4dd2..0x4dd3  (1 bytes)
DATA_compara_cadenas_indirecto_v2:
	defb 000h	; 4dd2

; ----------------------------------------------------------------------
; DATOS txt_4DD3: "can't open: stderr"
;   0x4dd3..0x4de6  (19 bytes)
DATA_txt_4DD3:
	defb 063h,061h,06eh,027h,074h,020h,06fh,070h,065h,06eh,03ah,020h,073h,074h,064h,065h	; 4dd3  can't open: stde
	defb 072h,072h,000h	; 4de3

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v3: Variable de compara_cadenas_indirecto
;   0x4de6..0x4de8  (2 bytes)
DATA_compara_cadenas_indirecto_v3:
	defb 077h,000h	; 4de6

; ----------------------------------------------------------------------
; DATOS txt_4DE8: "CON:"
;   0x4de8..0x4ded  (5 bytes)
DATA_txt_4DE8:
	defb 043h,04fh,04eh,03ah,000h	; 4de8

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v4: Variable de compara_cadenas_indirecto
;   0x4ded..0x4def  (2 bytes)
DATA_compara_cadenas_indirecto_v4:
	defb 000h,000h	; 4ded

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v5: Variable de compara_cadenas_indirecto
;   0x4def..0x4df0  (1 bytes)
DATA_compara_cadenas_indirecto_v5:
	defb 000h	; 4def

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v6: Variable de compara_cadenas_indirecto
;   0x4df0..0x4df1  (1 bytes)
DATA_compara_cadenas_indirecto_v6:
	defb 000h	; 4df0

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v7: Variable de compara_cadenas_indirecto
;   0x4df1..0x4df3  (2 bytes)
DATA_compara_cadenas_indirecto_v7:
	defb 000h,000h	; 4df1

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v8: Datos de compara_cadenas_indirecto
;   0x4df3..0x4e07  (20 bytes)
DATA_compara_cadenas_indirecto_v8:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4df3  ................
	defb 000h,000h,000h,000h	; 4e03

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v9: Variable de compara_cadenas_indirecto
;   0x4e07..0x4e09  (2 bytes)
DATA_compara_cadenas_indirecto_v9:
	defb 000h,000h	; 4e07

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v10: Variable de compara_cadenas_indirecto
;   0x4e09..0x4e0b  (2 bytes)
DATA_compara_cadenas_indirecto_v10:
	defb 000h,000h	; 4e09

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v11: Variable de compara_cadenas_indirecto
;   0x4e0b..0x4e0c  (1 bytes)
DATA_compara_cadenas_indirecto_v11:
	defb 000h	; 4e0b

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v12: Variable de compara_cadenas_indirecto
;   0x4e0c..0x4e0e  (2 bytes)
DATA_compara_cadenas_indirecto_v12:
	defb 000h,000h	; 4e0c

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v13: Variable de compara_cadenas_indirecto
;   0x4e0e..0x4e10  (2 bytes)
DATA_compara_cadenas_indirecto_v13:
	defb 000h,000h	; 4e0e

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v14: Variable de compara_cadenas_indirecto
;   0x4e10..0x4e12  (2 bytes)
DATA_compara_cadenas_indirecto_v14:
	defb 000h,000h	; 4e10

; ======================================================================
; CODIGO 0x4e12..0x4f93  (385 bytes)
; ======================================================================


compara_cadenas_indirecto:
	ld (04dedh),hl		;4e12   ; compara_cadenas_indirecto_v4 = HL
	ex de,hl			;4e15
	ld e,(hl)			;4e16
	inc hl			;4e17
	ld d,(hl)			;4e18
	ld hl,(04dedh)		;4e19   ; compara_cadenas_indirecto_v4
	ld a,(hl)			;4e1c
	inc hl			;4e1d
	ld h,(hl)			;4e1e
	ld l,a			;4e1f
	jp strcpy_6903		;4e20   ; -> f6903
casa_letra:
	ld (04df1h),hl		;4e23   ; compara_cadenas_indirecto_v7 = HL
	ld a,e			;4e26   ; Letra: E
	ld (04df0h),a		;4e27   ; compara_cadenas_indirecto_v6 = E
	call tolower		;4e2a   ; tolower(E)
	ld (04df0h),a		;4e2d   ; compara_cadenas_indirecto_v6 = r1
	ld hl,(04df1h)		;4e30   ; compara_cadenas_indirecto_v7
	ld a,(hl)			;4e33
	cp 0bfh		;4e34
	jp nz,casa_letra_4E51		;4e36   ; if (*compara_cadenas_indirecto_v7 != 191) a 0x4E51
	ld a,(04df0h)		;4e39   ; compara_cadenas_indirecto_v6
	or a			;4e3c
	jp z,casa_letra_4E48		;4e3d   ; if (!compara_cadenas_indirecto_v6) a 0x4E48
	ld a,(04df0h)		;4e40   ; compara_cadenas_indirecto_v6
	cp 02eh		;4e43
	jp nz,casa_letra_4E4C		;4e45   ; if (compara_cadenas_indirecto_v6 != 46'.') a 0x4E4C
casa_letra_4E48:
	ld hl,00000h		;4e48
	ret			;4e4b   ; vuelve con 0
casa_letra_4E4C:
	ld hl,(04df1h)		;4e4c   ; compara_cadenas_indirecto_v7
	inc hl			;4e4f
	ret			;4e50   ; vuelve con compara_cadenas_indirecto_v7+1
casa_letra_4E51:
	ld hl,(04df1h)		;4e51   ; compara_cadenas_indirecto_v7
	ld a,(hl)			;4e54
	cp 0dbh		;4e55
	jp nz,casa_letra_4ED7		;4e57   ; if (*compara_cadenas_indirecto_v7 != 219) a 0x4ED7
	xor a			;4e5a
	ld (04defh),a		;4e5b   ; compara_cadenas_indirecto_v5 = 0
casa_letra_4E5E:
	ld hl,(04df1h)		;4e5e   ; compara_cadenas_indirecto_v7
	ld a,(hl)			;4e61
	or a			;4e62
	jp z,casa_letra_4EC8		;4e63   ; if (!*compara_cadenas_indirecto_v7) a 0x4EC8
	ld hl,(04df1h)		;4e66   ; compara_cadenas_indirecto_v7
	ld a,(hl)			;4e69   ; Letra: *compara_cadenas_indirecto_v7
	inc hl			;4e6a
	ld (04df1h),hl		;4e6b   ; compara_cadenas_indirecto_v7++
	call tolower		;4e6e   ; r2 = tolower(*compara_cadenas_indirecto_v7)
	ld e,a			;4e71
	cp 05dh		;4e72
	jp z,casa_letra_4EC8		;4e74   ; E = r2; if (r2 == 93']') a 0x4EC8
	ld hl,(04df1h)		;4e77   ; compara_cadenas_indirecto_v7
	ld a,(hl)			;4e7a
	cp 02dh		;4e7b
	jp nz,casa_letra_4EB9		;4e7d   ; if (*compara_cadenas_indirecto_v7 != 45'-') a 0x4EB9
	ld hl,(04df1h)		;4e80   ; compara_cadenas_indirecto_v7
	inc hl			;4e83
	ld a,(hl)			;4e84
	or a			;4e85
	jp z,casa_letra_4EB9		;4e86   ; if (!*(compara_cadenas_indirecto_v7+1)) a 0x4EB9
	ld hl,(04df1h)		;4e89   ; compara_cadenas_indirecto_v7
	inc hl			;4e8c
	ld a,(hl)			;4e8d
	cp 05dh		;4e8e
	jp z,casa_letra_4EB9		;4e90   ; if (*(compara_cadenas_indirecto_v7+1) == 93']') a 0x4EB9
	ld a,(04df0h)		;4e93   ; compara_cadenas_indirecto_v6
	cp e			;4e96
	jp c,casa_letra_4EAE		;4e97   ; if (compara_cadenas_indirecto_v6 < (char)DE) a 0x4EAE
	ld hl,(04df1h)		;4e9a   ; compara_cadenas_indirecto_v7
	inc hl			;4e9d
	ld a,(hl)			;4e9e   ; Letra: *(compara_cadenas_indirecto_v7+1)
	call tolower		;4e9f   ; r3 = tolower(*(compara_cadenas_indirecto_v7+1))
	ld hl,04df0h		;4ea2   ; compara_cadenas_indirecto_v6
	cp (hl)			;4ea5
	jp c,casa_letra_4EAE		;4ea6   ; if (r3 < compara_cadenas_indirecto_v6) a 0x4EAE
	ld a,001h		;4ea9
	ld (04defh),a		;4eab   ; compara_cadenas_indirecto_v5 = 1
casa_letra_4EAE:
	ld hl,(04df1h)		;4eae   ; compara_cadenas_indirecto_v7
	inc hl			;4eb1
	inc hl			;4eb2
	ld (04df1h),hl		;4eb3   ; compara_cadenas_indirecto_v7 += 2
	jp casa_letra_4E5E		;4eb6   ; a 0x4E5E
casa_letra_4EB9:
	ld a,(04df0h)		;4eb9   ; compara_cadenas_indirecto_v6
	cp e			;4ebc
	jp nz,casa_letra_4E5E		;4ebd   ; if (compara_cadenas_indirecto_v6 != (char)DE) a 0x4E5E
	ld a,001h		;4ec0
	ld (04defh),a		;4ec2   ; compara_cadenas_indirecto_v5 = 1
	jp casa_letra_4E5E		;4ec5   ; a 0x4E5E
casa_letra_4EC8:
	ld a,(04defh)		;4ec8   ; compara_cadenas_indirecto_v5
	or a			;4ecb
	jp z,casa_letra_4ED3		;4ecc   ; if (!compara_cadenas_indirecto_v5) a 0x4ED3
	ld hl,(04df1h)		;4ecf   ; compara_cadenas_indirecto_v7
	ret			;4ed2   ; vuelve con compara_cadenas_indirecto_v7
casa_letra_4ED3:
	ld hl,00000h		;4ed3
	ret			;4ed6   ; vuelve con 0
casa_letra_4ED7:
	ld hl,(04df1h)		;4ed7   ; compara_cadenas_indirecto_v7
	ld a,(hl)			;4eda   ; Letra: *compara_cadenas_indirecto_v7
	call tolower		;4edb   ; r4 = tolower(*compara_cadenas_indirecto_v7)
	ld hl,04df0h		;4ede   ; compara_cadenas_indirecto_v6
	cp (hl)			;4ee1
	jp nz,casa_letra_4EEA		;4ee2   ; if (r4 != compara_cadenas_indirecto_v6) a 0x4EEA
	ld hl,(04df1h)		;4ee5   ; compara_cadenas_indirecto_v7
	inc hl			;4ee8
	ret			;4ee9   ; vuelve con compara_cadenas_indirecto_v7+1
casa_letra_4EEA:
	ld hl,00000h		;4eea
	ret			;4eed   ; vuelve con 0
casa_nombre:
	push hl			;4eee
	push de			;4eef
	push bc			;4ef0   ; s0 = HL; s1 = DE; s2 = BC
casa_nombre_4EF1:
	call pila_6		;4ef1
	ld a,(hl)			;4ef4
	or a			;4ef5
	jp z,casa_nombre_4F6F		;4ef6   ; if (!*s0) a 0x4F6F
	call pila_6		;4ef9
	ld a,(hl)			;4efc
	cp 0aah		;4efd
	jp nz,casa_nombre_4F4D		;4eff   ; if (*s0 != 170) a 0x4F4D
	call pila_4		;4f02
	pop de			;4f05
	push hl			;4f06   ; s2 = s1
casa_nombre_4F07:
	pop hl			;4f07
	push hl			;4f08
	ld a,(hl)			;4f09
	or a			;4f0a
	jp z,casa_nombre_4F1E		;4f0b   ; if (!*s2) a 0x4F1E
	pop hl			;4f0e
	push hl			;4f0f
	ld a,(hl)			;4f10
	cp 02eh		;4f11
	jp z,casa_nombre_4F1E		;4f13   ; if (*s2 == 46'.') a 0x4F1E
	pop hl			;4f16
	push hl			;4f17
	inc hl			;4f18
	pop de			;4f19
	push hl			;4f1a
	jp casa_nombre_4F07		;4f1b   ; s2 = s2+1; a 0x4F07
casa_nombre_4F1E:
	call pila_4		;4f1e
	push hl			;4f21
	call pila_4		;4f22
	pop de			;4f25
	ld a,l			;4f26
	sub e			;4f27
	ld a,h			;4f28
	sbc a,d			;4f29
	jp c,casa_nombre_4F49		;4f2a   ; if (s2 < s1u) a 0x4F49
	pop hl			;4f2d
	push hl			;4f2e
	push hl			;4f2f
	call pila_10		;4f30
	inc hl			;4f33   ; Primer parametro de casa_nombre: arg3+1
	pop de			;4f34   ; Segundo parametro de casa_nombre: s2
	call casa_nombre		;4f35   ; r1 = casa_nombre(arg3+1, s2, BC)
	or a			;4f38
	jp z,casa_nombre_4F41		;4f39   ; if (!r1) a 0x4F41
	ld a,001h		;4f3c
	jp casa_nombre_4F8F		;4f3e   ; A = 1; a 0x4F8F
casa_nombre_4F41:
	pop hl			;4f41
	push hl			;4f42
	dec hl			;4f43
	pop de			;4f44
	push hl			;4f45
	jp casa_nombre_4F1E		;4f46   ; s2 = s2-1; a 0x4F1E
casa_nombre_4F49:
	xor a			;4f49
	jp casa_nombre_4F8F		;4f4a   ; A = 0; a 0x4F8F
casa_nombre_4F4D:
	call pila_4		;4f4d
	ld l,(hl)			;4f50   ; Primer parametro de casa_letra: arg3
	push hl			;4f51
	call pila_10		;4f52
	pop de			;4f55   ; Segundo parametro de casa_letra: *s1
	call casa_letra		;4f56   ; r2 = casa_letra(arg3, *s1)
	call mete_en_pila_6		;4f59   ; pila[4] = r2
	ld a,l			;4f5c
	or h			;4f5d
	jp nz,casa_nombre_4F65		;4f5e   ; s0 = r2; if (r2 != 0) a 0x4F65
	xor a			;4f61
	jp casa_nombre_4F8F		;4f62   ; A = 0; a 0x4F8F
casa_nombre_4F65:
	call pila_4		;4f65
	inc hl			;4f68
	call mete_en_pila_4		;4f69   ; pila[2] = s1+1
	jp casa_nombre_4EF1		;4f6c   ; s1 = s1+1; a 0x4EF1
casa_nombre_4F6F:
	call pila_4		;4f6f
	ld a,(hl)			;4f72
	or a			;4f73
	jp z,casa_nombre_4F89		;4f74   ; if (!*s1) a 0x4F89
	call pila_4		;4f77
	ld a,(hl)			;4f7a
	cp 02eh		;4f7b
	jp nz,casa_nombre_4F8E		;4f7d   ; if (*s1 != 46'.') a 0x4F8E
	call pila_4		;4f80
	inc hl			;4f83
	ld a,(hl)			;4f84
	or a			;4f85
	jp nz,casa_nombre_4F8E		;4f86   ; if (*(s1+1)) a 0x4F8E
casa_nombre_4F89:
	ld a,001h		;4f89
	jp casa_nombre_4F8F		;4f8b   ; A = 1; a 0x4F8F
casa_nombre_4F8E:
	xor a			;4f8e   ; A = 0
casa_nombre_4F8F:
	pop bc			;4f8f
	pop bc			;4f90
	pop bc			;4f91
	ret			;4f92   ; vuelve con A

; ----------------------------------------------------------------------
; DATOS expande_comodines_v1: Datos de expande_comodines
;   0x4f93..0x4fb9  (38 bytes)
DATA_expande_comodines_v1:
	defb 000h,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,000h,000h,000h,000h	; 4f93  .???????????....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4fa3  ................
	defb 000h,000h,000h,000h,000h,000h	; 4fb3

; ======================================================================
; CODIGO 0x4fb9..0x51ba  (513 bytes)
; ======================================================================


expande_comodines:
	ld (04e10h),hl		;4fb9   ; compara_cadenas_indirecto_v14 = HL
	ex de,hl			;4fbc
	ld (04e0eh),hl		;4fbd   ; compara_cadenas_indirecto_v13 = DE
	ld l,c			;4fc0
	ld h,b			;4fc1
	ld (04e0ch),hl		;4fc2   ; compara_cadenas_indirecto_v12 = BC
	ld hl,0ff80h		;4fc5
	add hl,sp			;4fc8
	ld sp,hl			;4fc9
	ld hl,(04e10h)		;4fca   ; compara_cadenas_indirecto_v14
	ld (04e09h),hl		;4fcd   ; compara_cadenas_indirecto_v10 = compara_cadenas_indirecto_v14; DE = HL
expande_comodines_4FD0:
	ld hl,(04e09h)		;4fd0   ; compara_cadenas_indirecto_v10
	ld a,(hl)			;4fd3
	or a			;4fd4
	jp z,expande_comodines_4FEB		;4fd5   ; if (!*compara_cadenas_indirecto_v10) a 0x4FEB
	ld hl,(04e09h)		;4fd8   ; compara_cadenas_indirecto_v10
	ld a,(hl)			;4fdb
	and 080h		;4fdc
	jp nz,expande_comodines_4FEB		;4fde   ; if ((*compara_cadenas_indirecto_v10&128)) a 0x4FEB
	ld hl,(04e09h)		;4fe1   ; compara_cadenas_indirecto_v10
	inc hl			;4fe4
	ld (04e09h),hl		;4fe5   ; compara_cadenas_indirecto_v10++
	jp expande_comodines_4FD0		;4fe8   ; a 0x4FD0
expande_comodines_4FEB:
	ld hl,(04e09h)		;4feb   ; compara_cadenas_indirecto_v10
	ld a,(hl)			;4fee
	and 080h		;4fef
	jp z,expande_comodines_516A		;4ff1   ; if (!(*compara_cadenas_indirecto_v10&128)) a 0x516A
	ld hl,(04e10h)		;4ff4   ; compara_cadenas_indirecto_v14
	ld a,(hl)			;4ff7
	or a			;4ff8
	jp z,expande_comodines_5020		;4ff9   ; if (!*compara_cadenas_indirecto_v14) a 0x5020
	ld hl,(04e10h)		;4ffc   ; compara_cadenas_indirecto_v14
	inc hl			;4fff
	ld a,(hl)			;5000
	cp 03ah		;5001
	jp nz,expande_comodines_5020		;5003   ; if (*(compara_cadenas_indirecto_v14+1) != 58':') a 0x5020
	ld hl,(04e10h)		;5006   ; compara_cadenas_indirecto_v14
	ld a,(hl)			;5009   ; Letra: *compara_cadenas_indirecto_v14
	call toupper		;500a   ; r1 = toupper(*compara_cadenas_indirecto_v14)
	add a,0c0h		;500d
	cp 011h		;500f
	jp c,expande_comodines_501A		;5011   ; A = r1-64; if ((r1-64) < 17) a 0x501A
	ld hl,0ffffh		;5014
	jp expande_comodines_51B2		;5017   ; HL = -1; a 0x51B2
expande_comodines_501A:
	ld (04f93h),a		;501a   ; expande_comodines_v1 = A
	jp expande_comodines_5024		;501d   ; a 0x5024
expande_comodines_5020:
	xor a			;5020
	ld (04f93h),a		;5021   ; expande_comodines_v1 = 0
expande_comodines_5024:
	ld hl,00000h		;5024
	ld (04e07h),hl		;5027   ; compara_cadenas_indirecto_v9 = 0
	ld hl,00000h		;502a
	add hl,sp			;502d
	ex de,hl			;502e
	ld a,01ah		;502f   ; Funcion de MSX-DOS: 26
	call bdos		;5031   ; bdos(26)
	ld de,04f93h		;5034   ; expande_comodines_v1
	ld a,011h		;5037   ; Funcion de MSX-DOS: 17
	call bdos		;5039   ; bdos(17)
	ld (04e0bh),a		;503c   ; compara_cadenas_indirecto_v11 = r3
expande_comodines_503F:
	ld a,(04e0bh)		;503f   ; compara_cadenas_indirecto_v11
	cp 0ffh		;5042
	jp z,expande_comodines_513C		;5044   ; if (compara_cadenas_indirecto_v11 == 255) a 0x513C
	ld hl,04df3h		;5047   ; compara_cadenas_indirecto_v8
	ld (04e09h),hl		;504a   ; compara_cadenas_indirecto_v10 = compara_cadenas_indirecto_v8
	ld a,(04f93h)		;504d   ; expande_comodines_v1
	or a			;5050
	jp z,expande_comodines_5067		;5051   ; if (!expande_comodines_v1) a 0x5067
	ld a,(04f93h)		;5054   ; expande_comodines_v1
	add a,040h		;5057
	ld hl,(04e09h)		;5059   ; compara_cadenas_indirecto_v10
	ld (hl),a			;505c   ; *compara_cadenas_indirecto_v10 = expande_comodines_v1+64
	inc hl			;505d
	ld (04e09h),hl		;505e   ; compara_cadenas_indirecto_v10++
	ld (hl),03ah		;5061   ; *(compara_cadenas_indirecto_v10+1) = 58
	inc hl			;5063
	ld (04e09h),hl		;5064   ; compara_cadenas_indirecto_v10 += 2
expande_comodines_5067:
	ld bc,00000h		;5067   ; BC = 0
expande_comodines_506A:
	ld l,c			;506a
	ld h,b			;506b
	ld de,00008h		;506c
	call compara_con_signo		;506f
	jp nc,expande_comodines_509A		;5072   ; DE = 8; if (BC >= 8) a 0x509A
	ld hl,04e0bh		;5075   ; compara_cadenas_indirecto_v11
	ld l,(hl)			;5078
	ld h,000h		;5079
	add hl,hl			;507b
	add hl,hl			;507c
	add hl,hl			;507d
	add hl,hl			;507e
	add hl,hl			;507f
	ex de,hl			;5080
	ld hl,00000h		;5081
	add hl,sp			;5084
	add hl,de			;5085
	inc hl			;5086
	add hl,bc			;5087
	ld a,(hl)			;5088
	cp 020h		;5089
	jp z,expande_comodines_509A		;508b   ; A = *(&s0+compara_cadenas_indirecto_v11*32+BC+1); if (*(&s0+compara_cadenas_indirecto_v11*32+BC+1) == 32) a 0x509A
	ld hl,(04e09h)		;508e   ; compara_cadenas_indirecto_v10
	ld (hl),a			;5091   ; *compara_cadenas_indirecto_v10 = A
	inc hl			;5092
	ld (04e09h),hl		;5093   ; compara_cadenas_indirecto_v10++
	inc bc			;5096
	jp expande_comodines_506A		;5097   ; BC = BC+1; a 0x506A
expande_comodines_509A:
	ld hl,(04e09h)		;509a   ; compara_cadenas_indirecto_v10
	ld (hl),02eh		;509d   ; *compara_cadenas_indirecto_v10 = 46
	inc hl			;509f
	ld (04e09h),hl		;50a0   ; compara_cadenas_indirecto_v10++
	ld bc,00000h		;50a3   ; BC = 0
expande_comodines_50A6:
	ld l,c			;50a6
	ld h,b			;50a7
	ld de,00003h		;50a8
	call compara_con_signo		;50ab
	jp nc,expande_comodines_50D9		;50ae   ; DE = 3; if (BC >= 3) a 0x50D9
	ld hl,04e0bh		;50b1   ; compara_cadenas_indirecto_v11
	ld l,(hl)			;50b4
	ld h,000h		;50b5
	add hl,hl			;50b7
	add hl,hl			;50b8
	add hl,hl			;50b9
	add hl,hl			;50ba
	add hl,hl			;50bb
	ex de,hl			;50bc
	ld hl,00000h		;50bd
	add hl,sp			;50c0
	add hl,de			;50c1
	ld de,00009h		;50c2
	add hl,de			;50c5
	add hl,bc			;50c6
	ld a,(hl)			;50c7
	cp 020h		;50c8
	jp z,expande_comodines_50D9		;50ca   ; A = *(&s0+compara_cadenas_indirecto_v11*32+BC+9); if (*(&s0+compara_cadenas_indirecto_v11*32+BC+9) == 32) a 0x50D9
	ld hl,(04e09h)		;50cd   ; compara_cadenas_indirecto_v10
	ld (hl),a			;50d0   ; *compara_cadenas_indirecto_v10 = A
	inc hl			;50d1
	ld (04e09h),hl		;50d2   ; compara_cadenas_indirecto_v10++
	inc bc			;50d5
	jp expande_comodines_50A6		;50d6   ; BC = BC+1; a 0x50A6
expande_comodines_50D9:
	ld hl,(04e09h)		;50d9   ; compara_cadenas_indirecto_v10
	ld (hl),000h		;50dc   ; *compara_cadenas_indirecto_v10 = 0
	inc hl			;50de
	ld (04e09h),hl		;50df   ; compara_cadenas_indirecto_v10++
	ld de,04df3h		;50e2   ; Segundo parametro de casa_nombre: compara_cadenas_indirecto_v8
	ld hl,(04e10h)		;50e5   ; Primer parametro de casa_nombre: compara_cadenas_indirecto_v14
	call casa_nombre		;50e8   ; r4 = casa_nombre(compara_cadenas_indirecto_v14, compara_cadenas_indirecto_v8, BC)
	or a			;50eb
	jp z,expande_comodines_5131		;50ec   ; if (!r4) a 0x5131
	ld hl,(04e0eh)		;50ef   ; compara_cadenas_indirecto_v13
	ex de,hl			;50f2
	ld hl,(04e07h)		;50f3   ; compara_cadenas_indirecto_v9
	call compara_con_signo		;50f6
	jp nc,expande_comodines_513C		;50f9   ; DE = compara_cadenas_indirecto_v13; if (compara_cadenas_indirecto_v9 >= DE) a 0x513C
	ld hl,(04e09h)		;50fc   ; compara_cadenas_indirecto_v10
	ld de,04df3h		;50ff   ; Segundo parametro de sbrk: compara_cadenas_indirecto_v8
	ld a,l			;5102
	sub e			;5103
	ld l,a			;5104   ; Primer parametro de sbrk: 0xB20D+compara_cadenas_indirecto_v10
	ld a,h			;5105
	sbc a,d			;5106
	ld h,a			;5107
	call sbrk		;5108   ; r5 = sbrk(0xB20D+compara_cadenas_indirecto_v10, compara_cadenas_indirecto_v8)
	ld (04e09h),hl		;510b   ; compara_cadenas_indirecto_v10 = r5
	ld a,l			;510e
	and h			;510f
	inc a			;5110
	jp z,expande_comodines_513C		;5111   ; if (r5 == -1) a 0x513C
	ld de,04df3h		;5114   ; De donde: compara_cadenas_indirecto_v8
	ld hl,(04e09h)		;5117   ; A donde: compara_cadenas_indirecto_v10
	call strcpy		;511a   ; strcpy(compara_cadenas_indirecto_v10, compara_cadenas_indirecto_v8)
	ld c,l			;511d
	ld b,h			;511e
	ld hl,(04e07h)		;511f   ; compara_cadenas_indirecto_v9
	inc hl			;5122
	ld (04e07h),hl		;5123   ; compara_cadenas_indirecto_v9++
	add hl,hl			;5126
	dec hl			;5127
	dec hl			;5128
	ex de,hl			;5129
	ld hl,(04e0ch)		;512a   ; compara_cadenas_indirecto_v12
	add hl,de			;512d
	ld (hl),c			;512e
	inc hl			;512f
	ld (hl),b			;5130   ; *(int*)(compara_cadenas_indirecto_v12+(compara_cadenas_indirecto_v9+(compara_cadenas_indirecto_v9+1))-1) = r6
expande_comodines_5131:
	ld a,012h		;5131   ; Funcion de MSX-DOS: 18
	call bdos		;5133   ; r7 = bdos(18)
	ld (04e0bh),a		;5136   ; compara_cadenas_indirecto_v11 = r7
	jp expande_comodines_503F		;5139   ; a 0x503F
expande_comodines_513C:
	ld a,(04e0bh)		;513c   ; compara_cadenas_indirecto_v11
	cp 0ffh		;513f
	jp z,expande_comodines_514A		;5141   ; if (compara_cadenas_indirecto_v11 == 255) a 0x514A
	ld hl,0ffffh		;5144
	jp expande_comodines_51B2		;5147   ; HL = -1; a 0x51B2
expande_comodines_514A:
	ld hl,04e12h		;514a   ; La rutina compara_cadenas_indirecto
	push hl			;514d   ; Cuarto parametro de qsort: &compara_cadenas_indirecto
	ld bc,00002h		;514e   ; Tercer parametro de qsort: 2
	ld hl,(04e07h)		;5151   ; Segundo parametro de qsort: compara_cadenas_indirecto_v9
	ex de,hl			;5154
	ld hl,(04e0ch)		;5155   ; Primer parametro de qsort: compara_cadenas_indirecto_v12
	call qsort		;5158   ; qsort(compara_cadenas_indirecto_v12, compara_cadenas_indirecto_v9, 2, &compara_cadenas_indirecto)
	pop bc			;515b   ; Fuera de la pila: un parametro
	ld hl,(04e07h)		;515c   ; compara_cadenas_indirecto_v9
	ld a,l			;515f
	or h			;5160
	jp z,expande_comodines_516A		;5161   ; if (compara_cadenas_indirecto_v9 == 0) a 0x516A
	ld hl,(04e07h)		;5164   ; compara_cadenas_indirecto_v9
	jp expande_comodines_51B2		;5167   ; HL = compara_cadenas_indirecto_v9; a 0x51B2
expande_comodines_516A:
	ld hl,(04e0eh)		;516a   ; compara_cadenas_indirecto_v13
	ld de,00001h		;516d
	call compara_con_signo		;5170
	jp c,expande_comodines_5189		;5173   ; DE = 1; if (compara_cadenas_indirecto_v13 < 1) a 0x5189
	ld hl,(04e10h)		;5176   ; Primer parametro de strlen: compara_cadenas_indirecto_v14
	call strlen		;5179   ; r9 = strlen(compara_cadenas_indirecto_v14)
	inc hl			;517c   ; Primer parametro de sbrk: r9+1
	call sbrk		;517d   ; r10 = sbrk(r9+1, DE?)
	ld (04e09h),hl		;5180   ; compara_cadenas_indirecto_v10 = r10
	ld a,l			;5183
	and h			;5184
	inc a			;5185
	jp nz,expande_comodines_518F		;5186   ; if (r10 != -1) a 0x518F
expande_comodines_5189:
	ld hl,0ffffh		;5189
	jp expande_comodines_51B2		;518c   ; HL = -1; a 0x51B2
expande_comodines_518F:
	ld hl,(04e09h)		;518f   ; compara_cadenas_indirecto_v10
	ex de,hl			;5192
	ld hl,(04e0ch)		;5193   ; compara_cadenas_indirecto_v12
	ld (hl),e			;5196
	inc hl			;5197
	ld (hl),d			;5198   ; *(int*)compara_cadenas_indirecto_v12 = compara_cadenas_indirecto_v10; DE = compara_cadenas_indirecto_v10
expande_comodines_5199:
	ld hl,(04e10h)		;5199   ; compara_cadenas_indirecto_v14
	ld a,(hl)			;519c
	inc hl			;519d
	ld (04e10h),hl		;519e   ; compara_cadenas_indirecto_v14++
	and 07fh		;51a1
	ld hl,(04e09h)		;51a3   ; compara_cadenas_indirecto_v10
	ld (hl),a			;51a6   ; *compara_cadenas_indirecto_v10 = *compara_cadenas_indirecto_v14&127
	inc hl			;51a7
	ld (04e09h),hl		;51a8   ; compara_cadenas_indirecto_v10++
	or a			;51ab
	jp nz,expande_comodines_5199		;51ac   ; if ((*compara_cadenas_indirecto_v14&127)) a 0x5199
	ld hl,00001h		;51af   ; HL = 1
expande_comodines_51B2:
	ex de,hl			;51b2
	ld hl,00080h		;51b3
	add hl,sp			;51b6
	ld sp,hl			;51b7
	ex de,hl			;51b8
	ret			;51b9   ; vuelve con HL

; ----------------------------------------------------------------------
; DATOS mensaje_de_error_v1: Variable de mensaje_de_error
;   0x51ba..0x51bc  (2 bytes)
DATA_mensaje_de_error_v1:
	defb 000h,000h	; 51ba

; ----------------------------------------------------------------------
; DATOS mensaje_de_error_v2: Variable de mensaje_de_error
;   0x51bc..0x51be  (2 bytes)
DATA_mensaje_de_error_v2:
	defb 000h,000h	; 51bc

; ----------------------------------------------------------------------
; DATOS mensaje_de_error_v3: Variable de mensaje_de_error
;   0x51be..0x51c0  (2 bytes)
DATA_mensaje_de_error_v3:
	defb 000h,000h	; 51be

; ----------------------------------------------------------------------
; DATOS mensaje_de_error_v4: Variable de mensaje_de_error
;   0x51c0..0x51c2  (2 bytes)
DATA_mensaje_de_error_v4:
	defb 000h,000h	; 51c0

; ----------------------------------------------------------------------
; DATOS mensaje_de_error_v5: Variable de mensaje_de_error
;   0x51c2..0x51c4  (2 bytes)
DATA_mensaje_de_error_v5:
	defb 000h,000h	; 51c2

; ======================================================================
; CODIGO 0x51c4..0x5359  (405 bytes)
; ======================================================================


mensaje_de_error:
	ld (051bah),hl		;51c4   ; mensaje_de_error_v1 = HL
mensaje_de_error_51C7:
	ld hl,(051bah)		;51c7   ; mensaje_de_error_v1
	ld a,(hl)			;51ca
	or a			;51cb
	ret z			;51cc   ; if (!*mensaje_de_error_v1) vuelve
	ld hl,(051bah)		;51cd   ; mensaje_de_error_v1
	ld e,(hl)			;51d0
	inc hl			;51d1
	ld (051bah),hl		;51d2   ; mensaje_de_error_v1++
	ld a,002h		;51d5   ; Funcion de MSX-DOS: 2
	call bdos		;51d7   ; r1 = bdos(2)
	jp mensaje_de_error_51C7		;51da   ; a 0x51C7
mensaje_de_error_51DD:
	ld (051c2h),hl		;51dd   ; mensaje_de_error_v5 = HL
	ex de,hl			;51e0
	ld (051c0h),hl		;51e1   ; mensaje_de_error_v4 = DE
	ld hl,0ffaah		;51e4
	add hl,sp			;51e7
	ld sp,hl			;51e8
	ld c,000h		;51e9   ; Con que: 0
	ld de,00021h		;51eb   ; Cuantos bytes: 33
	ld hl,0005ch		;51ee   ; Desde: 92
	call rellena_memoria		;51f1   ; rellena_memoria(92, 33, 0)
	ld hl,00000h		;51f4
	add hl,sp			;51f7
	ex de,hl			;51f8
	ld hl,(051c0h)		;51f9   ; mensaje_de_error_v4
	ld a,(hl)			;51fc
	inc hl			;51fd
	or (hl)			;51fe
	jp z,mensaje_de_error_520C		;51ff   ; DE = &s-86; if (*(int*)mensaje_de_error_v4 == 0) a 0x520C
	ld hl,(051c0h)		;5202   ; mensaje_de_error_v4
	ld a,(hl)			;5205
	inc hl			;5206
	ld h,(hl)			;5207
	ld l,a			;5208
	jp mensaje_de_error_520F		;5209   ; HL = *(int*)mensaje_de_error_v4; a 0x520F
mensaje_de_error_520C:
	ld hl,05365h		;520c   ; HL = execl_v1
mensaje_de_error_520F:
	call nombre_a_fcb		;520f   ; nombre_a_fcb(HL, DE)
	ld bc,0000ch		;5212   ; Cuantos bytes: 12
	ld de,0005ch		;5215   ; A donde: 92
	ld hl,00000h		;5218
	add hl,sp			;521b   ; De donde: &s0
	call copia_memoria		;521c   ; copia_memoria(&s0, 92, 12)
	ld hl,00000h		;521f
	add hl,sp			;5222
	ex de,hl			;5223
	ld hl,(051c0h)		;5224   ; mensaje_de_error_v4
	ld a,(hl)			;5227
	inc hl			;5228
	or (hl)			;5229
	jp z,mensaje_de_error_5244		;522a   ; DE = &s0; if (*(int*)mensaje_de_error_v4 == 0) a 0x5244
	ld hl,(051c0h)		;522d   ; mensaje_de_error_v4
	inc hl			;5230
	inc hl			;5231
	ld a,(hl)			;5232
	inc hl			;5233
	or (hl)			;5234
	jp z,mensaje_de_error_5244		;5235   ; if (*(int*)(mensaje_de_error_v4+2) == 0) a 0x5244
	ld hl,(051c0h)		;5238   ; mensaje_de_error_v4
	inc hl			;523b
	inc hl			;523c
	ld a,(hl)			;523d
	inc hl			;523e
	ld h,(hl)			;523f
	ld l,a			;5240
	jp mensaje_de_error_5247		;5241   ; HL = *(int*)(mensaje_de_error_v4+2); a 0x5247
mensaje_de_error_5244:
	ld hl,05365h		;5244   ; HL = execl_v1
mensaje_de_error_5247:
	call nombre_a_fcb		;5247   ; nombre_a_fcb(HL, DE)
	ld bc,0000ch		;524a   ; Cuantos bytes: 12
	ld de,0006ch		;524d   ; A donde: 108
	ld hl,00000h		;5250
	add hl,sp			;5253   ; De donde: &s0
	call copia_memoria		;5254   ; copia_memoria(&s0, 108, 12)
	ld hl,00081h		;5257
	ld (051beh),hl		;525a   ; mensaje_de_error_v3 = 129
mensaje_de_error_525D:
	ld hl,(051c0h)		;525d   ; mensaje_de_error_v4
	ld a,(hl)			;5260
	inc hl			;5261
	or (hl)			;5262
	jp z,mensaje_de_error_52B8		;5263   ; if (*(int*)mensaje_de_error_v4 == 0) a 0x52B8
	ld hl,(051c0h)		;5266   ; mensaje_de_error_v4
	ld e,(hl)			;5269
	inc hl			;526a
	ld d,(hl)			;526b
	inc hl			;526c
	ld (051c0h),hl		;526d   ; mensaje_de_error_v4 += 2
	ex de,hl			;5270
	ld (051bch),hl		;5271   ; mensaje_de_error_v2 = *(int*)mensaje_de_error_v4
mensaje_de_error_5274:
	ld hl,(051beh)		;5274   ; mensaje_de_error_v3
	ld a,l			;5277
	sub 000h		;5278
	ld a,h			;527a
	sbc a,001h		;527b
	jp nc,mensaje_de_error_52A0		;527d   ; if (mensaje_de_error_v3 >= &arranqueu) a 0x52A0
	ld hl,(051bch)		;5280   ; mensaje_de_error_v2
	ld a,(hl)			;5283   ; Letra: *mensaje_de_error_v2
	call toupper		;5284   ; r7 = toupper(*mensaje_de_error_v2)
	ld hl,(051beh)		;5287   ; mensaje_de_error_v3
	ld (hl),a			;528a   ; *mensaje_de_error_v3 = r7
	or a			;528b
	jp z,mensaje_de_error_52A0		;528c   ; if (!r7) a 0x52A0
	ld hl,(051beh)		;528f   ; mensaje_de_error_v3
	inc hl			;5292
	ld (051beh),hl		;5293   ; mensaje_de_error_v3++
	ld hl,(051bch)		;5296   ; mensaje_de_error_v2
	inc hl			;5299
	ld (051bch),hl		;529a   ; mensaje_de_error_v2++
	jp mensaje_de_error_5274		;529d   ; a 0x5274
mensaje_de_error_52A0:
	ld hl,(051beh)		;52a0   ; mensaje_de_error_v3
	ld a,l			;52a3
	sub 000h		;52a4
	ld a,h			;52a6
	sbc a,001h		;52a7
	jp nc,mensaje_de_error_525D		;52a9   ; if (mensaje_de_error_v3 >= &arranqueu) a 0x525D
	ld hl,(051beh)		;52ac   ; mensaje_de_error_v3
	ld (hl),020h		;52af   ; *mensaje_de_error_v3 = 32
	inc hl			;52b1
	ld (051beh),hl		;52b2   ; mensaje_de_error_v3++
	jp mensaje_de_error_525D		;52b5   ; a 0x525D
mensaje_de_error_52B8:
	ld hl,(051beh)		;52b8   ; mensaje_de_error_v3
	ld (hl),000h		;52bb   ; *mensaje_de_error_v3 = 0
	ld hl,00081h		;52bd   ; Primer parametro de strlen: 129
	call strlen		;52c0   ; strlen(129)
	ld a,l			;52c3
	ld (00080h),a		;52c4   ; v0080 = (char)r8
	ld hl,00000h		;52c7
	add hl,sp			;52ca   ; Segundo parametro de nombre_a_fcb: &s0
	ex de,hl			;52cb
	ld hl,(051c2h)		;52cc   ; Primer parametro de nombre_a_fcb: mensaje_de_error_v5
	call nombre_a_fcb		;52cf   ; r9 = nombre_a_fcb(mensaje_de_error_v5, &s0)
	ld a,l			;52d2
	or h			;52d3
	jp nz,mensaje_de_error_5341		;52d4   ; if (r9 != 0) a 0x5341
	ld hl,00009h		;52d7
	add hl,sp			;52da
	ld a,(hl)			;52db
	cp 020h		;52dc
	jp nz,mensaje_de_error_52EC		;52de   ; HL = &s9; if (*HL != 32) a 0x52EC
	ld a,043h		;52e1
	ld (hl),a			;52e3
	inc hl			;52e4
	ld a,04fh		;52e5
	ld (hl),a			;52e7   ; *(int*)HL = 20291
	inc hl			;52e8
	ld a,04dh		;52e9
	ld (hl),a			;52eb   ; *(HL+2) = 77
mensaje_de_error_52EC:
	ld hl,00000h		;52ec
	add hl,sp			;52ef
	ex de,hl			;52f0
	ld a,00fh		;52f1   ; Funcion de MSX-DOS: 15
	call bdos		;52f3   ; r10 = bdos(15)
	cp 0ffh		;52f6
	jp z,mensaje_de_error_5341		;52f8   ; if (r10 == 255) a 0x5341
	ld bc,0002fh		;52fb   ; Cuantos bytes: 47
	ld hl,00026h		;52fe
	add hl,sp			;5301   ; A donde: &s38
	ex de,hl			;5302
	ld hl,0679eh		;5303   ; De donde: &ejecuta_cargado
	call copia_memoria		;5306   ; copia_memoria(&ejecuta_cargado, &s38, 47)
	ld hl,0ff6ah		;5309
	add hl,sp			;530c
	ld a,l			;530d
	ld hl,0002bh		;530e
	add hl,sp			;5311
	ld (hl),a			;5312   ; s43 = (char)&s-150
	ld hl,0ff6ah		;5313
	add hl,sp			;5316
	ld a,h			;5317
	ld hl,0002eh		;5318
	add hl,sp			;531b
	ld (hl),a			;531c   ; s46 = hi(&s-150)
	ld hl,00000h		;531d
	add hl,sp			;5320
	call mete_en_pila		;5321   ; pila[58] = &s0
	inc a			;5324
	nop			;5325
	ld hl,00029h		;5326
	add hl,sp			;5329
	call mete_en_pila		;532a   ; pila[72] = &s41
	ld c,d			;532d
	nop			;532e
	ld de,00080h		;532f
	ld a,01ah		;5332   ; Funcion de MSX-DOS: 26
	call bdos		;5334   ; r12 = bdos(26)
	ld hl,mensaje_de_error_5341		;5337
	push hl			;533a
	ld hl,00028h		;533b
	add hl,sp			;533e
	push hl			;533f
	ret			;5340
mensaje_de_error_5341:
	ld hl,05359h		;5341   ; Primer parametro de mensaje_de_error: txt_5359
	call mensaje_de_error		;5344   ; mensaje_de_error(txt_5359)
	ld hl,(051c2h)		;5347   ; Primer parametro de mensaje_de_error: mensaje_de_error_v5
	call mensaje_de_error		;534a   ; mensaje_de_error(mensaje_de_error_v5)
	ld hl,00001h		;534d   ; Primer parametro de _exit: 1
	call _exit		;5350   ; r15 = _exit(1)
	ld hl,00056h		;5353
	add hl,sp			;5356
	ld sp,hl			;5357
	ret			;5358

; ----------------------------------------------------------------------
; DATOS txt_5359: "can't open:"
;   0x5359..0x5365  (12 bytes)
DATA_txt_5359:
	defb 063h,061h,06eh,027h,074h,020h,06fh,070h,065h,06eh,03ah,000h	; 5359  can't open:.

; ----------------------------------------------------------------------
; DATOS execl_v1: Variable de execl
;   0x5365..0x5366  (1 bytes)
DATA_execl_v1:
	defb 000h	; 5365

; ======================================================================
; CODIGO 0x5366..0x53b6  (80 bytes)
; ======================================================================


execl:		; Carga otro programa del disco y le da el mando
	ld hl,00004h		;5366
	add hl,sp			;5369
	ld c,l			;536a
	ld b,h			;536b
	call pila_4		;536c
	ld e,c			;536f
	ld d,b			;5370
	jp mensaje_de_error_51DD		;5371   ; -> f51DD
cierra_todo:
	ld de,064d8h		;5374   ; DE = free_v3
cierra_todo_5377:
	ld hl,0656eh		;5377   ; free_v6
	ld a,e			;537a
	sub l			;537b
	ld a,d			;537c
	sbc a,h			;537d
	jp nc,cierra_todo_5394		;537e   ; HL = free_v6; if (DE >= free_v6u) a 0x5394
	push de			;5381
	ld a,(de)			;5382
	or a			;5383
	jp z,cierra_todo_538B		;5384   ; s0 = DE; if (!*DE) a 0x538B
	ex de,hl			;5387
	call fclose		;5388   ; fclose(DE)
cierra_todo_538B:
	pop de			;538b
	ld hl,0000fh		;538c
	add hl,de			;538f
	ex de,hl			;5390
	jp cierra_todo_5377		;5391   ; DE = s0+15; a 0x5377
cierra_todo_5394:
	ld bc,00000h		;5394   ; BC = 0
cierra_todo_5397:
	ld a,c			;5397
	sub 014h		;5398
	ld a,b			;539a
	sbc a,000h		;539b
	ret nc			;539d   ; if (BC >= 20) vuelve
	push bc			;539e
	ld l,c			;539f
	ld h,b			;53a0
	add hl,hl			;53a1
	ld de,064b0h		;53a2   ; free_v2
	add hl,de			;53a5
	ld a,(hl)			;53a6
	inc hl			;53a7
	or (hl)			;53a8
	jp z,cierra_todo_53B1		;53a9   ; s0 = BC; DE = free_v2; if (free_v2[BC] == 0) a 0x53B1
	ld l,c			;53ac   ; Primer parametro de close: BC
	ld h,b			;53ad
	call close		;53ae   ; close(BC, DE, s0)
cierra_todo_53B1:
	pop bc			;53b1   ; Fuera de la pila: un parametro
	inc bc			;53b2
	jp cierra_todo_5397		;53b3   ; BC = s0+1; a 0x5397

; ----------------------------------------------------------------------
; DATOS fread_v1: Variable de fread
;   0x53b6..0x53b8  (2 bytes)
DATA_fread_v1:
	defb 000h,000h	; 53b6

; ----------------------------------------------------------------------
; DATOS fread_v2: Variable de fread
;   0x53b8..0x53ba  (2 bytes)
DATA_fread_v2:
	defb 000h,000h	; 53b8

; ----------------------------------------------------------------------
; DATOS fread_v3: Variable de fread
;   0x53ba..0x53bc  (2 bytes)
DATA_fread_v3:
	defb 000h,000h	; 53ba

; ----------------------------------------------------------------------
; DATOS fread_v4: Variable de fread
;   0x53bc..0x53be  (2 bytes)
DATA_fread_v4:
	defb 000h,000h	; 53bc

; ----------------------------------------------------------------------
; DATOS fread_v5: Variable de fread
;   0x53be..0x53c0  (2 bytes)
DATA_fread_v5:
	defb 000h,000h	; 53be

; ======================================================================
; CODIGO 0x53c0..0x5420  (96 bytes)
; ======================================================================


fread:
	ld (053beh),hl		;53c0   ; fread_v5 = HL
	ex de,hl			;53c3
	ld (053bch),hl		;53c4   ; fread_v4 = DE
	ld l,c			;53c7
	ld h,b			;53c8
	ld (053bah),hl		;53c9   ; fread_v3 = BC
	ld (053b8h),hl		;53cc   ; fread_v2 = BC
fread_53CF:
	ld hl,(053b8h)		;53cf   ; fread_v2
	ld a,l			;53d2
	or h			;53d3
	jp z,fread_541C		;53d4   ; if (fread_v2 == 0) a 0x541C
	ld hl,(053bch)		;53d7   ; fread_v4
	ld (053b6h),hl		;53da   ; fread_v1 = fread_v4
fread_53DD:
	ld hl,(053b6h)		;53dd   ; fread_v1
	ld a,l			;53e0
	or h			;53e1
	jp z,fread_5412		;53e2   ; if (fread_v1 == 0) a 0x5412
	call pila_4		;53e5
	call fgetc		;53e8   ; r1 = fgetc(arg4)
	ld a,l			;53eb
	and h			;53ec
	inc a			;53ed
	jp nz,fread_53FF		;53ee   ; L = (char)r1; if (r1 != -1) a 0x53FF
	ld hl,(053b8h)		;53f1   ; fread_v2
	ex de,hl			;53f4
	ld hl,(053bah)		;53f5   ; fread_v3
	ld a,l			;53f8
	sub e			;53f9
	ld l,a			;53fa
	ld a,h			;53fb
	sbc a,d			;53fc
	ld h,a			;53fd
	ret			;53fe   ; vuelve con fread_v3-fread_v2
fread_53FF:
	ld a,l			;53ff
	ld hl,(053beh)		;5400   ; fread_v5
	ld (hl),a			;5403   ; *fread_v5 = (char)HL
	inc hl			;5404
	ld (053beh),hl		;5405   ; fread_v5++
	ld hl,(053b6h)		;5408   ; fread_v1
	dec hl			;540b
	ld (053b6h),hl		;540c   ; fread_v1--
	jp fread_53DD		;540f   ; a 0x53DD
fread_5412:
	ld hl,(053b8h)		;5412   ; fread_v2
	dec hl			;5415
	ld (053b8h),hl		;5416   ; fread_v2--
	jp fread_53CF		;5419   ; a 0x53CF
fread_541C:
	ld hl,(053bah)		;541c   ; fread_v3
	ret			;541f   ; vuelve con fread_v3

; ----------------------------------------------------------------------
; DATOS freopen_v1: Variable de freopen
;   0x5420..0x5422  (2 bytes)
DATA_freopen_v1:
	defb 000h,000h	; 5420

; ----------------------------------------------------------------------
; DATOS freopen_v2: Variable de freopen
;   0x5422..0x5424  (2 bytes)
DATA_freopen_v2:
	defb 000h,000h	; 5422

; ----------------------------------------------------------------------
; DATOS freopen_v3: Variable de freopen
;   0x5424..0x5426  (2 bytes)
DATA_freopen_v3:
	defb 000h,000h	; 5424

; ======================================================================
; CODIGO 0x5426..0x5455  (47 bytes)
; ======================================================================


freopen:
	ld (05424h),hl		;5426   ; freopen_v3 = HL
	ex de,hl			;5429
	ld (05422h),hl		;542a   ; freopen_v2 = DE
	ld l,c			;542d
	ld h,b			;542e
	ld (05420h),hl		;542f   ; freopen_v1 = BC
	ld a,(hl)			;5432
	or a			;5433
	jp z,freopen_5446		;5434   ; DE = HL; if (!*BC) a 0x5446
	ld hl,(05420h)		;5437   ; Fichero abierto: freopen_v1
	call fclose		;543a   ; r1 = fclose(freopen_v1)
	ld a,l			;543d
	or h			;543e
	jp z,freopen_5446		;543f   ; if (r1 == 0) a 0x5446
	ld hl,00000h		;5442
	ret			;5445   ; vuelve con 0
freopen_5446:
	ld hl,(05420h)		;5446   ; freopen_v1
	ld c,l			;5449
	ld b,h			;544a
	ld hl,(05422h)		;544b   ; freopen_v2
	ex de,hl			;544e
	ld hl,(05424h)		;544f   ; freopen_v3
	jp abre_en		;5452   ; vuelve con abre_en(freopen_v3, freopen_v2, freopen_v1)

; ----------------------------------------------------------------------
; DATOS fclose_v1: Variable de fclose
;   0x5455..0x5457  (2 bytes)
DATA_fclose_v1:
	defb 000h,000h	; 5455

; ======================================================================
; CODIGO 0x5457..0x54a0  (73 bytes)
; ======================================================================


fclose:
	ld (05455h),hl		;5457   ; fclose_v1 = HL
	ld a,l			;545a
	or h			;545b
	jp nz,fclose_5463		;545c   ; if (HL != 0) a 0x5463
	ld hl,0ffffh		;545f
	ret			;5462   ; vuelve con -1
fclose_5463:
	ld hl,(05455h)		;5463   ; Primer parametro de fflush: fclose_v1
	call fflush		;5466   ; r1 = fflush(fclose_v1)
	push hl			;5469
	ld hl,(05455h)		;546a   ; fclose_v1
	ld de,0000eh		;546d
	add hl,de			;5470
	ld a,(hl)			;5471
	or a			;5472
	jp z,fclose_5484		;5473   ; s0 = r1; if (!*(fclose_v1+14)) a 0x5484
	ld hl,(05455h)		;5476   ; fclose_v1
	ld de,00007h		;5479
	add hl,de			;547c
	ld e,(hl)			;547d   ; Que: *(int*)(fclose_v1+7)
	inc hl			;547e   ; Segundo parametro: fclose_v1+8
	ld d,(hl)			;547f
	ex de,hl			;5480
	call free		;5481   ; free(*(int*)(fclose_v1+7), fclose_v1+8)
fclose_5484:
	pop de			;5484
	ld a,e			;5485
	or d			;5486
	jp nz,fclose_5499		;5487   ; DE = s0; if (DE != 0) a 0x5499
	ld hl,(05455h)		;548a   ; fclose_v1
	ld de,0000bh		;548d
	add hl,de			;5490
	ld e,(hl)			;5491   ; Primer parametro de close: *(int*)(fclose_v1+11)
	inc hl			;5492   ; Segundo parametro de close: fclose_v1+12
	ld d,(hl)			;5493
	ex de,hl			;5494
	call close		;5495   ; r3 = close(*(int*)(fclose_v1+11), fclose_v1+12)
	ex de,hl			;5498   ; DE = r3
fclose_5499:
	ld hl,(05455h)		;5499   ; fclose_v1
	ld (hl),000h		;549c   ; *fclose_v1 = 0
	ex de,hl			;549e
	ret			;549f   ; vuelve con DE

; ----------------------------------------------------------------------
; DATOS fopen_v1: Variable de fopen
;   0x54a0..0x54a2  (2 bytes)
DATA_fopen_v1:
	defb 000h,000h	; 54a0

; ----------------------------------------------------------------------
; DATOS fopen_v2: Variable de fopen
;   0x54a2..0x54a4  (2 bytes)
DATA_fopen_v2:
	defb 000h,000h	; 54a2

; ======================================================================
; CODIGO 0x54a4..0x54df  (59 bytes)
; ======================================================================


fopen:
	ld (054a2h),hl		;54a4   ; fopen_v2 = HL
	ex de,hl			;54a7
	ld (054a0h),hl		;54a8   ; fopen_v1 = DE
	ld de,064d8h		;54ab   ; DE = free_v3
fopen_54AE:
	ld hl,0656eh		;54ae   ; free_v6
	ld a,e			;54b1
	sub l			;54b2
	ld a,d			;54b3
	sbc a,h			;54b4
	jp nc,fopen_54C5		;54b5   ; if (DE >= free_v6u) a 0x54C5
	ld a,(de)			;54b8
	or a			;54b9
	jp z,fopen_54C5		;54ba   ; if (!*DE) a 0x54C5
	ld hl,0000fh		;54bd
	add hl,de			;54c0
	ex de,hl			;54c1
	jp fopen_54AE		;54c2   ; DE = DE+15; a 0x54AE
fopen_54C5:
	ld hl,0656eh		;54c5   ; free_v6
	ld a,e			;54c8
	sub l			;54c9
	ld a,d			;54ca
	sbc a,h			;54cb
	jp c,fopen_54D3		;54cc   ; if (DE < free_v6u) a 0x54D3
	ld hl,00000h		;54cf
	ret			;54d2   ; vuelve con 0
fopen_54D3:
	ld c,e			;54d3
	ld b,d			;54d4
	ld hl,(054a0h)		;54d5   ; fopen_v1
	ex de,hl			;54d8
	ld hl,(054a2h)		;54d9   ; fopen_v2
	jp abre_en		;54dc   ; vuelve con abre_en(fopen_v2, fopen_v1, DE)

; ----------------------------------------------------------------------
; DATOS abre_en_v1: Variable de abre_en
;   0x54df..0x54e1  (2 bytes)
DATA_abre_en_v1:
	defb 000h,000h	; 54df

; ----------------------------------------------------------------------
; DATOS abre_en_v2: Variable de abre_en
;   0x54e1..0x54e3  (2 bytes)
DATA_abre_en_v2:
	defb 000h,000h	; 54e1

; ----------------------------------------------------------------------
; DATOS abre_en_v3: Variable de abre_en
;   0x54e3..0x54e5  (2 bytes)
DATA_abre_en_v3:
	defb 000h,000h	; 54e3

; ----------------------------------------------------------------------
; DATOS abre_en_v4: Variable de abre_en
;   0x54e5..0x54e7  (2 bytes)
DATA_abre_en_v4:
	defb 000h,000h	; 54e5

; ======================================================================
; CODIGO 0x54e7..0x5651  (362 bytes)
; ======================================================================


abre_en:
	ld (054e5h),hl		;54e7   ; abre_en_v4 = HL
	ex de,hl			;54ea
	ld (054e3h),hl		;54eb   ; abre_en_v3 = DE
	ld l,c			;54ee
	ld h,b			;54ef
	ld (054e1h),hl		;54f0   ; abre_en_v2 = BC
	ld hl,(054e3h)		;54f3   ; abre_en_v3
	ld (054dfh),hl		;54f6   ; abre_en_v1 = abre_en_v3
	ld a,(hl)			;54f9
	inc hl			;54fa
	ld (054dfh),hl		;54fb   ; abre_en_v1 = abre_en_v3+1
	cp 072h		;54fe
	jp z,abre_en_5510		;5500   ; A = *abre_en_v3; if (*abre_en_v3 == 114'r') a 0x5510
	cp 077h		;5503
	jp z,abre_en_5537		;5505   ; if (A == 119'w') a 0x5537
	cp 061h		;5508
	jp z,abre_en_555B		;550a   ; if (A == 97'a') a 0x555B
	jp abre_en_559A		;550d   ; a 0x559A
abre_en_5510:
	ld de,00000h		;5510   ; Segundo parametro de open: 0
	ld hl,(054e5h)		;5513   ; Primer parametro de open: abre_en_v4
	call open		;5516   ; r1 = open(abre_en_v4, 0)
	ld c,l			;5519
	ld b,h			;551a
	ld hl,(054e1h)		;551b   ; abre_en_v2
	ld de,0000bh		;551e
	add hl,de			;5521
	ld (hl),c			;5522
	inc hl			;5523
	ld (hl),b			;5524   ; *(int*)(abre_en_v2+11) = r1
	ld a,c			;5525
	and b			;5526
	inc a			;5527
	jp nz,abre_en_552F		;5528   ; if (r1 != -1) a 0x552F
	ld hl,00000h		;552b
	ret			;552e   ; vuelve con 0
abre_en_552F:
	ld hl,(054e1h)		;552f   ; abre_en_v2
	ld (hl),001h		;5532   ; *abre_en_v2 = 1
	jp abre_en_559E		;5534   ; a 0x559E
abre_en_5537:
	ld hl,(054e5h)		;5537   ; Primer parametro de creat: abre_en_v4
	call creat		;553a   ; r2 = creat(abre_en_v4)
	ld c,l			;553d
	ld b,h			;553e
	ld hl,(054e1h)		;553f   ; abre_en_v2
	ld de,0000bh		;5542
	add hl,de			;5545
	ld (hl),c			;5546
	inc hl			;5547
	ld (hl),b			;5548   ; *(int*)(abre_en_v2+11) = r2
	ld a,c			;5549
	and b			;554a
	inc a			;554b
	jp nz,abre_en_5553		;554c   ; if (r2 != -1) a 0x5553
	ld hl,00000h		;554f
	ret			;5552   ; vuelve con 0
abre_en_5553:
	ld hl,(054e1h)		;5553   ; abre_en_v2
	ld (hl),002h		;5556   ; *abre_en_v2 = 2
	jp abre_en_559E		;5558   ; a 0x559E
abre_en_555B:
	ld de,00001h		;555b   ; Segundo parametro de open: 1
	ld hl,(054e5h)		;555e   ; Primer parametro de open: abre_en_v4
	call open		;5561   ; r3 = open(abre_en_v4, 1)
	ld c,l			;5564
	ld b,h			;5565
	ld hl,(054e1h)		;5566   ; abre_en_v2
	ld de,0000bh		;5569
	add hl,de			;556c
	ld (hl),c			;556d
	inc hl			;556e
	ld (hl),b			;556f   ; *(int*)(abre_en_v2+11) = r3
	ld a,c			;5570
	and b			;5571
	inc a			;5572
	jp nz,abre_en_5592		;5573   ; if (r3 != -1) a 0x5592
	ld hl,(054e5h)		;5576   ; Primer parametro de creat: abre_en_v4
	call creat		;5579   ; r4 = creat(abre_en_v4)
	ld c,l			;557c
	ld b,h			;557d
	ld hl,(054e1h)		;557e   ; abre_en_v2
	ld de,0000bh		;5581
	add hl,de			;5584
	ld (hl),c			;5585
	inc hl			;5586
	ld (hl),b			;5587   ; *(int*)(abre_en_v2+11) = r4
	ld a,c			;5588
	and b			;5589
	inc a			;558a
	jp nz,abre_en_5592		;558b   ; if (r4 != -1) a 0x5592
	ld hl,00000h		;558e
	ret			;5591   ; vuelve con 0
abre_en_5592:
	ld hl,(054e1h)		;5592   ; abre_en_v2
	ld (hl),002h		;5595   ; *abre_en_v2 = 2
	jp abre_en_559E		;5597   ; a 0x559E
abre_en_559A:
	ld hl,00000h		;559a
	ret			;559d   ; vuelve con 0
abre_en_559E:
	ld hl,(054dfh)		;559e   ; abre_en_v1
	ld a,(hl)			;55a1
	cp 02bh		;55a2
	jp nz,abre_en_55C9		;55a4   ; if (*abre_en_v1 != 43'+') a 0x55C9
	ld hl,(054dfh)		;55a7   ; abre_en_v1
	inc hl			;55aa
	ld (054dfh),hl		;55ab   ; abre_en_v1++
	ld hl,(054e1h)		;55ae   ; abre_en_v2
	ld a,003h		;55b1
	or (hl)			;55b3
	ld (hl),a			;55b4   ; *abre_en_v2 = 3|*abre_en_v2
	ld hl,(054e1h)		;55b5   ; abre_en_v2
	ld de,0000bh		;55b8
	add hl,de			;55bb
	ld e,(hl)			;55bc   ; Primer parametro de fcb_de: *(int*)(abre_en_v2+11)
	inc hl			;55bd   ; Segundo parametro de fcb_de: abre_en_v2+12
	ld d,(hl)			;55be
	ex de,hl			;55bf
	call fcb_de		;55c0   ; fcb_de(*(int*)(abre_en_v2+11), abre_en_v2+12)
	ld de,00025h		;55c3
	add hl,de			;55c6
	ld (hl),003h		;55c7   ; *(r5+37) = 3
abre_en_55C9:
	ld hl,(054dfh)		;55c9   ; abre_en_v1
	ld a,(hl)			;55cc
	cp 062h		;55cd
	jp nz,abre_en_55D9		;55cf   ; if (*abre_en_v1 != 98'b') a 0x55D9
	ld hl,(054e1h)		;55d2   ; abre_en_v2
	ld a,010h		;55d5
	or (hl)			;55d7
	ld (hl),a			;55d8   ; *abre_en_v2 = 16|*abre_en_v2
abre_en_55D9:
	ld hl,(054e1h)		;55d9   ; abre_en_v2
	ld de,0000bh		;55dc
	add hl,de			;55df
	ld e,(hl)			;55e0   ; Primer parametro de es_dispositivo: *(int*)(abre_en_v2+11)
	inc hl			;55e1   ; Segundo parametro de es_dispositivo: abre_en_v2+12
	ld d,(hl)			;55e2
	ex de,hl			;55e3
	call es_dispositivo		;55e4   ; r6 = es_dispositivo(*(int*)(abre_en_v2+11), abre_en_v2+12)
	or a			;55e7
	jp z,abre_en_55F1		;55e8   ; if (!r6) a 0x55F1
	ld bc,00000h		;55eb
	jp abre_en_55F4		;55ee   ; BC = 0; a 0x55F4
abre_en_55F1:
	ld bc,00400h		;55f1   ; BC = 1024
abre_en_55F4:
	ld hl,(054e1h)		;55f4   ; abre_en_v2
	ld de,00009h		;55f7
	add hl,de			;55fa
	ld (hl),c			;55fb
	inc hl			;55fc
	ld (hl),b			;55fd   ; *(int*)(abre_en_v2+9) = BC
	ld hl,(054e1h)		;55fe   ; abre_en_v2
	ld de,00007h		;5601
	add hl,de			;5604
	ld de,00000h		;5605
	ld (hl),e			;5608
	inc hl			;5609
	ld (hl),d			;560a   ; *(int*)(abre_en_v2+7) = 0
	ld hl,(054e1h)		;560b   ; abre_en_v2
	inc hl			;560e
	ld (hl),e			;560f
	inc hl			;5610
	ld (hl),d			;5611   ; *(int*)(abre_en_v2+1) = 0
	ld hl,(054e1h)		;5612   ; abre_en_v2
	ld de,0000eh		;5615
	add hl,de			;5618
	ld (hl),000h		;5619   ; *(abre_en_v2+14) = 0
	ld hl,(054e1h)		;561b   ; abre_en_v2
	ld de,00005h		;561e
	add hl,de			;5621
	ld de,00000h		;5622
	ld (hl),e			;5625
	inc hl			;5626
	ld (hl),d			;5627   ; *(int*)(abre_en_v2+5) = 0
	ld hl,(054e1h)		;5628   ; abre_en_v2
	inc hl			;562b
	inc hl			;562c
	inc hl			;562d
	ld (hl),e			;562e
	inc hl			;562f
	ld (hl),d			;5630   ; *(int*)(abre_en_v2+3) = 0
	ld hl,(054e3h)		;5631   ; abre_en_v3
	ld a,(hl)			;5634
	cp 061h		;5635
	jp nz,abre_en_564D		;5637   ; if (*abre_en_v3 != 97'a') a 0x564D
	ld hl,00000h		;563a
	push hl			;563d   ; Cuarto parametro de fseek: 0
	ld hl,00000h		;563e
	push hl			;5641   ; Tercer parametro de fseek: 0
	ld de,00002h		;5642   ; Segundo parametro de fseek: 2
	ld hl,(054e1h)		;5645   ; Primer parametro de fseek: abre_en_v2
	call fseek		;5648   ; fseek(abre_en_v2, 2, 0, 0)
	pop bc			;564b   ; Fuera de la pila: un parametro
	pop bc			;564c   ; Fuera de la pila: un parametro
abre_en_564D:
	ld hl,(054e1h)		;564d   ; abre_en_v2
	ret			;5650   ; vuelve con abre_en_v2

; ----------------------------------------------------------------------
; DATOS fseek_v1: Variable de fseek
;   0x5651..0x5653  (2 bytes)
DATA_fseek_v1:
	defb 000h,000h	; 5651

; ----------------------------------------------------------------------
; DATOS fseek_v2: Variable de fseek
;   0x5653..0x5655  (2 bytes)
DATA_fseek_v2:
	defb 000h,000h	; 5653

; ======================================================================
; CODIGO 0x5655..0x569f  (74 bytes)
; ======================================================================


fseek:
	ld (05653h),hl		;5655   ; fseek_v2 = HL
	ex de,hl			;5658
	ld (05651h),hl		;5659   ; fseek_v1 = DE
	ld hl,(05653h)		;565c   ; Primer parametro de fflush: fseek_v2
	call fflush		;565f   ; fflush(fseek_v2)
	ld hl,(05653h)		;5662   ; fseek_v2
	ld a,0f3h		;5665
	and (hl)			;5667
	ld (hl),a			;5668   ; *fseek_v2 = 243&*fseek_v2
	ld hl,00002h		;5669
	add hl,sp			;566c   ; Primer parametro de largo_mete: &s2
	call largo_mete		;566d   ; largo_mete(&s2)
	ld hl,(05651h)		;5670   ; fseek_v1
	ld a,l			;5673
	sub 002h		;5674
	or h			;5676
	jp nz,fseek_5689		;5677   ; if (fseek_v1 != 2) a 0x5689
	ld hl,(05653h)		;567a   ; fseek_v2
	ld a,(hl)			;567d
	and 010h		;567e
	jp nz,fseek_5689		;5680   ; if ((*fseek_v2&16)) a 0x5689
	ld hl,00003h		;5683
	jp fseek_568C		;5686   ; HL = 3; a 0x568C
fseek_5689:
	ld hl,(05651h)		;5689   ; HL = fseek_v1
fseek_568C:
	push hl			;568c
	ld hl,(05653h)		;568d   ; fseek_v2
	ld de,0000bh		;5690
	add hl,de			;5693
	ld e,(hl)			;5694   ; Primer parametro de lseek: *(int*)(fseek_v2+11)
	inc hl			;5695
	ld d,(hl)			;5696
	ex de,hl			;5697
	pop de			;5698   ; Segundo parametro de lseek: HL
	call lseek		;5699   ; r3 = lseek(*(int*)(fseek_v2+11), HL)
	pop bc			;569c   ; Fuera de la pila: un parametro
	pop bc			;569d   ; Fuera de la pila: un parametro
	ret			;569e

; ----------------------------------------------------------------------
; DATOS getc_v1: Variable de getc
;   0x569f..0x56a1  (2 bytes)
DATA_getc_v1:
	defb 000h,000h	; 569f

; ----------------------------------------------------------------------
; DATOS getc_v2: Variable de getc
;   0x56a1..0x56a3  (2 bytes)
DATA_getc_v2:
	defb 000h,000h	; 56a1

; ======================================================================
; CODIGO 0x56a3..0x5799  (246 bytes)
; ======================================================================


getc:
	ld (0569fh),hl		;56a3   ; getc_v1 = HL
getc_56A6:
	ld hl,(0569fh)		;56a6   ; getc_v1
	inc hl			;56a9
	inc hl			;56aa
	inc hl			;56ab
	ld a,(hl)			;56ac
	sub 001h		;56ad
	ld (hl),a			;56af
	inc hl			;56b0
	ld a,(hl)			;56b1
	sbc a,000h		;56b2
	ld (hl),a			;56b4   ; *(int*)(getc_v1+3)--
	ld d,(hl)			;56b5
	dec hl			;56b6
	ld e,(hl)			;56b7
	inc d			;56b8
	dec d			;56b9
	jp p,getc_5756		;56ba   ; if (*(int*)(getc_v1+3) >= 0) a 0x5756
	ld hl,(0569fh)		;56bd   ; getc_v1
	inc hl			;56c0
	inc hl			;56c1
	inc hl			;56c2
	ld de,00000h		;56c3
	ld (hl),e			;56c6
	inc hl			;56c7
	ld (hl),d			;56c8   ; *(int*)(getc_v1+3) = 0
	ld hl,(0569fh)		;56c9   ; getc_v1
	ld a,(hl)			;56cc
	and 004h		;56cd
	jp nz,getc_56E6		;56cf   ; if ((*getc_v1&4)) a 0x56E6
	ld hl,(0569fh)		;56d2   ; getc_v1
	ld a,(hl)			;56d5
	and 001h		;56d6
	jp z,getc_56E6		;56d8   ; if (!(*getc_v1&1)) a 0x56E6
	ld hl,(0569fh)		;56db   ; Primer parametro de fflush: getc_v1
	call fflush		;56de   ; r1 = fflush(getc_v1)
	ld a,l			;56e1
	or h			;56e2
	jp z,getc_56EA		;56e3   ; if (r1 == 0) a 0x56EA
getc_56E6:
	ld hl,0ffffh		;56e6
	ret			;56e9   ; vuelve con -1
getc_56EA:
	ld hl,(0569fh)		;56ea   ; Primer parametro de pide_buffer: getc_v1
	call pide_buffer		;56ed   ; pide_buffer(getc_v1)
	ld hl,(0569fh)		;56f0   ; getc_v1
	ld de,00009h		;56f3
	add hl,de			;56f6
	ld e,(hl)			;56f7   ; Primer parametro de max: *(int*)(getc_v1+9)
	inc hl			;56f8
	ld d,(hl)			;56f9
	ex de,hl			;56fa
	ld de,00001h		;56fb   ; Segundo parametro de max: 1
	call max		;56fe   ; r3 = max(*(int*)(getc_v1+9), 1)
	ld c,l			;5701   ; Tercer parametro de read: r3
	ld b,h			;5702
	ld hl,(0569fh)		;5703   ; getc_v1
	ld de,00007h		;5706
	add hl,de			;5709
	ld e,(hl)			;570a
	inc hl			;570b
	ld d,(hl)			;570c
	push de			;570d
	ld hl,(0569fh)		;570e   ; getc_v1
	ld de,0000bh		;5711
	add hl,de			;5714
	ld e,(hl)			;5715   ; Primer parametro de read: *(int*)(getc_v1+11)
	inc hl			;5716
	ld d,(hl)			;5717
	ex de,hl			;5718
	pop de			;5719   ; Segundo parametro de read: *(int*)(getc_v1+7)
	call read		;571a   ; r4 = read(*(int*)(getc_v1+11), *(int*)(getc_v1+7), r3)
	ex de,hl			;571d
	ld hl,(0569fh)		;571e   ; getc_v1
	inc hl			;5721
	inc hl			;5722
	inc hl			;5723
	ld (hl),e			;5724
	inc hl			;5725
	ld (hl),d			;5726   ; *(int*)(getc_v1+3) = r4
	ld hl,00000h		;5727
	call compara_con_signo		;572a
	jp c,getc_573B		;572d   ; if (0 < r4) a 0x573B
	ld hl,(0569fh)		;5730   ; getc_v1
	ld a,004h		;5733
	or (hl)			;5735
	ld (hl),a			;5736   ; *getc_v1 = 4|*getc_v1
	ld hl,0ffffh		;5737
	ret			;573a   ; vuelve con -1
getc_573B:
	ld hl,(0569fh)		;573b   ; getc_v1
	ld a,020h		;573e
	or (hl)			;5740
	ld (hl),a			;5741   ; *getc_v1 = 32|*getc_v1
	ld hl,(0569fh)		;5742   ; getc_v1
	ld de,00007h		;5745
	add hl,de			;5748
	ld e,(hl)			;5749
	inc hl			;574a
	ld d,(hl)			;574b
	ld hl,(0569fh)		;574c   ; getc_v1
	inc hl			;574f
	ld (hl),e			;5750
	inc hl			;5751
	ld (hl),d			;5752   ; *(int*)(getc_v1+1) = *(int*)(getc_v1+7)
	jp getc_56A6		;5753   ; a 0x56A6
getc_5756:
	ld hl,(0569fh)		;5756   ; getc_v1
	inc hl			;5759
	ld a,(hl)			;575a
	add a,001h		;575b
	ld (hl),a			;575d
	inc hl			;575e
	ld a,(hl)			;575f
	adc a,000h		;5760
	ld (hl),a			;5762   ; *(int*)(getc_v1+1)++
	ld d,(hl)			;5763
	dec hl			;5764
	ld e,(hl)			;5765
	dec de			;5766
	ld a,(de)			;5767
	ld l,a			;5768
	ld h,000h		;5769
	ret			;576b   ; vuelve con *(*(int*)(getc_v1+1)-1)
fgetc:
	ld (056a1h),hl		;576c   ; getc_v2 = HL
	ld a,(hl)			;576f
	and 010h		;5770
	jp z,fgetc_577B		;5772   ; if (!(*HL&16)) a 0x577B
	ld hl,(056a1h)		;5775   ; getc_v2
	jp getc		;5778   ; vuelve con getc(getc_v2)
fgetc_577B:
	ld hl,(056a1h)		;577b   ; Primer parametro de getc: getc_v2
	call getc		;577e   ; r1 = getc(getc_v2)
	ld a,l			;5781
	sub 00dh		;5782
	or h			;5784
	jp z,fgetc_577B		;5785   ; HL = r1; if (HL == 13) a 0x577B
	ld a,l			;5788
	sub 01ah		;5789
	or h			;578b
	ret nz			;578c   ; if (HL != 26) vuelve con HL
	ld a,l			;578d   ; Primer parametro de ungetc: (char)HL
	ld hl,(056a1h)		;578e   ; Tercer parametro de ungetc: getc_v2
	ex de,hl			;5791
	call ungetc		;5792   ; r2 = ungetc((char)HL, DE, getc_v2)
	ld hl,0ffffh		;5795
	ret			;5798   ; vuelve con -1

; ----------------------------------------------------------------------
; DATOS ungetc_v1: Variable de ungetc
;   0x5799..0x579b  (2 bytes)
DATA_ungetc_v1:
	defb 000h,000h	; 5799

; ----------------------------------------------------------------------
; DATOS ungetc_v2: Variable de ungetc
;   0x579b..0x579c  (1 bytes)
DATA_ungetc_v2:
	defb 000h	; 579b

; ======================================================================
; CODIGO 0x579c..0x57ec  (80 bytes)
; ======================================================================


ungetc:
	ld (0579bh),a		;579c   ; ungetc_v2 = A
	ex de,hl			;579f
	ld (05799h),hl		;57a0   ; ungetc_v1 = DE
	ld a,(hl)			;57a3
	and 001h		;57a4
	jp z,ungetc_57E8		;57a6   ; if (!(*DE&1)) a 0x57E8
	ld hl,(05799h)		;57a9   ; ungetc_v1
	ld de,00007h		;57ac
	add hl,de			;57af
	ld e,(hl)			;57b0
	inc hl			;57b1
	ld d,(hl)			;57b2
	ld hl,(05799h)		;57b3   ; ungetc_v1
	inc hl			;57b6
	ld c,(hl)			;57b7
	inc hl			;57b8
	ld b,(hl)			;57b9
	ld a,e			;57ba
	sub c			;57bb
	ld a,d			;57bc
	sbc a,b			;57bd
	jp nc,ungetc_57E8		;57be   ; if (*(int*)(ungetc_v1+7) >= *(int*)(ungetc_v1+1)u) a 0x57E8
	ld hl,(05799h)		;57c1   ; ungetc_v1
	inc hl			;57c4
	inc hl			;57c5
	inc hl			;57c6
	ld a,(hl)			;57c7
	add a,001h		;57c8
	ld (hl),a			;57ca
	inc hl			;57cb
	ld a,(hl)			;57cc
	adc a,000h		;57cd
	ld (hl),a			;57cf   ; *(int*)(ungetc_v1+3)++
	ld hl,(05799h)		;57d0   ; ungetc_v1
	inc hl			;57d3
	ld a,(hl)			;57d4
	sub 001h		;57d5
	ld (hl),a			;57d7
	inc hl			;57d8
	ld a,(hl)			;57d9
	sbc a,000h		;57da
	ld (hl),a			;57dc   ; *(int*)(ungetc_v1+1)--
	ld d,(hl)			;57dd
	dec hl			;57de
	ld e,(hl)			;57df
	ld a,(0579bh)		;57e0   ; ungetc_v2
	ld (de),a			;57e3   ; **(int*)(ungetc_v1+1) = ungetc_v2
	ld l,a			;57e4
	ld h,000h		;57e5
	ret			;57e7
ungetc_57E8:
	ld hl,0ffffh		;57e8
	ret			;57eb

; ----------------------------------------------------------------------
; DATOS fflush_v1: Variable de fflush
;   0x57ec..0x57ee  (2 bytes)
DATA_fflush_v1:
	defb 000h,000h	; 57ec

; ----------------------------------------------------------------------
; DATOS fflush_v2: Variable de fflush
;   0x57ee..0x57f0  (2 bytes)
DATA_fflush_v2:
	defb 000h,000h	; 57ee

; ======================================================================
; CODIGO 0x57f0..0x58bd  (205 bytes)
; ======================================================================


fflush:
	ld (057eeh),hl		;57f0   ; fflush_v2 = HL
	ld de,00009h		;57f3
	add hl,de			;57f6
	ld a,(hl)			;57f7
	inc hl			;57f8
	or (hl)			;57f9
	jp z,fflush_58A3		;57fa   ; if (*(int*)(HL+9) == 0) a 0x58A3
	ld hl,(057eeh)		;57fd   ; fflush_v2
	ld a,(hl)			;5800
	and 040h		;5801
	jp z,fflush_5859		;5803   ; if (!(*fflush_v2&64)) a 0x5859
	ld hl,(057eeh)		;5806   ; fflush_v2
	ld a,0bfh		;5809
	and (hl)			;580b
	ld (hl),a			;580c   ; *fflush_v2 = 191&*fflush_v2
	ld hl,(057eeh)		;580d   ; fflush_v2
	ld de,00007h		;5810
	add hl,de			;5813
	ld c,(hl)			;5814
	inc hl			;5815
	ld b,(hl)			;5816
	ld hl,(057eeh)		;5817   ; fflush_v2
	inc hl			;581a
	ld e,(hl)			;581b
	inc hl			;581c
	ld d,(hl)			;581d
	ld a,e			;581e
	sub c			;581f
	ld l,a			;5820
	ld a,d			;5821
	sbc a,b			;5822
	ld h,a			;5823
	ld (057ech),hl		;5824   ; fflush_v1 = *(int*)(fflush_v2+1)-*(int*)(fflush_v2+7)
	push hl			;5827
	ld hl,(057ech)		;5828   ; fflush_v1
	ld c,l			;582b   ; Tercer parametro de write: fflush_v1
	ld b,h			;582c
	ld hl,(057eeh)		;582d   ; fflush_v2
	ld de,00007h		;5830
	add hl,de			;5833
	ld e,(hl)			;5834
	inc hl			;5835
	ld d,(hl)			;5836
	push de			;5837
	ld hl,(057eeh)		;5838   ; fflush_v2
	ld de,0000bh		;583b
	add hl,de			;583e
	ld e,(hl)			;583f   ; Primer parametro de write: *(int*)(fflush_v2+11)
	inc hl			;5840
	ld d,(hl)			;5841
	ex de,hl			;5842
	pop de			;5843   ; Segundo parametro de write: *(int*)(fflush_v2+7)
	call write		;5844   ; r1 = write(*(int*)(fflush_v2+11), *(int*)(fflush_v2+7), fflush_v1)
	pop de			;5847
	call compara_con_signo		;5848
	jp nc,fflush_5859		;584b   ; if (r1 >= *(int*)(fflush_v2+1)-*(int*)(fflush_v2+7)) a 0x5859
	ld hl,(057eeh)		;584e   ; fflush_v2
	ld a,008h		;5851
	or (hl)			;5853
	ld (hl),a			;5854   ; *fflush_v2 = 8|*fflush_v2
	ld hl,0ffffh		;5855
	ret			;5858   ; vuelve con -1
fflush_5859:
	ld hl,(057eeh)		;5859   ; fflush_v2
	ld a,(hl)			;585c
	and 020h		;585d
	jp z,fflush_58A3		;585f   ; if (!(*fflush_v2&32)) a 0x58A3
	ld hl,(057eeh)		;5862   ; fflush_v2
	ld a,0dfh		;5865
	and (hl)			;5867
	ld (hl),a			;5868   ; *fflush_v2 = 223&*fflush_v2
	ld hl,(057eeh)		;5869   ; fflush_v2
	inc hl			;586c
	inc hl			;586d
	inc hl			;586e
	ld a,(hl)			;586f
	inc hl			;5870
	or (hl)			;5871
	jp z,fflush_58A3		;5872   ; if (*(int*)(fflush_v2+3) == 0) a 0x58A3
	ld hl,(057eeh)		;5875   ; fflush_v2
	inc hl			;5878
	inc hl			;5879
	inc hl			;587a
	ld e,(hl)			;587b
	inc hl			;587c
	ld d,(hl)			;587d
	ld a,e			;587e
	cpl			;587f
	ld l,a			;5880
	ld a,d			;5881
	cpl			;5882
	ld h,a			;5883
	inc hl			;5884
	ld bc,00000h		;5885
	inc h			;5888
	dec h			;5889
	jp p,fflush_588E		;588a   ; HL = (*(int*)(fflush_v2+3)^-1)+1; BC = 0; if (HL >= 0) a 0x588E
	dec bc			;588d   ; BC = BC-1
fflush_588E:
	push bc			;588e   ; Cuarto parametro de lseek: BC
	push hl			;588f   ; Tercer parametro de lseek: HL
	ld hl,(057eeh)		;5890   ; fflush_v2
	ld de,0000bh		;5893
	add hl,de			;5896
	ld e,(hl)			;5897   ; Primer parametro de lseek: *(int*)(fflush_v2+11)
	inc hl			;5898
	ld d,(hl)			;5899
	ex de,hl			;589a
	ld de,00001h		;589b   ; Segundo parametro de lseek: 1
	call lseek		;589e   ; lseek(*(int*)(fflush_v2+11), 1, HL, BC)
	pop bc			;58a1   ; Fuera de la pila: un parametro
	pop bc			;58a2   ; Fuera de la pila: un parametro
fflush_58A3:
	ld hl,(057eeh)		;58a3   ; fflush_v2
	inc hl			;58a6
	inc hl			;58a7
	inc hl			;58a8
	ld bc,00000h		;58a9
	ld (hl),c			;58ac
	inc hl			;58ad
	ld (hl),b			;58ae   ; *(int*)(fflush_v2+3) = 0
	ld hl,(057eeh)		;58af   ; fflush_v2
	ld de,00005h		;58b2
	add hl,de			;58b5
	ld (hl),c			;58b6
	inc hl			;58b7
	ld (hl),b			;58b8   ; *(int*)(fflush_v2+5) = 0
	ld hl,00000h		;58b9
	ret			;58bc   ; vuelve con 0

; ----------------------------------------------------------------------
; DATOS pide_buffer_v1: Variable de pide_buffer
;   0x58bd..0x58bf  (2 bytes)
DATA_pide_buffer_v1:
	defb 000h,000h	; 58bd

; ======================================================================
; CODIGO 0x58bf..0x5921  (98 bytes)
; ======================================================================


pide_buffer:
	ld (058bdh),hl		;58bf   ; pide_buffer_v1 = HL
	ld de,00007h		;58c2
	add hl,de			;58c5
	ld a,(hl)			;58c6
	inc hl			;58c7
	or (hl)			;58c8
	ret nz			;58c9   ; if (*(int*)(HL+7) != 0) vuelve
	ld hl,(058bdh)		;58ca   ; pide_buffer_v1
	ld de,00009h		;58cd
	add hl,de			;58d0
	ld a,(hl)			;58d1
	inc hl			;58d2
	or (hl)			;58d3
	jp z,pide_buffer_5900		;58d4   ; if (*(int*)(pide_buffer_v1+9) == 0) a 0x5900
	ld hl,(058bdh)		;58d7   ; pide_buffer_v1
	ld de,00009h		;58da
	add hl,de			;58dd
	ld e,(hl)			;58de   ; Cuantos bytes: *(int*)(pide_buffer_v1+9)
	inc hl			;58df
	ld d,(hl)			;58e0
	ex de,hl			;58e1
	call alloc		;58e2   ; r1 = alloc(*(int*)(pide_buffer_v1+9))
	ld c,l			;58e5
	ld b,h			;58e6
	ld hl,(058bdh)		;58e7   ; pide_buffer_v1
	ld de,00007h		;58ea
	add hl,de			;58ed
	ld (hl),c			;58ee
	inc hl			;58ef
	ld (hl),b			;58f0   ; *(int*)(pide_buffer_v1+7) = r1
	ld a,c			;58f1
	or b			;58f2
	jp z,pide_buffer_5900		;58f3   ; if (r1 == 0) a 0x5900
	ld hl,(058bdh)		;58f6   ; pide_buffer_v1
	ld de,0000eh		;58f9
	add hl,de			;58fc
	ld (hl),001h		;58fd   ; *(pide_buffer_v1+14) = 1
	ret			;58ff
pide_buffer_5900:
	ld hl,(058bdh)		;5900   ; pide_buffer_v1
	ld de,0000dh		;5903
	add hl,de			;5906
	push hl			;5907
	ld hl,(058bdh)		;5908   ; pide_buffer_v1
	ld de,00007h		;590b
	add hl,de			;590e
	pop de			;590f
	ld (hl),e			;5910
	inc hl			;5911
	ld (hl),d			;5912   ; *(int*)(pide_buffer_v1+7) = pide_buffer_v1+13
	ld hl,(058bdh)		;5913   ; pide_buffer_v1
	ld de,00009h		;5916
	add hl,de			;5919
	ld de,00000h		;591a
	ld (hl),e			;591d
	inc hl			;591e
	ld (hl),d			;591f   ; *(int*)(pide_buffer_v1+9) = 0
	ret			;5920

; ----------------------------------------------------------------------
; DATOS rename_v1: Variable de rename
;   0x5921..0x5923  (2 bytes)
DATA_rename_v1:
	defb 000h,000h	; 5921

; ----------------------------------------------------------------------
; DATOS rename_v2: Variable de rename
;   0x5923..0x5925  (2 bytes)
DATA_rename_v2:
	defb 000h,000h	; 5923

; ======================================================================
; CODIGO 0x5925..0x59a0  (123 bytes)
; ======================================================================


rename:
	ld (05923h),hl		;5925   ; rename_v2 = HL
	ex de,hl			;5928
	ld (05921h),hl		;5929   ; rename_v1 = DE
	ld hl,0ffb4h		;592c
	add hl,sp			;592f
	ld sp,hl			;5930
	ld hl,00026h		;5931
	add hl,sp			;5934   ; Segundo parametro de nombre_a_fcb: &s-38
	ex de,hl			;5935
	ld hl,(05923h)		;5936   ; Primer parametro de nombre_a_fcb: rename_v2
	call nombre_a_fcb		;5939   ; r1 = nombre_a_fcb(rename_v2, &s-38)
	ld a,l			;593c
	or h			;593d
	jp z,rename_5947		;593e   ; if (r1 == 0) a 0x5947
	ld hl,0ffffh		;5941
	jp rename_5998		;5944   ; HL = -1; a 0x5998
rename_5947:
	ld hl,00000h		;5947
	add hl,sp			;594a   ; Segundo parametro de nombre_a_fcb: &s0
	ex de,hl			;594b
	ld hl,(05921h)		;594c   ; Primer parametro de nombre_a_fcb: rename_v1
	call nombre_a_fcb		;594f   ; r2 = nombre_a_fcb(rename_v1, &s0)
	ld a,l			;5952
	or h			;5953
	jp z,rename_595D		;5954   ; if (r2 == 0) a 0x595D
	ld hl,0ffffh		;5957
	jp rename_5998		;595a   ; HL = -1; a 0x5998
rename_595D:
	ld hl,00026h		;595d
	add hl,sp			;5960
	ld a,(hl)			;5961
	ld hl,00000h		;5962
	add hl,sp			;5965
	ld (hl),a			;5966   ; s0 = s38
	ld hl,00000h		;5967
	add hl,sp			;596a
	ex de,hl			;596b
	ld a,013h		;596c   ; Funcion de MSX-DOS: 19
	call bdos		;596e   ; bdos(19)
	ld bc,0000ch		;5971   ; Cuantos bytes: 12
	ld hl,00036h		;5974
	add hl,sp			;5977   ; A donde: &s54
	ex de,hl			;5978
	ld hl,00000h		;5979
	add hl,sp			;597c   ; De donde: &s0
	call copia_memoria		;597d   ; copia_memoria(&s0, &s54, 12)
	ld hl,00026h		;5980
	add hl,sp			;5983
	ex de,hl			;5984
	ld a,017h		;5985   ; Funcion de MSX-DOS: 23
	call bdos		;5987   ; r5 = bdos(23)
	cp 0ffh		;598a
	jp nz,rename_5995		;598c   ; if (r5 != 255) a 0x5995
	ld hl,0ffffh		;598f
	jp rename_5998		;5992   ; HL = -1; a 0x5998
rename_5995:
	ld hl,00000h		;5995   ; HL = 0
rename_5998:
	ex de,hl			;5998
	ld hl,0004ch		;5999
	add hl,sp			;599c
	ld sp,hl			;599d
	ex de,hl			;599e
	ret			;599f

; ----------------------------------------------------------------------
; DATOS unlink_v1: Variable de unlink
;   0x59a0..0x59a2  (2 bytes)
DATA_unlink_v1:
	defb 000h,000h	; 59a0

; ======================================================================
; CODIGO 0x59a2..0x59e1  (63 bytes)
; ======================================================================


unlink:
	ld (059a0h),hl		;59a2   ; unlink_v1 = HL
	ld hl,0ffdah		;59a5
	add hl,sp			;59a8
	ld sp,hl			;59a9
	ld hl,00000h		;59aa
	add hl,sp			;59ad   ; Segundo parametro de nombre_a_fcb: &s-38
	ex de,hl			;59ae
	ld hl,(059a0h)		;59af   ; Primer parametro de nombre_a_fcb: unlink_v1
	call nombre_a_fcb		;59b2   ; r1 = nombre_a_fcb(unlink_v1, &s-38)
	ld a,l			;59b5
	and h			;59b6
	inc a			;59b7
	jp nz,unlink_59C1		;59b8   ; if (r1 != -1) a 0x59C1
	ld hl,0ffffh		;59bb
	jp unlink_59D9		;59be   ; HL = -1; a 0x59D9
unlink_59C1:
	ld hl,00000h		;59c1
	add hl,sp			;59c4
	ex de,hl			;59c5
	ld a,013h		;59c6   ; Funcion de MSX-DOS: 19
	call bdos		;59c8   ; r2 = bdos(19)
	cp 0ffh		;59cb
	jp nz,unlink_59D6		;59cd   ; if (r2 != 255) a 0x59D6
	ld hl,0ffffh		;59d0
	jp unlink_59D9		;59d3   ; HL = -1; a 0x59D9
unlink_59D6:
	ld hl,00000h		;59d6   ; HL = 0
unlink_59D9:
	ex de,hl			;59d9
	ld hl,00026h		;59da
	add hl,sp			;59dd
	ld sp,hl			;59de
	ex de,hl			;59df
	ret			;59e0

; ----------------------------------------------------------------------
; DATOS lseek_v1: Variable de lseek
;   0x59e1..0x59e3  (2 bytes)
DATA_lseek_v1:
	defb 000h,000h	; 59e1

; ----------------------------------------------------------------------
; DATOS lseek_v2: Variable de lseek
;   0x59e3..0x59e5  (2 bytes)
DATA_lseek_v2:
	defb 000h,000h	; 59e3

; ======================================================================
; CODIGO 0x59e5..0x5b33  (334 bytes)
; ======================================================================


lseek:
	push hl			;59e5
	ex de,hl			;59e6
	ld (059e3h),hl		;59e7   ; lseek_v2 = DE
	pop hl			;59ea   ; Primer parametro de fcb_de: HL
	call fcb_de		;59eb   ; r1 = fcb_de(HL, HL)
	ld (059e1h),hl		;59ee   ; lseek_v1 = r1
	ld a,l			;59f1
	or h			;59f2
	jp nz,lseek_59FA		;59f3   ; if (r1 != 0) a 0x59FA
	ld hl,0ffffh		;59f6
	ret			;59f9
lseek_59FA:
	ld hl,(059e3h)		;59fa   ; lseek_v2
	ld a,l			;59fd
	or h			;59fe
	jp z,lseek_5AD1		;59ff   ; HL = lseek_v2; if (HL == 0) a 0x5AD1
	ld a,l			;5a02
	sub 002h		;5a03
	or h			;5a05
	jp z,lseek_5A19		;5a06   ; if (HL == 2) a 0x5A19
	ld a,l			;5a09
	sub 003h		;5a0a
	or h			;5a0c
	jp z,lseek_5A19		;5a0d   ; if (HL == 3) a 0x5A19
	ld a,l			;5a10
	dec a			;5a11
	or h			;5a12
	jp z,lseek_5A97		;5a13   ; if (HL == 1) a 0x5A97
	jp lseek_5ACD		;5a16   ; a 0x5ACD
lseek_5A19:
	ld hl,(059e1h)		;5a19   ; lseek_v1
	ld de,00024h		;5a1c
	add hl,de			;5a1f
	ld (hl),000h		;5a20   ; *(lseek_v1+36) = 0
	ld hl,(059e1h)		;5a22   ; lseek_v1
	ex de,hl			;5a25
	ld a,010h		;5a26   ; Funcion de MSX-DOS: 16
	call bdos		;5a28   ; bdos(16)
	ld hl,(059e1h)		;5a2b   ; lseek_v1
	ex de,hl			;5a2e
	ld a,00fh		;5a2f   ; Funcion de MSX-DOS: 15
	call bdos		;5a31   ; bdos(15)
	ld hl,(059e1h)		;5a34   ; lseek_v1
	ex de,hl			;5a37
	ld a,023h		;5a38   ; Funcion de MSX-DOS: 35
	call bdos		;5a3a   ; bdos(35)
	ld hl,(059e3h)		;5a3d   ; lseek_v2
	ld a,l			;5a40
	sub 003h		;5a41
	or h			;5a43
	jp nz,lseek_5A97		;5a44   ; if (lseek_v2 != 3) a 0x5A97
	ld hl,(059e1h)		;5a47   ; lseek_v1
	ld de,00021h		;5a4a
	add hl,de			;5a4d
	ld a,(hl)			;5a4e
	inc hl			;5a4f
	or (hl)			;5a50
	jp z,lseek_5A97		;5a51   ; if (*(int*)(lseek_v1+33) == 0) a 0x5A97
	ld hl,(059e1h)		;5a54   ; lseek_v1
	ld de,00021h		;5a57
	add hl,de			;5a5a
	ld a,(hl)			;5a5b
	sub 001h		;5a5c
	ld (hl),a			;5a5e
	inc hl			;5a5f
	ld a,(hl)			;5a60
	sbc a,000h		;5a61
	ld (hl),a			;5a63   ; *(int*)(lseek_v1+33)--
	ld de,06430h		;5a64   ; free_v1
	ld a,01ah		;5a67   ; Funcion de MSX-DOS: 26
	call bdos		;5a69   ; bdos(26)
	ld hl,(059e1h)		;5a6c   ; lseek_v1
	ex de,hl			;5a6f
	ld a,021h		;5a70   ; Funcion de MSX-DOS: 33
	call bdos		;5a72   ; bdos(33)
	ld bc,00000h		;5a75   ; BC = 0
lseek_5A78:
	ld a,c			;5a78
	sub 080h		;5a79
	ld a,b			;5a7b
	sbc a,000h		;5a7c
	jp nc,lseek_5A8F		;5a7e   ; if (BC >= 128) a 0x5A8F
	ld hl,06430h		;5a81   ; free_v1
	add hl,bc			;5a84
	ld a,(hl)			;5a85
	cp 01ah		;5a86
	jp z,lseek_5A8F		;5a88   ; if (free_v1[BC] == 26) a 0x5A8F
	inc bc			;5a8b
	jp lseek_5A78		;5a8c   ; BC = BC+1; a 0x5A78
lseek_5A8F:
	ld hl,(059e1h)		;5a8f   ; lseek_v1
	ld de,00024h		;5a92
	add hl,de			;5a95
	ld (hl),c			;5a96   ; *(lseek_v1+36) = (char)BC
lseek_5A97:
	ld hl,(059e1h)		;5a97   ; lseek_v1
	ld de,00021h		;5a9a
	add hl,de			;5a9d
	ld e,(hl)			;5a9e
	inc hl			;5a9f
	ld d,(hl)			;5aa0
	ld bc,00000h		;5aa1
	push bc			;5aa4
	push de			;5aa5
	ld hl,00000h		;5aa6
	push hl			;5aa9
	ld hl,00080h		;5aaa
	push hl			;5aad
	call largo_multiplica		;5aae   ; largo_multiplica()
	ld hl,(059e1h)		;5ab1   ; lseek_v1
	ld de,00024h		;5ab4   ; Primer parametro de largo_suma: 36
	add hl,de			;5ab7
	ld l,(hl)			;5ab8
	ld h,000h		;5ab9
	ld bc,00000h		;5abb
	push bc			;5abe
	push hl			;5abf
	call largo_suma		;5ac0   ; largo_suma(36)
	ld hl,00006h		;5ac3
	add hl,sp			;5ac6   ; Primer parametro de largo_suma_en: &s-6
	call largo_suma_en		;5ac7   ; r9 = largo_suma_en(&s-6, DE?)
	jp lseek_5AD1		;5aca   ; s0 = 0; s1 = *(int*)(lseek_v1+33); s2 = 0; s3 = 128; s4 = 0; s5 = *(lseek_v1+36); a 0x5AD1
lseek_5ACD:
	ld hl,0ffffh		;5acd
	ret			;5ad0
lseek_5AD1:
	ld hl,00002h		;5ad1
	add hl,sp			;5ad4   ; Primer parametro de largo_mete: &s2
	call largo_mete		;5ad5   ; largo_mete(&s2)
	ld hl,00000h		;5ad8
	push hl			;5adb
	ld hl,00000h		;5adc
	push hl			;5adf
	call largo_compara		;5ae0   ; r11 = largo_compara(DE?)
	jp nc,lseek_5AF5		;5ae3   ; s0 = 0; s1 = 0; if (nc?(char)r11) a 0x5AF5
	ld hl,00000h		;5ae6
	push hl			;5ae9
	ld hl,00000h		;5aea
	push hl			;5aed
	ld hl,00006h		;5aee
	add hl,sp			;5af1   ; Primer parametro de largo_guarda: &s-2
	call largo_guarda		;5af2   ; largo_guarda(&s-2); s2 = 0; s3 = 0
lseek_5AF5:
	ld hl,00002h		;5af5
	add hl,sp			;5af8   ; Primer parametro de largo_mete: &s-2
	call largo_mete		;5af9   ; largo_mete(&s-2)
	ld hl,00000h		;5afc
	push hl			;5aff
	ld hl,00080h		;5b00
	push hl			;5b03   ; Segundo parametro de largo_divide: 128
	call largo_divide		;5b04   ; largo_divide(DE?, 128)
	pop bc			;5b07   ; Fuera de la pila: un parametro
	pop af			;5b08
	ld hl,(059e1h)		;5b09   ; lseek_v1
	ld de,00021h		;5b0c
	add hl,de			;5b0f
	ld (hl),c			;5b10
	inc hl			;5b11
	ld (hl),b			;5b12   ; *(int*)(lseek_v1+33) = 128
	ld hl,00002h		;5b13
	add hl,sp			;5b16   ; Primer parametro de largo_mete: &s-2
	call largo_mete		;5b17   ; largo_mete(&s-2)
	ld hl,00000h		;5b1a
	push hl			;5b1d
	ld hl,00080h		;5b1e
	push hl			;5b21   ; Primer parametro de largo_resto: 128
	call largo_resto		;5b22   ; r16 = largo_resto(128)
	pop bc			;5b25   ; Fuera de la pila: un parametro
	pop af			;5b26
	ld hl,(059e1h)		;5b27   ; lseek_v1
	ld de,00024h		;5b2a
	add hl,de			;5b2d
	ld (hl),c			;5b2e   ; *(lseek_v1+36) = 128
	ld hl,00000h		;5b2f
	ret			;5b32

; ----------------------------------------------------------------------
; DATOS write_v1: Variable de write
;   0x5b33..0x5b35  (2 bytes)
DATA_write_v1:
	defb 000h,000h	; 5b33

; ----------------------------------------------------------------------
; DATOS write_v2: Variable de write
;   0x5b35..0x5b37  (2 bytes)
DATA_write_v2:
	defb 000h,000h	; 5b35

; ----------------------------------------------------------------------
; DATOS write_v3: Variable de write
;   0x5b37..0x5b39  (2 bytes)
DATA_write_v3:
	defb 000h,000h	; 5b37

; ----------------------------------------------------------------------
; DATOS write_v4: Variable de write
;   0x5b39..0x5b3b  (2 bytes)
DATA_write_v4:
	defb 000h,000h	; 5b39

; ======================================================================
; CODIGO 0x5b3b..0x5c9d  (354 bytes)
; ======================================================================


write:
	push hl			;5b3b
	ex de,hl			;5b3c
	ld (05b39h),hl		;5b3d   ; write_v4 = DE
	ld l,c			;5b40
	ld h,b			;5b41
	ld (05b37h),hl		;5b42   ; write_v3 = BC
	pop hl			;5b45   ; Primer parametro de fcb_de: HL
	call fcb_de		;5b46   ; r1 = fcb_de(HL, HL)
	ld (05b35h),hl		;5b49   ; write_v2 = r1
	ld a,l			;5b4c
	or h			;5b4d
	jp z,write_5B5E		;5b4e   ; if (r1 == 0) a 0x5B5E
	ld hl,(05b35h)		;5b51   ; write_v2
	ld de,00025h		;5b54
	add hl,de			;5b57
	ld a,(hl)			;5b58
	and 002h		;5b59
	jp nz,write_5B62		;5b5b   ; if ((*(write_v2+37)&2)) a 0x5B62
write_5B5E:
	ld hl,0ffffh		;5b5e
	ret			;5b61   ; vuelve con -1
write_5B62:
	ld hl,(05b35h)		;5b62   ; write_v2
	ld a,(hl)			;5b65
	cp 011h		;5b66
	jp c,write_5BCA		;5b68   ; if (*write_v2 < 17) a 0x5BCA
	ld hl,(05b37h)		;5b6b   ; write_v3
	ld (05b33h),hl		;5b6e   ; write_v1 = write_v3
write_5B71:
	ld hl,(05b33h)		;5b71   ; write_v1
	ld a,l			;5b74
	or h			;5b75
	jp z,write_5BC6		;5b76   ; if (write_v1 == 0) a 0x5BC6
	call mira_control_c		;5b79   ; mira_control_c()
	ld hl,(05b39h)		;5b7c   ; write_v4
	ld a,(hl)			;5b7f
	inc hl			;5b80
	ld (05b39h),hl		;5b81   ; write_v4++
	ld e,a			;5b84
	ld hl,(05b35h)		;5b85   ; write_v2
	ld a,(hl)			;5b88
	cp 011h		;5b89
	jp z,write_5BA0		;5b8b   ; A = *write_v2; if (*write_v2 == 17) a 0x5BA0
	cp 012h		;5b8e
	jp z,write_5BA8		;5b90   ; if (A == 18) a 0x5BA8
	cp 013h		;5b93
	jp z,write_5BB0		;5b95   ; if (A == 19) a 0x5BB0
	cp 015h		;5b98
	jp z,write_5BBC		;5b9a   ; if (A == 21) a 0x5BBC
	jp write_5BB8		;5b9d   ; a 0x5BB8
write_5BA0:
	ld a,002h		;5ba0   ; Funcion de MSX-DOS: 2
	call bdos		;5ba2   ; r3 = bdos(2)
	jp write_5BBC		;5ba5   ; a 0x5BBC
write_5BA8:
	ld a,005h		;5ba8   ; Funcion de MSX-DOS: 5
	call bdos		;5baa   ; r4 = bdos(5)
	jp write_5BBC		;5bad   ; a 0x5BBC
write_5BB0:
	ld a,004h		;5bb0   ; Funcion de MSX-DOS: 4
	call bdos		;5bb2   ; r5 = bdos(4)
	jp write_5BBC		;5bb5   ; a 0x5BBC
write_5BB8:
	ld hl,0ffffh		;5bb8
	ret			;5bbb   ; vuelve con -1
write_5BBC:
	ld hl,(05b33h)		;5bbc   ; write_v1
	dec hl			;5bbf
	ld (05b33h),hl		;5bc0   ; write_v1--
	jp write_5B71		;5bc3   ; a 0x5B71
write_5BC6:
	ld hl,(05b37h)		;5bc6   ; write_v3
	ret			;5bc9   ; vuelve con write_v3
write_5BCA:
	ld de,06430h		;5bca   ; free_v1
	ld a,01ah		;5bcd   ; Funcion de MSX-DOS: 26
	call bdos		;5bcf   ; bdos(26)
	ld hl,(05b39h)		;5bd2   ; write_v4
	ex de,hl			;5bd5
	push de			;5bd6   ; s0 = write_v4
write_5BD7:
	ld hl,(05b37h)		;5bd7   ; write_v3
	ld a,l			;5bda
	or h			;5bdb
	jp z,write_5C92		;5bdc   ; if (write_v3 == 0) a 0x5C92
	ld a,080h		;5bdf
	ld hl,(05b35h)		;5be1   ; write_v2
	ld de,00024h		;5be4
	add hl,de			;5be7
	sub (hl)			;5be8
	ld e,a			;5be9   ; Segundo parametro de min: 128-*(write_v2+36)
	ld d,000h		;5bea
	ld hl,(05b37h)		;5bec   ; Primer parametro de min: write_v3
	call min		;5bef   ; r7 = min(write_v3, 128-*(write_v2+36))
	ld (05b33h),hl		;5bf2   ; write_v1 = r7
	ld a,l			;5bf5
	sub 080h		;5bf6
	ld a,h			;5bf8
	sbc a,000h		;5bf9
	jp c,write_5C0A		;5bfb   ; if (r7 < 128) a 0x5C0A
	ld hl,(05b35h)		;5bfe   ; write_v2
	ld de,00024h		;5c01
	add hl,de			;5c04
	ld a,(hl)			;5c05
	or a			;5c06
	jp z,write_5C22		;5c07   ; DE = 36; if (!*(write_v2+36)) a 0x5C22
write_5C0A:
	ld hl,(05b35h)		;5c0a   ; write_v2
	ex de,hl			;5c0d
	ld a,021h		;5c0e   ; Funcion de MSX-DOS: 33
	call bdos		;5c10   ; r8 = bdos(33)
	or a			;5c13
	jp z,write_5C22		;5c14   ; if (!r8) a 0x5C22
	ld c,01ah		;5c17   ; Con que: 26
	ld de,00080h		;5c19   ; Cuantos bytes: 128
	ld hl,06430h		;5c1c   ; Desde: free_v1
	call rellena_memoria		;5c1f   ; rellena_memoria(free_v1, 128, 26)
write_5C22:
	ld hl,(05b33h)		;5c22   ; write_v1
	ld c,l			;5c25   ; Cuantos bytes: write_v1
	ld b,h			;5c26
	ld hl,(05b35h)		;5c27   ; write_v2
	ld de,00024h		;5c2a
	add hl,de			;5c2d
	ld e,(hl)			;5c2e
	ld d,000h		;5c2f
	ld hl,06430h		;5c31   ; free_v1
	add hl,de			;5c34   ; A donde: free_v1+*(write_v2+36)
	ex de,hl			;5c35
	ld hl,(05b39h)		;5c36   ; De donde: write_v4
	call copia_memoria		;5c39   ; copia_memoria(write_v4, free_v1+*(write_v2+36), write_v1)
	ld hl,(05b35h)		;5c3c   ; write_v2
	ex de,hl			;5c3f
	ld a,022h		;5c40   ; Funcion de MSX-DOS: 34
	call bdos		;5c42   ; r11 = bdos(34)
	or a			;5c45
	jp nz,write_5C92		;5c46   ; if (r11) a 0x5C92
	ld hl,(05b33h)		;5c49   ; write_v1
	ld a,l			;5c4c
	ld hl,(05b35h)		;5c4d   ; write_v2
	ld de,00024h		;5c50
	add hl,de			;5c53
	add a,(hl)			;5c54
	ld (hl),a			;5c55   ; *(write_v2+36) = write_v1+*(write_v2+36)
	cp 080h		;5c56
	jp c,write_5C74		;5c58   ; DE = 36; if ((write_v1+*(write_v2+36)) < 128) a 0x5C74
	ld hl,(05b35h)		;5c5b   ; write_v2
	ld de,00024h		;5c5e
	add hl,de			;5c61
	ld (hl),000h		;5c62   ; *(write_v2+36) = 0
	ld hl,(05b35h)		;5c64   ; write_v2
	ld de,00021h		;5c67
	add hl,de			;5c6a
	ld a,(hl)			;5c6b
	add a,001h		;5c6c
	ld (hl),a			;5c6e
	inc hl			;5c6f
	ld a,(hl)			;5c70
	adc a,000h		;5c71
	ld (hl),a			;5c73   ; *(int*)(write_v2+33)++; DE = 33
write_5C74:
	ld hl,(05b33h)		;5c74   ; write_v1
	ex de,hl			;5c77
	ld hl,(05b39h)		;5c78   ; write_v4
	add hl,de			;5c7b
	ld (05b39h),hl		;5c7c   ; write_v4 += write_v1
	ld hl,(05b33h)		;5c7f   ; write_v1
	ex de,hl			;5c82
	ld hl,(05b37h)		;5c83   ; write_v3
	ld a,l			;5c86
	sub e			;5c87
	ld l,a			;5c88
	ld a,h			;5c89
	sbc a,d			;5c8a
	ld h,a			;5c8b
	ld (05b37h),hl		;5c8c   ; write_v3 -= write_v1
	jp write_5BD7		;5c8f   ; a 0x5BD7
write_5C92:
	pop de			;5c92
	ld hl,(05b39h)		;5c93   ; write_v4
	ld a,l			;5c96
	sub e			;5c97
	ld l,a			;5c98
	ld a,h			;5c99
	sbc a,d			;5c9a
	ld h,a			;5c9b
	ret			;5c9c   ; vuelve con write_v4-s0

; ----------------------------------------------------------------------
; DATOS read_v1: Variable de read
;   0x5c9d..0x5c9f  (2 bytes)
DATA_read_v1:
	defb 000h,000h	; 5c9d

; ----------------------------------------------------------------------
; DATOS read_v2: Variable de read
;   0x5c9f..0x5ca1  (2 bytes)
DATA_read_v2:
	defb 000h,000h	; 5c9f

; ----------------------------------------------------------------------
; DATOS read_v3: Variable de read
;   0x5ca1..0x5ca3  (2 bytes)
DATA_read_v3:
	defb 000h,000h	; 5ca1

; ----------------------------------------------------------------------
; DATOS read_v4: Variable de read
;   0x5ca3..0x5ca5  (2 bytes)
DATA_read_v4:
	defb 000h,000h	; 5ca3

; ======================================================================
; CODIGO 0x5ca5..0x5dc9  (292 bytes)
; ======================================================================


read:
	push hl			;5ca5
	ex de,hl			;5ca6
	ld (05ca3h),hl		;5ca7   ; read_v4 = DE
	ld l,c			;5caa
	ld h,b			;5cab
	ld (05ca1h),hl		;5cac   ; read_v3 = BC
	pop hl			;5caf   ; Primer parametro de fcb_de: HL
	call fcb_de		;5cb0   ; r1 = fcb_de(HL, HL)
	ld (05c9fh),hl		;5cb3   ; read_v2 = r1
	ld a,l			;5cb6
	or h			;5cb7
	jp z,read_5CC8		;5cb8   ; if (r1 == 0) a 0x5CC8
	ld hl,(05c9fh)		;5cbb   ; read_v2
	ld de,00025h		;5cbe
	add hl,de			;5cc1
	ld a,(hl)			;5cc2
	and 001h		;5cc3
	jp nz,read_5CCC		;5cc5   ; DE = 37; if ((*(read_v2+37)&1)) a 0x5CCC
read_5CC8:
	ld hl,0ffffh		;5cc8
	ret			;5ccb   ; vuelve con -1
read_5CCC:
	ld hl,(05c9fh)		;5ccc   ; read_v2
	ld a,(hl)			;5ccf
	cp 011h		;5cd0
	jp c,read_5D31		;5cd2   ; if (*read_v2 < 17) a 0x5D31
	ld hl,(05c9fh)		;5cd5   ; read_v2
	ld a,(hl)			;5cd8
	cp 011h		;5cd9
	jp z,read_5CEB		;5cdb   ; A = *read_v2; if (*read_v2 == 17) a 0x5CEB
	cp 014h		;5cde
	jp z,read_5CF5		;5ce0   ; if (A == 20) a 0x5CF5
	cp 015h		;5ce3
	jp z,read_5D29		;5ce5   ; if (A == 21) a 0x5D29
	jp read_5D2D		;5ce8   ; a 0x5D2D
read_5CEB:
	ld hl,(05ca1h)		;5ceb   ; read_v3
	ex de,hl			;5cee
	ld hl,(05ca3h)		;5cef   ; read_v4
	jp lee_del_teclado		;5cf2   ; vuelve con lee_del_teclado(read_v4, read_v3)
read_5CF5:
	ld hl,00000h		;5cf5
	ld (05c9dh),hl		;5cf8   ; read_v1 = 0
read_5CFB:
	ld hl,(05ca1h)		;5cfb   ; read_v3
	ex de,hl			;5cfe
	ld hl,(05c9dh)		;5cff   ; read_v1
	ld a,l			;5d02
	sub e			;5d03
	ld a,h			;5d04
	sbc a,d			;5d05
	jp nc,read_5D25		;5d06   ; if (read_v1 >= read_v3u) a 0x5D25
	ld a,003h		;5d09   ; Funcion de MSX-DOS: 3
	call bdos		;5d0b   ; r2 = bdos(3)
	ld hl,(05ca3h)		;5d0e   ; read_v4
	ld (hl),a			;5d11   ; *read_v4 = r2
	inc hl			;5d12
	ld (05ca3h),hl		;5d13   ; read_v4++
	cp 01ah		;5d16
	jp z,read_5D25		;5d18   ; if (r2 == 26) a 0x5D25
	ld hl,(05c9dh)		;5d1b   ; read_v1
	inc hl			;5d1e
	ld (05c9dh),hl		;5d1f   ; read_v1++
	jp read_5CFB		;5d22   ; a 0x5CFB
read_5D25:
	ld hl,(05c9dh)		;5d25   ; read_v1
	ret			;5d28   ; vuelve con read_v1
read_5D29:
	ld hl,00000h		;5d29
	ret			;5d2c   ; vuelve con 0
read_5D2D:
	ld hl,0ffffh		;5d2d
	ret			;5d30   ; vuelve con -1
read_5D31:
	ld de,06430h		;5d31   ; free_v1
	ld a,01ah		;5d34   ; Funcion de MSX-DOS: 26
	call bdos		;5d36   ; bdos(26)
	ld hl,(05ca3h)		;5d39   ; read_v4
	ex de,hl			;5d3c
	push de			;5d3d   ; s0 = read_v4; DE = read_v4
read_5D3E:
	ld hl,(05ca1h)		;5d3e   ; read_v3
	ld a,l			;5d41
	or h			;5d42
	jp z,read_5DBE		;5d43   ; if (read_v3 == 0) a 0x5DBE
	ld hl,(05c9fh)		;5d46   ; read_v2
	ex de,hl			;5d49
	ld a,021h		;5d4a   ; Funcion de MSX-DOS: 33
	call bdos		;5d4c   ; r4 = bdos(33)
	or a			;5d4f
	jp nz,read_5DBE		;5d50   ; if (r4) a 0x5DBE
	ld a,080h		;5d53
	ld hl,(05c9fh)		;5d55   ; read_v2
	ld de,00024h		;5d58
	add hl,de			;5d5b
	sub (hl)			;5d5c
	ld e,a			;5d5d   ; Segundo parametro de min: 128-*(read_v2+36)
	ld d,000h		;5d5e
	ld hl,(05ca1h)		;5d60   ; Primer parametro de min: read_v3
	call min		;5d63   ; r5 = min(read_v3, 128-*(read_v2+36))
	ld c,l			;5d66   ; Cuantos bytes: r5
	ld b,h			;5d67
	push bc			;5d68   ; Cuarto parametro: r5
	ld hl,(05ca3h)		;5d69   ; read_v4
	push hl			;5d6c
	ld hl,(05c9fh)		;5d6d   ; read_v2
	ld de,00024h		;5d70
	add hl,de			;5d73
	ld e,(hl)			;5d74
	ld d,000h		;5d75
	ld hl,06430h		;5d77   ; free_v1
	add hl,de			;5d7a   ; De donde: free_v1+*(read_v2+36)
	pop de			;5d7b   ; A donde: read_v4
	call copia_memoria		;5d7c   ; copia_memoria(free_v1+*(read_v2+36), read_v4, r5, r5)
	pop bc			;5d7f   ; Fuera de la pila: un parametro
	ld a,c			;5d80
	ld hl,(05c9fh)		;5d81   ; read_v2
	ld de,00024h		;5d84
	add hl,de			;5d87
	add a,(hl)			;5d88
	ld (hl),a			;5d89   ; *(read_v2+36) = (char)r5+*(read_v2+36)
	cp 080h		;5d8a
	jp c,read_5DA8		;5d8c   ; DE = 36; BC = r5; if (((char)BC+*(read_v2+36)) < 128) a 0x5DA8
	ld hl,(05c9fh)		;5d8f   ; read_v2
	ld de,00024h		;5d92
	add hl,de			;5d95
	ld (hl),000h		;5d96   ; *(read_v2+36) = 0
	ld hl,(05c9fh)		;5d98   ; read_v2
	ld de,00021h		;5d9b
	add hl,de			;5d9e
	ld a,(hl)			;5d9f
	add a,001h		;5da0
	ld (hl),a			;5da2
	inc hl			;5da3
	ld a,(hl)			;5da4
	adc a,000h		;5da5
	ld (hl),a			;5da7   ; *(int*)(read_v2+33)++; DE = 33
read_5DA8:
	ld hl,(05ca3h)		;5da8   ; read_v4
	add hl,bc			;5dab
	ld (05ca3h),hl		;5dac   ; read_v4 += BC
	ld hl,(05ca1h)		;5daf   ; read_v3
	ld a,l			;5db2
	sub c			;5db3
	ld l,a			;5db4
	ld a,h			;5db5
	sbc a,b			;5db6
	ld h,a			;5db7
	ld (05ca1h),hl		;5db8   ; read_v3 -= BC
	jp read_5D3E		;5dbb   ; a 0x5D3E
read_5DBE:
	pop de			;5dbe
	ld hl,(05ca3h)		;5dbf   ; read_v4
	ld a,l			;5dc2
	sub e			;5dc3
	ld l,a			;5dc4
	ld a,h			;5dc5
	sbc a,d			;5dc6
	ld h,a			;5dc7
	ret			;5dc8   ; vuelve con read_v4-s0

; ----------------------------------------------------------------------
; DATOS lee_del_teclado_v1: Variable de lee_del_teclado
;   0x5dc9..0x5dca  (1 bytes)
DATA_lee_del_teclado_v1:
	defb 000h	; 5dc9

; ----------------------------------------------------------------------
; DATOS lee_del_teclado_v2: Variable de lee_del_teclado
;   0x5dca..0x5dcb  (1 bytes)
DATA_lee_del_teclado_v2:
	defb 000h	; 5dca

; ----------------------------------------------------------------------
; DATOS lee_del_teclado_v3: Datos de lee_del_teclado
;   0x5dcb..0x5eca  (255 bytes)
DATA_lee_del_teclado_v3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5dcb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5ddb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5deb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5dfb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e0b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e1b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e2b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e3b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e4b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e5b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e6b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e7b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e8b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e9b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5eab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5ebb  ...............

; ----------------------------------------------------------------------
; DATOS lee_del_teclado_v4: Variable de lee_del_teclado
;   0x5eca..0x5ecc  (2 bytes)
DATA_lee_del_teclado_v4:
	defb 000h,000h	; 5eca

; ----------------------------------------------------------------------
; DATOS lee_del_teclado_v5: Variable de lee_del_teclado
;   0x5ecc..0x5ece  (2 bytes)
DATA_lee_del_teclado_v5:
	defb 000h,000h	; 5ecc

; ======================================================================
; CODIGO 0x5ece..0x5f57  (137 bytes)
; ======================================================================


lee_del_teclado:
	ld (05ecah),hl		;5ece   ; lee_del_teclado_v4 = HL
	ld hl,(05ecch)		;5ed1   ; lee_del_teclado_v5
	ld a,l			;5ed4
	or h			;5ed5
	jp nz,lee_del_teclado_5F24		;5ed6   ; HL = lee_del_teclado_v5; if (HL != 0) a 0x5F24
	push de			;5ed9
	ld a,0fdh		;5eda
	ld (05dc9h),a		;5edc   ; lee_del_teclado_v1 = 253
	ld de,05dc9h		;5edf   ; lee_del_teclado_v1
	ld a,00ah		;5ee2   ; Funcion de MSX-DOS: 10
	call bdos		;5ee4   ; bdos(10)
	ld e,00ah		;5ee7
	ld a,002h		;5ee9   ; Funcion de MSX-DOS: 2
	call bdos		;5eeb   ; bdos(2)
	pop de			;5eee
	ld a,(05dcbh)		;5eef   ; lee_del_teclado_v3
	cp 01ah		;5ef2
	jp nz,lee_del_teclado_5EFB		;5ef4   ; if (lee_del_teclado_v3 != 26) a 0x5EFB
	ld hl,00000h		;5ef7
	ret			;5efa   ; vuelve con 0
lee_del_teclado_5EFB:
	push de			;5efb
	ld hl,05dcbh		;5efc   ; lee_del_teclado_v3
	ld (05ecch),hl		;5eff   ; lee_del_teclado_v5 = lee_del_teclado_v3
	ld hl,05dcah		;5f02   ; lee_del_teclado_v2
	ld l,(hl)			;5f05
	ld h,000h		;5f06
	ld de,05dcbh		;5f08   ; lee_del_teclado_v3
	add hl,de			;5f0b
	ld (hl),00dh		;5f0c   ; lee_del_teclado_v3[lee_del_teclado_v2] = 13
	ld hl,05dcbh		;5f0e   ; lee_del_teclado_v3
	ld a,(05dcah)		;5f11   ; lee_del_teclado_v2
	inc a			;5f14
	ld e,a			;5f15
	ld d,000h		;5f16
	add hl,de			;5f18
	ld (hl),00ah		;5f19   ; lee_del_teclado_v3[lee_del_teclado_v2+1] = 10
	ld a,(05dcah)		;5f1b   ; lee_del_teclado_v2
	add a,002h		;5f1e
	ld (05dcah),a		;5f20   ; lee_del_teclado_v2 = lee_del_teclado_v2+2
	pop de			;5f23   ; HL = lee_del_teclado_v3+(lee_del_teclado_v2+1)
lee_del_teclado_5F24:
	ex de,hl			;5f24
	ld a,(05dcah)		;5f25   ; lee_del_teclado_v2
	ld e,a			;5f28   ; Segundo parametro de min: lee_del_teclado_v2
	ld d,000h		;5f29
	call min		;5f2b   ; r3 = min(DE, lee_del_teclado_v2)
	ex de,hl			;5f2e
	push de			;5f2f
	ld c,e			;5f30   ; Cuantos bytes: r3
	ld b,d			;5f31
	ld hl,(05ecah)		;5f32   ; A donde: lee_del_teclado_v4
	ex de,hl			;5f35
	ld hl,(05ecch)		;5f36   ; De donde: lee_del_teclado_v5
	call copia_memoria		;5f39   ; copia_memoria(lee_del_teclado_v5, lee_del_teclado_v4, r3)
	pop de			;5f3c
	ld hl,(05ecch)		;5f3d   ; lee_del_teclado_v5
	add hl,de			;5f40
	ld (05ecch),hl		;5f41   ; lee_del_teclado_v5 += r3
	ld a,(05dcah)		;5f44   ; lee_del_teclado_v2
	sub e			;5f47
	ld (05dcah),a		;5f48   ; lee_del_teclado_v2 = lee_del_teclado_v2-(char)r3
	or a			;5f4b
	jp nz,lee_del_teclado_5F55		;5f4c   ; HL = lee_del_teclado_v5+r3; DE = r3; if ((lee_del_teclado_v2-(char)DE)) a 0x5F55
	ld hl,00000h		;5f4f
	ld (05ecch),hl		;5f52   ; lee_del_teclado_v5 = 0; HL = 0
lee_del_teclado_5F55:
	ex de,hl			;5f55
	ret			;5f56   ; vuelve con DE

; ----------------------------------------------------------------------
; DATOS close_v1: Variable de close
;   0x5f57..0x5f59  (2 bytes)
DATA_close_v1:
	defb 000h,000h	; 5f57

; ======================================================================
; CODIGO 0x5f59..0x5fb1  (88 bytes)
; ======================================================================


close:
	ld (05f57h),hl		;5f59   ; close_v1 = HL
	call fcb_de		;5f5c   ; r1 = fcb_de(HL, DE)
	ex de,hl			;5f5f
	ld a,e			;5f60
	or d			;5f61
	jp nz,close_5F69		;5f62   ; DE = r1; if (DE != 0) a 0x5F69
	ld hl,0ffffh		;5f65
	ret			;5f68   ; vuelve con -1
close_5F69:
	ld a,(de)			;5f69
	cp 011h		;5f6a
	jp c,close_5F74		;5f6c   ; if (*DE < 17) a 0x5F74
	ld c,000h		;5f6f
	jp close_5F9B		;5f71   ; BC = (hi(BC):0); a 0x5F9B
close_5F74:
	push de			;5f74
	ld a,010h		;5f75   ; Funcion de MSX-DOS: 16
	call bdos		;5f77   ; r2 = bdos(16)
	ld c,a			;5f7a
	pop de			;5f7b
	ld hl,00025h		;5f7c
	add hl,de			;5f7f
	ld a,(hl)			;5f80
	and 080h		;5f81
	jp z,close_5F9B		;5f83   ; BC = (hi(BC?):r2); if (!(*(DE+37)&128)) a 0x5F9B
	push bc			;5f86   ; Segundo parametro: BC
	push de			;5f87
	ld hl,0000ch		;5f88
	add hl,de			;5f8b   ; Desde: DE+12
	ld de,00015h		;5f8c   ; Cuantos bytes: 21
	ld c,000h		;5f8f   ; Con que: 0
	call rellena_memoria		;5f91   ; rellena_memoria(DE+12, 21, 0)
	pop de			;5f94
	ld a,013h		;5f95   ; Funcion de MSX-DOS: 19
	call bdos		;5f97   ; bdos(19, BC)
	pop bc			;5f9a   ; Fuera de la pila: un parametro
close_5F9B:
	push bc			;5f9b   ; Segundo parametro de suelta_fcb: BC
	ld hl,(05f57h)		;5f9c   ; Primer parametro de suelta_fcb: close_v1
	call suelta_fcb		;5f9f   ; suelta_fcb(close_v1, BC)
	pop bc			;5fa2   ; Fuera de la pila: un parametro
	ld a,c			;5fa3
	cp 0ffh		;5fa4
	jp nz,close_5FAD		;5fa6   ; if ((char)BC != 255) a 0x5FAD
	ld hl,0ffffh		;5fa9
	ret			;5fac   ; vuelve con -1
close_5FAD:
	ld hl,00000h		;5fad
	ret			;5fb0   ; vuelve con 0

; ----------------------------------------------------------------------
; DATOS creat_v1: Variable de creat
;   0x5fb1..0x5fb3  (2 bytes)
DATA_creat_v1:
	defb 000h,000h	; 5fb1

; ----------------------------------------------------------------------
; DATOS creat_v2: Variable de creat
;   0x5fb3..0x5fb5  (2 bytes)
DATA_creat_v2:
	defb 000h,000h	; 5fb3

; ----------------------------------------------------------------------
; DATOS creat_v3: Variable de creat
;   0x5fb5..0x5fb7  (2 bytes)
DATA_creat_v3:
	defb 000h,000h	; 5fb5

; ======================================================================
; CODIGO 0x5fb7..0x6026  (111 bytes)
; ======================================================================


creat:
	ld (05fb5h),hl		;5fb7   ; creat_v3 = HL
	call fcb_nuevo		;5fba   ; r1 = fcb_nuevo()
	ld (05fb3h),hl		;5fbd   ; creat_v2 = r1
	ld a,l			;5fc0
	and h			;5fc1
	inc a			;5fc2
	jp nz,creat_5FCA		;5fc3   ; if (r1 != -1) a 0x5FCA
	ld hl,0ffffh		;5fc6
	ret			;5fc9   ; vuelve con -1
creat_5FCA:
	ld hl,(05fb3h)		;5fca   ; creat_v2
	add hl,hl			;5fcd
	ld de,064b0h		;5fce   ; free_v2
	add hl,de			;5fd1
	ld a,(hl)			;5fd2
	inc hl			;5fd3
	ld h,(hl)			;5fd4
	ld l,a			;5fd5   ; Segundo parametro de nombre_a_fcb: free_v2[creat_v2]
	ld (05fb1h),hl		;5fd6   ; creat_v1 = free_v2[creat_v2]
	ex de,hl			;5fd9
	ld hl,(05fb5h)		;5fda   ; Primer parametro de nombre_a_fcb: creat_v3
	call nombre_a_fcb		;5fdd   ; r2 = nombre_a_fcb(creat_v3, free_v2[creat_v2])
	ld a,l			;5fe0
	or h			;5fe1
	jp z,creat_5FEF		;5fe2   ; if (r2 == 0) a 0x5FEF
	ld hl,(05fb3h)		;5fe5   ; Primer parametro de suelta_fcb: creat_v2
	call suelta_fcb		;5fe8   ; r3 = suelta_fcb(creat_v2)
	ld hl,0ffffh		;5feb
	ret			;5fee   ; vuelve con -1
creat_5FEF:
	ld hl,(05fb1h)		;5fef   ; creat_v1
	ld de,00025h		;5ff2
	add hl,de			;5ff5
	ld (hl),002h		;5ff6   ; *(creat_v1+37) = 2
	ld hl,(05fb1h)		;5ff8   ; creat_v1
	ld a,(hl)			;5ffb
	cp 011h		;5ffc
	jp nc,creat_6022		;5ffe   ; DE = 37; if (*creat_v1 >= 17) a 0x6022
	ld hl,(05fb1h)		;6001   ; creat_v1
	ex de,hl			;6004
	ld a,013h		;6005   ; Funcion de MSX-DOS: 19
	call bdos		;6007   ; bdos(19)
	ld hl,(05fb1h)		;600a   ; creat_v1
	ex de,hl			;600d
	ld a,016h		;600e   ; Funcion de MSX-DOS: 22
	call bdos		;6010   ; r5 = bdos(22)
	cp 0ffh		;6013
	jp nz,creat_6022		;6015   ; if (r5 != 255) a 0x6022
	ld hl,(05fb3h)		;6018   ; Primer parametro de suelta_fcb: creat_v2
	call suelta_fcb		;601b   ; r6 = suelta_fcb(creat_v2)
	ld hl,0ffffh		;601e
	ret			;6021   ; vuelve con -1
creat_6022:
	ld hl,(05fb3h)		;6022   ; creat_v2
	ret			;6025   ; vuelve con creat_v2

; ----------------------------------------------------------------------
; DATOS open_v1: Variable de open
;   0x6026..0x6028  (2 bytes)
DATA_open_v1:
	defb 000h,000h	; 6026

; ----------------------------------------------------------------------
; DATOS open_v2: Variable de open
;   0x6028..0x602a  (2 bytes)
DATA_open_v2:
	defb 000h,000h	; 6028

; ----------------------------------------------------------------------
; DATOS open_v3: Variable de open
;   0x602a..0x602c  (2 bytes)
DATA_open_v3:
	defb 000h,000h	; 602a

; ----------------------------------------------------------------------
; DATOS open_v4: Variable de open
;   0x602c..0x602e  (2 bytes)
DATA_open_v4:
	defb 000h,000h	; 602c

; ======================================================================
; CODIGO 0x602e..0x60c0  (146 bytes)
; ======================================================================


open:
	ld (0602ch),hl		;602e   ; open_v4 = HL
	ex de,hl			;6031
	ld (0602ah),hl		;6032   ; open_v3 = DE
	inc h			;6035
	dec h			;6036
	jp m,open_6047		;6037   ; DE = HL; if (DE < 0) a 0x6047
	ld hl,(0602ah)		;603a   ; open_v3
	ex de,hl			;603d
	ld hl,00002h		;603e
	call compara_con_signo		;6041
	jp nc,open_604B		;6044   ; if (2 >= open_v3) a 0x604B
open_6047:
	ld hl,0ffffh		;6047
	ret			;604a   ; vuelve con -1
open_604B:
	call fcb_nuevo		;604b   ; r1 = fcb_nuevo()
	ld (06028h),hl		;604e   ; open_v2 = r1
	ld a,l			;6051
	and h			;6052
	inc a			;6053
	jp nz,open_605B		;6054   ; if (r1 != -1) a 0x605B
	ld hl,0ffffh		;6057
	ret			;605a   ; vuelve con -1
open_605B:
	ld hl,(06028h)		;605b   ; open_v2
	add hl,hl			;605e
	ld de,064b0h		;605f   ; free_v2
	add hl,de			;6062
	ld a,(hl)			;6063
	inc hl			;6064
	ld h,(hl)			;6065
	ld l,a			;6066   ; Segundo parametro de nombre_a_fcb: free_v2[open_v2]
	ld (06026h),hl		;6067   ; open_v1 = free_v2[open_v2]
	ex de,hl			;606a
	ld hl,(0602ch)		;606b   ; Primer parametro de nombre_a_fcb: open_v4
	call nombre_a_fcb		;606e   ; r2 = nombre_a_fcb(open_v4, free_v2[open_v2])
	ld a,l			;6071
	or h			;6072
	jp z,open_6080		;6073   ; if (r2 == 0) a 0x6080
	ld hl,(06028h)		;6076   ; Primer parametro de suelta_fcb: open_v2
	call suelta_fcb		;6079   ; r3 = suelta_fcb(open_v2)
	ld hl,0ffffh		;607c
	ret			;607f   ; vuelve con -1
open_6080:
	ld hl,(0602ah)		;6080   ; open_v3
	inc hl			;6083
	ld a,l			;6084
	ld hl,(06026h)		;6085   ; open_v1
	ld de,00025h		;6088
	add hl,de			;608b
	ld (hl),a			;608c   ; *(open_v1+37) = (char)(open_v3+1)
	ld hl,(06026h)		;608d   ; open_v1
	ld a,(hl)			;6090
	cp 011h		;6091
	jp nc,open_60AE		;6093   ; DE = 37; if (*open_v1 >= 17) a 0x60AE
	ld hl,(06026h)		;6096   ; open_v1
	ex de,hl			;6099
	ld a,00fh		;609a   ; Funcion de MSX-DOS: 15
	call bdos		;609c   ; r4 = bdos(15)
	cp 0ffh		;609f
	jp nz,open_60AE		;60a1   ; if (r4 != 255) a 0x60AE
	ld hl,(06028h)		;60a4   ; Primer parametro de suelta_fcb: open_v2
	call suelta_fcb		;60a7   ; r5 = suelta_fcb(open_v2)
	ld hl,0ffffh		;60aa
	ret			;60ad   ; vuelve con -1
open_60AE:
	ld hl,(06028h)		;60ae   ; open_v2
	ret			;60b1   ; vuelve con open_v2
es_dispositivo:
	call fcb_de		;60b2   ; r1 = fcb_de(HL, DE)
	ld a,(hl)			;60b5
	cp 011h		;60b6
	jp c,es_dispositivo_60BE		;60b8   ; if (*r1 < 17) a 0x60BE
	ld a,001h		;60bb
	ret			;60bd   ; vuelve con 1
es_dispositivo_60BE:
	xor a			;60be
	ret			;60bf   ; vuelve con 0

; ----------------------------------------------------------------------
; DATOS nombre_a_fcb_v1: Variable de nombre_a_fcb
;   0x60c0..0x60c2  (2 bytes)
DATA_nombre_a_fcb_v1:
	defb 000h,000h	; 60c0

; ----------------------------------------------------------------------
; DATOS nombre_a_fcb_v2: Variable de nombre_a_fcb
;   0x60c2..0x60c4  (2 bytes)
DATA_nombre_a_fcb_v2:
	defb 000h,000h	; 60c2

; ----------------------------------------------------------------------
; DATOS nombre_a_fcb_v3: Variable de nombre_a_fcb
;   0x60c4..0x60c6  (2 bytes)
DATA_nombre_a_fcb_v3:
	defb 000h,000h	; 60c4

; ======================================================================
; CODIGO 0x60c6..0x61af  (233 bytes)
; ======================================================================


nombre_a_fcb:
	ld (060c4h),hl		;60c6   ; nombre_a_fcb_v3 = HL
	ex de,hl			;60c9
	ld (060c2h),hl		;60ca   ; nombre_a_fcb_v2 = DE
	ld hl,(060c4h)		;60cd   ; nombre_a_fcb_v3
	ld (060c0h),hl		;60d0   ; nombre_a_fcb_v1 = nombre_a_fcb_v3
	ld c,000h		;60d3   ; Con que: 0
	ld de,00026h		;60d5   ; Cuantos bytes: 38
	ld hl,(060c2h)		;60d8   ; Desde: nombre_a_fcb_v2
	call rellena_memoria		;60db   ; rellena_memoria(nombre_a_fcb_v2, 38, 0)
	ld c,020h		;60de   ; Con que: 32
	ld de,0000bh		;60e0   ; Cuantos bytes: 11
	ld hl,(060c2h)		;60e3   ; nombre_a_fcb_v2
	inc hl			;60e6   ; Desde: nombre_a_fcb_v2+1
	call rellena_memoria		;60e7   ; rellena_memoria(nombre_a_fcb_v2+1, 11, 32)
	ld hl,(060c0h)		;60ea   ; Primer parametro de que_dispositivo: nombre_a_fcb_v1
	call que_dispositivo		;60ed   ; r3 = que_dispositivo(nombre_a_fcb_v1, DE?)
	ld hl,(060c2h)		;60f0   ; nombre_a_fcb_v2
	ld (hl),a			;60f3   ; *nombre_a_fcb_v2 = r3
	or a			;60f4
	jp z,nombre_a_fcb_6105		;60f5   ; if (!r3) a 0x6105
	ld hl,(060c0h)		;60f8   ; nombre_a_fcb_v1
	inc hl			;60fb
	inc hl			;60fc
	inc hl			;60fd
	inc hl			;60fe
	ld (060c0h),hl		;60ff   ; nombre_a_fcb_v1 += 4
	jp nombre_a_fcb_6135		;6102   ; a 0x6135
nombre_a_fcb_6105:
	ld hl,(060c0h)		;6105   ; nombre_a_fcb_v1
	ld a,(hl)			;6108
	or a			;6109
	jp z,nombre_a_fcb_6135		;610a   ; if (!*nombre_a_fcb_v1) a 0x6135
	ld hl,(060c0h)		;610d   ; nombre_a_fcb_v1
	inc hl			;6110
	ld a,(hl)			;6111
	cp 03ah		;6112
	jp nz,nombre_a_fcb_6135		;6114   ; if (*(nombre_a_fcb_v1+1) != 58':') a 0x6135
	ld hl,(060c0h)		;6117   ; nombre_a_fcb_v1
	ld a,(hl)			;611a   ; Letra: *nombre_a_fcb_v1
	call toupper		;611b   ; r4 = toupper(*nombre_a_fcb_v1)
	add a,0c0h		;611e
	ld hl,(060c2h)		;6120   ; nombre_a_fcb_v2
	ld (hl),a			;6123   ; *nombre_a_fcb_v2 = r4-64
	cp 011h		;6124
	jp c,nombre_a_fcb_612D		;6126   ; if ((r4-64) < 17) a 0x612D
	ld hl,0ffffh		;6129
	ret			;612c   ; vuelve con -1
nombre_a_fcb_612D:
	ld hl,(060c0h)		;612d   ; nombre_a_fcb_v1
	inc hl			;6130
	inc hl			;6131
	ld (060c0h),hl		;6132   ; nombre_a_fcb_v1 += 2
nombre_a_fcb_6135:
	ld bc,00008h		;6135   ; Tercer parametro de trozo_de_nombre: 8
	ld hl,(060c2h)		;6138   ; nombre_a_fcb_v2
	inc hl			;613b   ; Segundo parametro de trozo_de_nombre: nombre_a_fcb_v2+1
	ex de,hl			;613c
	ld hl,(060c0h)		;613d   ; Primer parametro de trozo_de_nombre: nombre_a_fcb_v1
	call trozo_de_nombre		;6140   ; r5 = trozo_de_nombre(nombre_a_fcb_v1, nombre_a_fcb_v2+1, 8)
	ld (060c0h),hl		;6143   ; nombre_a_fcb_v1 = r5
	ld a,l			;6146
	or h			;6147
	jp z,nombre_a_fcb_6179		;6148   ; if (r5 == 0) a 0x6179
	ld hl,(060c0h)		;614b   ; nombre_a_fcb_v1
	ld a,(hl)			;614e
	cp 02eh		;614f
	jp nz,nombre_a_fcb_6171		;6151   ; if (*nombre_a_fcb_v1 != 46'.') a 0x6171
	ld bc,00003h		;6154   ; Tercer parametro de trozo_de_nombre: 3
	ld hl,(060c2h)		;6157   ; nombre_a_fcb_v2
	ld de,00009h		;615a
	add hl,de			;615d   ; Segundo parametro de trozo_de_nombre: nombre_a_fcb_v2+9
	ex de,hl			;615e
	ld hl,(060c0h)		;615f   ; nombre_a_fcb_v1
	inc hl			;6162   ; Primer parametro de trozo_de_nombre: nombre_a_fcb_v1+1
	ld (060c0h),hl		;6163   ; nombre_a_fcb_v1++
	call trozo_de_nombre		;6166   ; r6 = trozo_de_nombre(nombre_a_fcb_v1+1, nombre_a_fcb_v2+9, 3)
	ld (060c0h),hl		;6169   ; nombre_a_fcb_v1 = r6
	ld a,l			;616c
	or h			;616d
	jp z,nombre_a_fcb_6179		;616e   ; if (r6 == 0) a 0x6179
nombre_a_fcb_6171:
	ld hl,(060c0h)		;6171   ; nombre_a_fcb_v1
	ld a,(hl)			;6174
	or a			;6175
	jp z,nombre_a_fcb_617D		;6176   ; if (!*nombre_a_fcb_v1) a 0x617D
nombre_a_fcb_6179:
	ld hl,0ffffh		;6179
	ret			;617c   ; vuelve con -1
nombre_a_fcb_617D:
	ld hl,(060c4h)		;617d   ; nombre_a_fcb_v3
	ld (060c0h),hl		;6180   ; nombre_a_fcb_v1 = nombre_a_fcb_v3
nombre_a_fcb_6183:
	ld hl,(060c0h)		;6183   ; nombre_a_fcb_v1
	ld a,(hl)			;6186
	or a			;6187
	jp z,nombre_a_fcb_61AB		;6188   ; if (!*nombre_a_fcb_v1) a 0x61AB
	ld hl,(060c0h)		;618b   ; nombre_a_fcb_v1
	ld a,(hl)			;618e
	cp 03fh		;618f
	jp z,nombre_a_fcb_619D		;6191   ; if (*nombre_a_fcb_v1 == 63'?') a 0x619D
	ld hl,(060c0h)		;6194   ; nombre_a_fcb_v1
	ld a,(hl)			;6197
	cp 02ah		;6198
	jp nz,nombre_a_fcb_61A1		;619a   ; if (*nombre_a_fcb_v1 != 42'*') a 0x61A1
nombre_a_fcb_619D:
	ld hl,0fffeh		;619d
	ret			;61a0   ; vuelve con -2
nombre_a_fcb_61A1:
	ld hl,(060c0h)		;61a1   ; nombre_a_fcb_v1
	inc hl			;61a4
	ld (060c0h),hl		;61a5   ; nombre_a_fcb_v1++
	jp nombre_a_fcb_6183		;61a8   ; a 0x6183
nombre_a_fcb_61AB:
	ld hl,00000h		;61ab
	ret			;61ae   ; vuelve con 0

; ----------------------------------------------------------------------
; DATOS trozo_de_nombre_v1: Variable de trozo_de_nombre
;   0x61af..0x61b1  (2 bytes)
DATA_trozo_de_nombre_v1:
	defb 000h,000h	; 61af

; ----------------------------------------------------------------------
; DATOS trozo_de_nombre_v2: Variable de trozo_de_nombre
;   0x61b1..0x61b3  (2 bytes)
DATA_trozo_de_nombre_v2:
	defb 000h,000h	; 61b1

; ----------------------------------------------------------------------
; DATOS trozo_de_nombre_v3: Variable de trozo_de_nombre
;   0x61b3..0x61b5  (2 bytes)
DATA_trozo_de_nombre_v3:
	defb 000h,000h	; 61b3

; ----------------------------------------------------------------------
; DATOS trozo_de_nombre_v4: Variable de trozo_de_nombre
;   0x61b5..0x61b7  (2 bytes)
DATA_trozo_de_nombre_v4:
	defb 000h,000h	; 61b5

; ======================================================================
; CODIGO 0x61b7..0x6251  (154 bytes)
; ======================================================================


trozo_de_nombre:
	ld (061b5h),hl		;61b7   ; trozo_de_nombre_v4 = HL
	ex de,hl			;61ba
	ld (061b3h),hl		;61bb   ; trozo_de_nombre_v3 = DE
	ld l,c			;61be
	ld h,b			;61bf
	ld (061b1h),hl		;61c0   ; trozo_de_nombre_v2 = BC
	ld hl,00000h		;61c3
	ld (061afh),hl		;61c6   ; trozo_de_nombre_v1 = 0; DE = HL
trozo_de_nombre_61C9:
	ld hl,(061b5h)		;61c9   ; trozo_de_nombre_v4
	ld a,(hl)			;61cc
	or a			;61cd
	jp z,trozo_de_nombre_624D		;61ce   ; if (!*trozo_de_nombre_v4) a 0x624D
	ld hl,(061b5h)		;61d1   ; trozo_de_nombre_v4
	ld a,(hl)			;61d4
	cp 020h		;61d5
	jp z,trozo_de_nombre_624D		;61d7   ; if (*trozo_de_nombre_v4 == 32) a 0x624D
	ld hl,(061b5h)		;61da   ; trozo_de_nombre_v4
	ld a,(hl)			;61dd
	cp 02eh		;61de
	jp z,trozo_de_nombre_624D		;61e0   ; if (*trozo_de_nombre_v4 == 46'.') a 0x624D
	ld hl,(061b5h)		;61e3   ; trozo_de_nombre_v4
	ld a,(hl)			;61e6
	cp 03ah		;61e7
	jp z,trozo_de_nombre_624D		;61e9   ; if (*trozo_de_nombre_v4 == 58':') a 0x624D
	ld hl,(061b5h)		;61ec   ; trozo_de_nombre_v4
	ld a,(hl)			;61ef
	cp 03bh		;61f0
	jp z,trozo_de_nombre_624D		;61f2   ; if (*trozo_de_nombre_v4 == 59';') a 0x624D
	ld hl,(061b1h)		;61f5   ; trozo_de_nombre_v2
	ex de,hl			;61f8
	ld hl,(061afh)		;61f9   ; trozo_de_nombre_v1
	ld a,l			;61fc
	sub e			;61fd
	ld a,h			;61fe
	sbc a,d			;61ff
	jp c,trozo_de_nombre_6207		;6200   ; if (trozo_de_nombre_v1 < trozo_de_nombre_v2u) a 0x6207
	ld hl,00000h		;6203
	ret			;6206   ; vuelve con 0
trozo_de_nombre_6207:
	ld hl,(061b5h)		;6207   ; trozo_de_nombre_v4
	ld a,(hl)			;620a   ; Letra: *trozo_de_nombre_v4
	inc hl			;620b
	ld (061b5h),hl		;620c   ; trozo_de_nombre_v4++
	call toupper		;620f   ; r1 = toupper(*trozo_de_nombre_v4)
	ld hl,(061b3h)		;6212   ; trozo_de_nombre_v3
	ld (hl),a			;6215   ; *trozo_de_nombre_v3 = r1
	cp 02ah		;6216
	jp nz,trozo_de_nombre_623C		;6218   ; if (r1 != 42'*') a 0x623C
trozo_de_nombre_621B:
	ld hl,(061b1h)		;621b   ; trozo_de_nombre_v2
	ex de,hl			;621e
	ld hl,(061afh)		;621f   ; trozo_de_nombre_v1
	ld a,l			;6222
	sub e			;6223
	ld a,h			;6224
	sbc a,d			;6225
	jp nc,trozo_de_nombre_61C9		;6226   ; DE = trozo_de_nombre_v2; if (trozo_de_nombre_v1 >= DEu) a 0x61C9
	ld hl,(061b3h)		;6229   ; trozo_de_nombre_v3
	ld (hl),03fh		;622c   ; *trozo_de_nombre_v3 = 63
	inc hl			;622e
	ld (061b3h),hl		;622f   ; trozo_de_nombre_v3++
	ld hl,(061afh)		;6232   ; trozo_de_nombre_v1
	inc hl			;6235
	ld (061afh),hl		;6236   ; trozo_de_nombre_v1++
	jp trozo_de_nombre_621B		;6239   ; a 0x621B
trozo_de_nombre_623C:
	ld hl,(061b3h)		;623c   ; trozo_de_nombre_v3
	inc hl			;623f
	ld (061b3h),hl		;6240   ; trozo_de_nombre_v3++
	ld hl,(061afh)		;6243   ; trozo_de_nombre_v1
	inc hl			;6246
	ld (061afh),hl		;6247   ; trozo_de_nombre_v1++
	jp trozo_de_nombre_61C9		;624a   ; a 0x61C9
trozo_de_nombre_624D:
	ld hl,(061b5h)		;624d   ; trozo_de_nombre_v4
	ret			;6250   ; vuelve con trozo_de_nombre_v4

; ----------------------------------------------------------------------
; DATOS que_dispositivo_v1: Variable de que_dispositivo
;   0x6251..0x6253  (2 bytes)
DATA_que_dispositivo_v1:
	defb 000h,000h	; 6251

; ======================================================================
; CODIGO 0x6253..0x62d4  (129 bytes)
; ======================================================================


que_dispositivo:
	ld (06251h),hl		;6253   ; que_dispositivo_v1 = HL
	ex de,hl			;6256
	ld hl,062f7h		;6257   ; Primer parametro de mismo_nombre: txt_62F7
	call mismo_nombre		;625a   ; r1 = mismo_nombre(txt_62F7, HL)
	or a			;625d
	jp z,que_dispositivo_6264		;625e   ; if (!r1) a 0x6264
	ld a,011h		;6261
	ret			;6263   ; vuelve con 17
que_dispositivo_6264:
	ld hl,(06251h)		;6264   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;6267
	ld hl,062f2h		;6268   ; Primer parametro de mismo_nombre: txt_62F2
	call mismo_nombre		;626b   ; r2 = mismo_nombre(txt_62F2, que_dispositivo_v1)
	or a			;626e
	jp nz,que_dispositivo_6280		;626f   ; if (r2) a 0x6280
	ld hl,(06251h)		;6272   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;6275
	ld hl,062edh		;6276   ; Primer parametro de mismo_nombre: txt_62ED
	call mismo_nombre		;6279   ; r3 = mismo_nombre(txt_62ED, que_dispositivo_v1)
	or a			;627c
	jp z,que_dispositivo_6283		;627d   ; if (!r3) a 0x6283
que_dispositivo_6280:
	ld a,012h		;6280
	ret			;6282   ; vuelve con 18
que_dispositivo_6283:
	ld hl,(06251h)		;6283   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;6286
	ld hl,062e8h		;6287   ; Primer parametro de mismo_nombre: txt_62E8
	call mismo_nombre		;628a   ; r4 = mismo_nombre(txt_62E8, que_dispositivo_v1)
	or a			;628d
	jp nz,que_dispositivo_629F		;628e   ; if (r4) a 0x629F
	ld hl,(06251h)		;6291   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;6294
	ld hl,062e3h		;6295   ; Primer parametro de mismo_nombre: txt_62E3
	call mismo_nombre		;6298   ; r5 = mismo_nombre(txt_62E3, que_dispositivo_v1)
	or a			;629b
	jp z,que_dispositivo_62A2		;629c   ; if (!r5) a 0x62A2
que_dispositivo_629F:
	ld a,013h		;629f
	ret			;62a1   ; vuelve con 19
que_dispositivo_62A2:
	ld hl,(06251h)		;62a2   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;62a5
	ld hl,062deh		;62a6   ; Primer parametro de mismo_nombre: txt_62DE
	call mismo_nombre		;62a9   ; r6 = mismo_nombre(txt_62DE, que_dispositivo_v1)
	or a			;62ac
	jp nz,que_dispositivo_62BE		;62ad   ; if (r6) a 0x62BE
	ld hl,(06251h)		;62b0   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;62b3
	ld hl,062d9h		;62b4   ; Primer parametro de mismo_nombre: txt_62D9
	call mismo_nombre		;62b7   ; r7 = mismo_nombre(txt_62D9, que_dispositivo_v1)
	or a			;62ba
	jp z,que_dispositivo_62C1		;62bb   ; if (!r7) a 0x62C1
que_dispositivo_62BE:
	ld a,014h		;62be
	ret			;62c0   ; vuelve con 20
que_dispositivo_62C1:
	ld hl,(06251h)		;62c1   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;62c4
	ld hl,062d4h		;62c5   ; Primer parametro de mismo_nombre: txt_62D4
	call mismo_nombre		;62c8   ; r8 = mismo_nombre(txt_62D4, que_dispositivo_v1)
	or a			;62cb
	jp z,que_dispositivo_62D2		;62cc   ; if (!r8) a 0x62D2
	ld a,015h		;62cf
	ret			;62d1   ; vuelve con 21
que_dispositivo_62D2:
	xor a			;62d2
	ret			;62d3   ; vuelve con 0

; ----------------------------------------------------------------------
; DATOS txt_62D4: "nul:"
;   0x62d4..0x62d9  (5 bytes)
DATA_txt_62D4:
	defb 06eh,075h,06ch,03ah,000h	; 62d4

; ----------------------------------------------------------------------
; DATOS txt_62D9: "axi:"
;   0x62d9..0x62de  (5 bytes)
DATA_txt_62D9:
	defb 061h,078h,069h,03ah,000h	; 62d9

; ----------------------------------------------------------------------
; DATOS txt_62DE: "rdr:"
;   0x62de..0x62e3  (5 bytes)
DATA_txt_62DE:
	defb 072h,064h,072h,03ah,000h	; 62de

; ----------------------------------------------------------------------
; DATOS txt_62E3: "axo:"
;   0x62e3..0x62e8  (5 bytes)
DATA_txt_62E3:
	defb 061h,078h,06fh,03ah,000h	; 62e3

; ----------------------------------------------------------------------
; DATOS txt_62E8: "pun:"
;   0x62e8..0x62ed  (5 bytes)
DATA_txt_62E8:
	defb 070h,075h,06eh,03ah,000h	; 62e8

; ----------------------------------------------------------------------
; DATOS txt_62ED: "prn:"
;   0x62ed..0x62f2  (5 bytes)
DATA_txt_62ED:
	defb 070h,072h,06eh,03ah,000h	; 62ed

; ----------------------------------------------------------------------
; DATOS txt_62F2: "lst:"
;   0x62f2..0x62f7  (5 bytes)
DATA_txt_62F2:
	defb 06ch,073h,074h,03ah,000h	; 62f2

; ----------------------------------------------------------------------
; DATOS txt_62F7: "con:"
;   0x62f7..0x62fc  (5 bytes)
DATA_txt_62F7:
	defb 063h,06fh,06eh,03ah,000h	; 62f7

; ----------------------------------------------------------------------
; DATOS mismo_nombre_v1: Variable de mismo_nombre
;   0x62fc..0x62fe  (2 bytes)
DATA_mismo_nombre_v1:
	defb 000h,000h	; 62fc

; ----------------------------------------------------------------------
; DATOS mismo_nombre_v2: Variable de mismo_nombre
;   0x62fe..0x6300  (2 bytes)
DATA_mismo_nombre_v2:
	defb 000h,000h	; 62fe

; ======================================================================
; CODIGO 0x6300..0x632b  (43 bytes)
; ======================================================================


mismo_nombre:
	ld (062feh),hl		;6300   ; mismo_nombre_v2 = HL
	ex de,hl			;6303
	ld (062fch),hl		;6304   ; mismo_nombre_v1 = DE
mismo_nombre_6307:
	ld hl,(062feh)		;6307   ; mismo_nombre_v2
	ld a,(hl)			;630a
	or a			;630b
	jp z,mismo_nombre_6328		;630c   ; if (!*mismo_nombre_v2) a 0x6328
	ld hl,(062fch)		;630f   ; mismo_nombre_v1
	ld a,(hl)			;6312   ; Letra: *mismo_nombre_v1
	inc hl			;6313
	ld (062fch),hl		;6314   ; mismo_nombre_v1++
	call tolower		;6317   ; r1 = tolower(*mismo_nombre_v1)
	ld hl,(062feh)		;631a   ; mismo_nombre_v2
	ld e,(hl)			;631d
	inc hl			;631e
	ld (062feh),hl		;631f   ; mismo_nombre_v2++
	cp e			;6322
	jp z,mismo_nombre_6307		;6323   ; if (r1 == *mismo_nombre_v2) a 0x6307
	xor a			;6326
	ret			;6327   ; vuelve con 0
mismo_nombre_6328:
	ld a,001h		;6328
	ret			;632a   ; vuelve con 1

; ----------------------------------------------------------------------
; DATOS fcb_de_v1: Variable de fcb_de
;   0x632b..0x632d  (2 bytes)
DATA_fcb_de_v1:
	defb 000h,000h	; 632b

; ======================================================================
; CODIGO 0x632d..0x6353  (38 bytes)
; ======================================================================


fcb_de:
	ld (0632bh),hl		;632d   ; fcb_de_v1 = HL
	inc h			;6330
	dec h			;6331
	jp m,fcb_de_6342		;6332   ; if (HL < 0) a 0x6342
	ld hl,(0632bh)		;6335   ; fcb_de_v1
	ex de,hl			;6338
	ld hl,00014h		;6339
	call compara_con_signo		;633c
	jp nc,fcb_de_6346		;633f   ; if (20 >= fcb_de_v1) a 0x6346
fcb_de_6342:
	ld hl,00000h		;6342
	ret			;6345   ; vuelve con 0
fcb_de_6346:
	ld hl,(0632bh)		;6346   ; fcb_de_v1
	add hl,hl			;6349
	ld de,064b0h		;634a   ; free_v2
	add hl,de			;634d
	ld a,(hl)			;634e
	inc hl			;634f
	ld h,(hl)			;6350
	ld l,a			;6351
	ret			;6352   ; vuelve con free_v2[fcb_de_v1]

; ----------------------------------------------------------------------
; DATOS suelta_fcb_v1: Variable de suelta_fcb
;   0x6353..0x6355  (2 bytes)
DATA_suelta_fcb_v1:
	defb 000h,000h	; 6353

; ======================================================================
; CODIGO 0x6355..0x637f  (42 bytes)
; ======================================================================


suelta_fcb:
	ld (06353h),hl		;6355   ; suelta_fcb_v1 = HL
	add hl,hl			;6358
	ld de,064b0h		;6359   ; free_v2
	add hl,de			;635c
	ld a,(hl)			;635d
	inc hl			;635e
	or (hl)			;635f
	ret z			;6360   ; if (free_v2[HL] == 0) vuelve
	ld hl,(06353h)		;6361   ; suelta_fcb_v1
	add hl,hl			;6364
	ld de,064b0h		;6365   ; free_v2
	add hl,de			;6368
	ld e,(hl)			;6369   ; Que: free_v2[suelta_fcb_v1]
	inc hl			;636a   ; Segundo parametro: v64B1+suelta_fcb_v1*2
	ld d,(hl)			;636b
	ex de,hl			;636c
	call free		;636d   ; r1 = free(free_v2[suelta_fcb_v1], v64B1+suelta_fcb_v1*2)
	ld hl,(06353h)		;6370   ; suelta_fcb_v1
	add hl,hl			;6373
	ld de,064b0h		;6374   ; free_v2
	add hl,de			;6377
	ld de,00000h		;6378
	ld (hl),e			;637b
	inc hl			;637c
	ld (hl),d			;637d   ; free_v2[suelta_fcb_v1] = 0
	ret			;637e

; ----------------------------------------------------------------------
; DATOS fcb_nuevo_v1: Variable de fcb_nuevo
;   0x637f..0x6381  (2 bytes)
DATA_fcb_nuevo_v1:
	defb 000h,000h	; 637f

; ======================================================================
; CODIGO 0x6381..0x63d7  (86 bytes)
; ======================================================================


fcb_nuevo:
	ld hl,00000h		;6381
	ld (0637fh),hl		;6384   ; fcb_nuevo_v1 = 0
fcb_nuevo_6387:
	ld hl,(0637fh)		;6387   ; fcb_nuevo_v1
	ld a,l			;638a
	sub 014h		;638b
	ld a,h			;638d
	sbc a,000h		;638e
	jp nc,fcb_nuevo_63AB		;6390   ; if (fcb_nuevo_v1 >= 20) a 0x63AB
	ld hl,(0637fh)		;6393   ; fcb_nuevo_v1
	add hl,hl			;6396
	ld de,064b0h		;6397   ; free_v2
	add hl,de			;639a
	ld a,(hl)			;639b
	inc hl			;639c
	or (hl)			;639d
	jp z,fcb_nuevo_63AB		;639e   ; if (free_v2[fcb_nuevo_v1] == 0) a 0x63AB
	ld hl,(0637fh)		;63a1   ; fcb_nuevo_v1
	inc hl			;63a4
	ld (0637fh),hl		;63a5   ; fcb_nuevo_v1++
	jp fcb_nuevo_6387		;63a8   ; a 0x6387
fcb_nuevo_63AB:
	ld hl,(0637fh)		;63ab   ; fcb_nuevo_v1
	ld a,l			;63ae
	sub 014h		;63af
	ld a,h			;63b1
	sbc a,000h		;63b2
	jp nc,fcb_nuevo_63CF		;63b4   ; if (fcb_nuevo_v1 >= 20) a 0x63CF
	ld hl,00026h		;63b7   ; Cuantos bytes: 38
	call alloc		;63ba   ; r1 = alloc(38)
	ld c,l			;63bd
	ld b,h			;63be
	ld hl,(0637fh)		;63bf   ; fcb_nuevo_v1
	add hl,hl			;63c2
	ld de,064b0h		;63c3   ; free_v2
	add hl,de			;63c6
	ld (hl),c			;63c7
	inc hl			;63c8
	ld (hl),b			;63c9   ; free_v2[fcb_nuevo_v1] = r1
	ld a,c			;63ca
	or b			;63cb
	jp nz,fcb_nuevo_63D3		;63cc   ; if (r1 != 0) a 0x63D3
fcb_nuevo_63CF:
	ld hl,0ffffh		;63cf
	ret			;63d2   ; vuelve con -1
fcb_nuevo_63D3:
	ld hl,(0637fh)		;63d3   ; fcb_nuevo_v1
	ret			;63d6   ; vuelve con fcb_nuevo_v1

; ----------------------------------------------------------------------
; DATOS kbhit_v1: Variable de kbhit
;   0x63d7..0x63d8  (1 bytes)
DATA_kbhit_v1:
	defb 000h	; 63d7

; ======================================================================
; CODIGO 0x63d8..0x6430  (88 bytes)
; ======================================================================


kbhit:
	ld a,(063d7h)		;63d8   ; kbhit_v1
	or a			;63db
	jp nz,kbhit_63E8		;63dc   ; if (kbhit_v1) a 0x63E8
	ld a,00bh		;63df   ; Funcion de MSX-DOS: 11
	call bdos		;63e1   ; r1 = bdos(11)
	or a			;63e4
	jp z,kbhit_63EB		;63e5   ; if (!r1) a 0x63EB
kbhit_63E8:
	ld a,001h		;63e8
	ret			;63ea
kbhit_63EB:
	xor a			;63eb
	ret			;63ec
getch:
	ld a,(063d7h)		;63ed   ; kbhit_v1
	ld l,a			;63f0
	inc l			;63f1
	dec l			;63f2
	jp z,getch_63FC		;63f3   ; L = kbhit_v1; if (!kbhit_v1) a 0x63FC
	xor a			;63f6
	ld (063d7h),a		;63f7   ; kbhit_v1 = 0
	ld a,l			;63fa
	ret			;63fb
getch_63FC:
	ld a,001h		;63fc
	jp bdos		;63fe   ; vuelve con bdos(1)
mira_control_c:
	ld a,00bh		;6401   ; Funcion de MSX-DOS: 11
	call bdos		;6403   ; r1 = bdos(11)
	or a			;6406
	ret z			;6407   ; if (!r1) vuelve
	ld a,001h		;6408   ; Funcion de MSX-DOS: 1
	call bdos		;640a   ; r2 = bdos(1)
	ld (063d7h),a		;640d   ; kbhit_v1 = r2
	cp 003h		;6410
	ret nz			;6412   ; if (r2 != 3) vuelve
	ld e,05eh		;6413
	ld a,002h		;6415   ; Funcion de MSX-DOS: 2
	call bdos		;6417   ; bdos(2)
	ld e,043h		;641a
	ld a,002h		;641c   ; Funcion de MSX-DOS: 2
	call bdos		;641e   ; r4 = bdos(2)
	ld hl,00001h		;6421
	jp _exit		;6424   ; vuelve con _exit(1)
putch:
	push af			;6427
	ld e,a			;6428
	ld a,002h		;6429   ; Funcion de MSX-DOS: 2
	call bdos		;642b   ; bdos(2)
	pop af			;642e
	ret			;642f

; ----------------------------------------------------------------------
; DATOS free_v1: Datos de free
;   0x6430..0x64b0  (128 bytes)
DATA_free_v1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6430  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6440  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6450  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6460  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6470  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6480  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6490  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64a0  ................

; ----------------------------------------------------------------------
; DATOS free_v2: Datos de free
;   0x64b0..0x64d8  (40 bytes)
DATA_free_v2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 64d0  ........

; ----------------------------------------------------------------------
; DATOS free_v3: Datos de free
;   0x64d8..0x64e7  (15 bytes)
DATA_free_v3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64d8  ...............

; ----------------------------------------------------------------------
; DATOS free_v4: Datos de free
;   0x64e7..0x64f6  (15 bytes)
DATA_free_v4:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64e7  ...............

; ----------------------------------------------------------------------
; DATOS free_v5: Datos de free
;   0x64f6..0x656e  (120 bytes)
DATA_free_v5:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64f6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6506  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6516  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6526  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6536  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6546  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6556  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6566  ........

; ----------------------------------------------------------------------
; DATOS free_v6: Variable de free
;   0x656e..0x6570  (2 bytes)
DATA_free_v6:
	defb 000h,000h	; 656e

; ----------------------------------------------------------------------
; DATOS free_v7: Variable de free
;   0x6570..0x6572  (2 bytes)
DATA_free_v7:
	defb 000h,000h	; 6570

; ----------------------------------------------------------------------
; DATOS free_v8: Variable de free
;   0x6572..0x6574  (2 bytes)
DATA_free_v8:
	defb 000h,000h	; 6572

; ----------------------------------------------------------------------
; DATOS free_v9: Variable de free
;   0x6574..0x6576  (2 bytes)
DATA_free_v9:
	defb 000h,000h	; 6574

; ----------------------------------------------------------------------
; DATOS free_v10: Variable de free
;   0x6576..0x6578  (2 bytes)
DATA_free_v10:
	defb 000h,000h	; 6576

; ----------------------------------------------------------------------
; DATOS free_v11: Variable de free
;   0x6578..0x657a  (2 bytes)
DATA_free_v11:
	defb 000h,000h	; 6578

; ----------------------------------------------------------------------
; DATOS free_v12: Variable de free
;   0x657a..0x657c  (2 bytes)
DATA_free_v12:
	defb 000h,000h	; 657a

; ======================================================================
; CODIGO 0x657c..0x6759  (477 bytes)
; ======================================================================


free:
	dec hl			;657c
	dec hl			;657d
	dec hl			;657e
	dec hl			;657f
	ld (06574h),hl		;6580   ; free_v9 = HL-4
	ld hl,(0657ah)		;6583   ; free_v12
	ld (06572h),hl		;6586   ; free_v8 = free_v12
free_6589:
	ld hl,(06574h)		;6589   ; free_v9
	ex de,hl			;658c
	ld hl,(06572h)		;658d   ; free_v8
	ld a,l			;6590
	sub e			;6591
	ld a,h			;6592
	sbc a,d			;6593
	jp nc,free_65A7		;6594   ; if (free_v8 >= free_v9u) a 0x65A7
	ld hl,(06572h)		;6597   ; free_v8
	ld e,(hl)			;659a
	inc hl			;659b
	ld d,(hl)			;659c
	ld hl,(06574h)		;659d   ; free_v9
	ld a,l			;65a0
	sub e			;65a1
	ld a,h			;65a2
	sbc a,d			;65a3
	jp c,free_65E2		;65a4   ; DE = *(int*)free_v8; if (free_v9 < DEu) a 0x65E2
free_65A7:
	ld hl,(06572h)		;65a7   ; free_v8
	ld e,(hl)			;65aa
	inc hl			;65ab
	ld d,(hl)			;65ac
	ld hl,(06572h)		;65ad   ; free_v8
	ld a,l			;65b0
	sub e			;65b1
	ld a,h			;65b2
	sbc a,d			;65b3
	jp c,free_65D5		;65b4   ; DE = *(int*)free_v8; if (free_v8 < DEu) a 0x65D5
	ld hl,(06574h)		;65b7   ; free_v9
	ex de,hl			;65ba
	ld hl,(06572h)		;65bb   ; free_v8
	ld a,l			;65be
	sub e			;65bf
	ld a,h			;65c0
	sbc a,d			;65c1
	jp c,free_65E2		;65c2   ; DE = free_v9; if (free_v8 < DEu) a 0x65E2
	ld hl,(06572h)		;65c5   ; free_v8
	ld e,(hl)			;65c8
	inc hl			;65c9
	ld d,(hl)			;65ca
	ld hl,(06574h)		;65cb   ; free_v9
	ld a,l			;65ce
	sub e			;65cf
	ld a,h			;65d0
	sbc a,d			;65d1
	jp c,free_65E2		;65d2   ; DE = *(int*)free_v8; if (free_v9 < DEu) a 0x65E2
free_65D5:
	ld hl,(06572h)		;65d5   ; free_v8
	ld a,(hl)			;65d8
	inc hl			;65d9
	ld h,(hl)			;65da
	ld l,a			;65db
	ld (06572h),hl		;65dc   ; free_v8 = *(int*)free_v8
	jp free_6589		;65df   ; a 0x6589
free_65E2:
	ld hl,(06572h)		;65e2   ; free_v8
	ld c,(hl)			;65e5
	inc hl			;65e6
	ld b,(hl)			;65e7
	ld hl,(06574h)		;65e8   ; free_v9
	inc hl			;65eb
	inc hl			;65ec
	ld a,(hl)			;65ed
	inc hl			;65ee
	ld h,(hl)			;65ef
	ld l,a			;65f0
	add hl,hl			;65f1
	add hl,hl			;65f2
	ex de,hl			;65f3
	ld hl,(06574h)		;65f4   ; free_v9
	add hl,de			;65f7
	call compara_bc_con_signo		;65f8
	jp nz,free_6629		;65fb   ; if (free_v9+*(int*)(free_v9+2)*4 != *(int*)free_v8) a 0x6629
	ld hl,(06572h)		;65fe   ; free_v8
	ld a,(hl)			;6601
	inc hl			;6602
	ld h,(hl)			;6603
	ld l,a			;6604
	inc hl			;6605
	inc hl			;6606
	ld e,(hl)			;6607
	inc hl			;6608
	ld d,(hl)			;6609
	ld hl,(06574h)		;660a   ; free_v9
	inc hl			;660d
	inc hl			;660e
	ld a,(hl)			;660f
	add a,e			;6610
	ld (hl),a			;6611
	inc hl			;6612
	ld a,(hl)			;6613
	adc a,d			;6614
	ld (hl),a			;6615   ; *(int*)(free_v9+2) += *(int*)(*(int*)free_v8+2)
	ld hl,(06572h)		;6616   ; free_v8
	ld a,(hl)			;6619
	inc hl			;661a
	ld h,(hl)			;661b
	ld l,a			;661c
	ld e,(hl)			;661d
	inc hl			;661e
	ld d,(hl)			;661f
	ld hl,(06574h)		;6620   ; free_v9
	ld (hl),e			;6623
	inc hl			;6624
	ld (hl),d			;6625   ; *(int*)free_v9 = *(int*)*(int*)free_v8
	jp free_6635		;6626   ; DE = *(int*)*(int*)free_v8; a 0x6635
free_6629:
	ld hl,(06572h)		;6629   ; free_v8
	ld e,(hl)			;662c
	inc hl			;662d
	ld d,(hl)			;662e
	ld hl,(06574h)		;662f   ; free_v9
	ld (hl),e			;6632
	inc hl			;6633
	ld (hl),d			;6634   ; *(int*)free_v9 = *(int*)free_v8; DE = *(int*)free_v8
free_6635:
	ld hl,(06572h)		;6635   ; free_v8
	inc hl			;6638
	inc hl			;6639
	ld a,(hl)			;663a
	inc hl			;663b
	ld h,(hl)			;663c
	ld l,a			;663d
	add hl,hl			;663e
	add hl,hl			;663f
	ex de,hl			;6640
	ld hl,(06572h)		;6641   ; free_v8
	add hl,de			;6644
	ex de,hl			;6645
	ld hl,(06574h)		;6646   ; free_v9
	call compara_con_signo		;6649
	jp nz,free_6672		;664c   ; DE = free_v8+*(int*)(free_v8+2)*4; if (free_v9 != DE) a 0x6672
	ld hl,(06574h)		;664f   ; free_v9
	inc hl			;6652
	inc hl			;6653
	ld e,(hl)			;6654
	inc hl			;6655
	ld d,(hl)			;6656
	ld hl,(06572h)		;6657   ; free_v8
	inc hl			;665a
	inc hl			;665b
	ld a,(hl)			;665c
	add a,e			;665d
	ld (hl),a			;665e
	inc hl			;665f
	ld a,(hl)			;6660
	adc a,d			;6661
	ld (hl),a			;6662   ; *(int*)(free_v8+2) += *(int*)(free_v9+2)
	ld hl,(06574h)		;6663   ; free_v9
	ld e,(hl)			;6666
	inc hl			;6667
	ld d,(hl)			;6668
	ld hl,(06572h)		;6669   ; free_v8
	ld (hl),e			;666c
	inc hl			;666d
	ld (hl),d			;666e   ; *(int*)free_v8 = *(int*)free_v9
	jp free_667C		;666f   ; a 0x667C
free_6672:
	ld hl,(06574h)		;6672   ; free_v9
	ex de,hl			;6675
	ld hl,(06572h)		;6676   ; free_v8
	ld (hl),e			;6679
	inc hl			;667a
	ld (hl),d			;667b   ; *(int*)free_v8 = free_v9
free_667C:
	ld hl,(06572h)		;667c   ; free_v8
	ld (0657ah),hl		;667f   ; free_v12 = free_v8
	ret			;6682
alloc:
	inc hl			;6683
	inc hl			;6684
	inc hl			;6685
	ld de,00004h		;6686
	call divide_sin_signo		;6689
	inc hl			;668c
	ld (06576h),hl		;668d   ; free_v10 = (HL+3)/4+1
	ld hl,(0657ah)		;6690   ; free_v12
	ld (06578h),hl		;6693   ; free_v11 = free_v12
	ld a,l			;6696
	or h			;6697
	jp nz,alloc_66AD		;6698   ; if (free_v12 != 0) a 0x66AD
	ld hl,0656eh		;669b   ; free_v6
	ld (06578h),hl		;669e   ; free_v11 = free_v6
	ld (0657ah),hl		;66a1   ; free_v12 = free_v6
	ld (0656eh),hl		;66a4   ; free_v6 = free_v6
	ld hl,00000h		;66a7
	ld (06570h),hl		;66aa   ; free_v7 = 0
alloc_66AD:
	ld hl,(06578h)		;66ad   ; free_v11
	ld c,(hl)			;66b0
	inc hl			;66b1
	ld b,(hl)			;66b2   ; BC = *(int*)free_v11
alloc_66B3:
	ld l,c			;66b3
	ld h,b			;66b4
	inc hl			;66b5
	inc hl			;66b6
	ld e,(hl)			;66b7
	inc hl			;66b8
	ld d,(hl)			;66b9
	ld hl,(06576h)		;66ba   ; free_v10
	ld a,e			;66bd
	sub l			;66be
	ld a,d			;66bf
	sbc a,h			;66c0
	jp c,alloc_6716		;66c1   ; DE = *(int*)(BC+2); if (DE < free_v10u) a 0x6716
	ld l,c			;66c4
	ld h,b			;66c5
	inc hl			;66c6
	inc hl			;66c7
	ld e,(hl)			;66c8
	inc hl			;66c9
	ld d,(hl)			;66ca
	ld hl,(06576h)		;66cb   ; free_v10
	call compara_con_signo		;66ce
	jp nz,alloc_66E2		;66d1   ; DE = *(int*)(BC+2); if (free_v10 != DE) a 0x66E2
	ld l,c			;66d4
	ld h,b			;66d5
	ld e,(hl)			;66d6
	inc hl			;66d7
	ld d,(hl)			;66d8
	ld hl,(06578h)		;66d9   ; free_v11
	ld (hl),e			;66dc
	inc hl			;66dd
	ld (hl),d			;66de   ; *(int*)free_v11 = *(int*)BC
	jp alloc_6709		;66df   ; a 0x6709
alloc_66E2:
	ld hl,(06576h)		;66e2   ; free_v10
	ex de,hl			;66e5
	ld l,c			;66e6
	ld h,b			;66e7
	inc hl			;66e8
	inc hl			;66e9
	ld a,(hl)			;66ea
	sub e			;66eb
	ld (hl),a			;66ec
	inc hl			;66ed
	ld a,(hl)			;66ee
	sbc a,d			;66ef
	ld (hl),a			;66f0   ; *(int*)(BC+2) -= free_v10
	ld l,c			;66f1
	ld h,b			;66f2
	inc hl			;66f3
	inc hl			;66f4
	ld a,(hl)			;66f5
	inc hl			;66f6
	ld h,(hl)			;66f7
	ld l,a			;66f8
	add hl,hl			;66f9
	add hl,hl			;66fa
	add hl,bc			;66fb
	ld c,l			;66fc
	ld b,h			;66fd
	ld hl,(06576h)		;66fe   ; free_v10
	ex de,hl			;6701
	ld l,c			;6702
	ld h,b			;6703
	inc hl			;6704
	inc hl			;6705
	ld (hl),e			;6706
	inc hl			;6707
	ld (hl),d			;6708   ; *(int*)(*(int*)(BC+2)*4+BC+2) = free_v10; BC = *(int*)(BC+2)*4+BC
alloc_6709:
	ld hl,(06578h)		;6709   ; free_v11
	ld (0657ah),hl		;670c   ; free_v12 = free_v11
	ld l,c			;670f
	ld h,b			;6710
	inc hl			;6711
	inc hl			;6712
	inc hl			;6713
	inc hl			;6714
	ret			;6715   ; vuelve con BC+4
alloc_6716:
	ld hl,(0657ah)		;6716   ; free_v12
	call compara_bc_con_signo		;6719
	jp nz,alloc_674C		;671c   ; if (free_v12 != BC) a 0x674C
	ld hl,(06576h)		;671f   ; free_v10
	add hl,hl			;6722
	add hl,hl			;6723   ; Primer parametro de sbrk: free_v10*4
	call sbrk		;6724   ; r1 = sbrk(free_v10*4, DE)
	ld c,l			;6727
	ld b,h			;6728
	ld a,c			;6729
	and b			;672a
	inc a			;672b
	jp nz,alloc_6733		;672c   ; BC = r1; if (BC != -1) a 0x6733
	ld hl,00000h		;672f
	ret			;6732   ; vuelve con 0
alloc_6733:
	ld hl,(06576h)		;6733   ; Segundo parametro: free_v10
	ex de,hl			;6736
	ld l,c			;6737
	ld h,b			;6738
	inc hl			;6739
	inc hl			;673a
	ld (hl),e			;673b
	inc hl			;673c
	ld (hl),d			;673d   ; *(int*)(BC+2) = free_v10
	ld l,c			;673e
	ld h,b			;673f
	inc hl			;6740
	inc hl			;6741
	inc hl			;6742
	inc hl			;6743   ; Que: BC+4
	call free		;6744   ; free(BC+4, free_v10)
	ld hl,(0657ah)		;6747   ; free_v12
	ld c,l			;674a
	ld b,h			;674b   ; BC = free_v12
alloc_674C:
	ld l,c			;674c
	ld h,b			;674d
	ld (06578h),hl		;674e   ; free_v11 = BC
	ld l,c			;6751
	ld h,b			;6752
	ld c,(hl)			;6753
	inc hl			;6754
	ld b,(hl)			;6755
	jp alloc_66B3		;6756   ; BC = *(int*)BC; a 0x66B3

; ----------------------------------------------------------------------
; DATOS sbrk_v1: Variable de sbrk
;   0x6759..0x675b  (2 bytes)
DATA_sbrk_v1:
	defb 000h,000h	; 6759

; ----------------------------------------------------------------------
; DATOS sbrk_v2: Variable de sbrk
;   0x675b..0x675d  (2 bytes)
DATA_sbrk_v2:
	defb 0e8h,003h	; 675b

; ----------------------------------------------------------------------
; DATOS sbrk_v3: Variable de sbrk
;   0x675d..0x675f  (2 bytes)
DATA_sbrk_v3:
	defb 09bh,06bh	; 675d

; ======================================================================
; CODIGO 0x675f..0x679a  (59 bytes)
; ======================================================================


sbrk:
	ld (06759h),hl		;675f   ; sbrk_v1 = HL
	ld hl,(0675dh)		;6762   ; sbrk_v3
	ex de,hl			;6765
	ld hl,00000h		;6766
	add hl,sp			;6769
	ld a,l			;676a
	sub e			;676b
	ld e,a			;676c
	ld a,h			;676d
	sbc a,d			;676e
	ld d,a			;676f
	ld hl,(0675bh)		;6770   ; sbrk_v2
	ld a,e			;6773
	sub l			;6774
	ld e,a			;6775
	ld a,d			;6776
	sbc a,h			;6777
	ld d,a			;6778
	ld hl,(06759h)		;6779   ; sbrk_v1
	ld a,e			;677c
	sub l			;677d
	ld a,d			;677e
	sbc a,h			;677f
	jp nc,sbrk_6787		;6780   ; DE = (ho(&s0-sbrk_v3-sbrk_v2):((char)&s0-sbrk_v3)-sbrk_v2); if (DE >= sbrk_v1u) a 0x6787
	ld hl,0ffffh		;6783
	ret			;6786   ; vuelve con -1
sbrk_6787:
	ld hl,(0675dh)		;6787   ; sbrk_v3
	ld c,l			;678a
	ld b,h			;678b
	ld hl,(06759h)		;678c   ; sbrk_v1
	ex de,hl			;678f
	ld hl,(0675dh)		;6790   ; sbrk_v3
	add hl,de			;6793
	ld (0675dh),hl		;6794   ; sbrk_v3 += sbrk_v1
	ld l,c			;6797
	ld h,b			;6798
	ret			;6799   ; vuelve con sbrk_v3

; ----------------------------------------------------------------------
; DATOS ejecuta_cargado_v1: Datos de ejecuta_cargado
;   0x679a..0x679e  (4 bytes)
DATA_ejecuta_cargado_v1:
	defb 022h,05bh,067h,0c9h	; 679a

; ======================================================================
; CODIGO 0x679e..0x67d1  (51 bytes)
; ======================================================================


ejecuta_cargado:		; Se copia aparte: lee el programa nuevo sobre el viejo y salta a 0x0100
	ld hl,00100h		;679e
	ld a,l			;67a1
	sub 000h		;67a2
	ld a,h			;67a4
	sbc a,000h		;67a5
	jp nc,00000h		;67a7   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | HL = &arranque; if (&arranque >= 0) -> f0000
	push hl			;67aa
	ex de,hl			;67ab
	ld c,01ah		;67ac
	call 00005h		;67ae   ; f0005()
	ld de,00000h		;67b1
	ld c,014h		;67b4
	call 00005h		;67b6   ; r2 = f0005()
	pop hl			;67b9
	ld de,00080h		;67ba
	add hl,de			;67bd
	or a			;67be
	jp z,00000h		;67bf   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | if (!(char)r2) -> f0000
	ld hl,(00006h)		;67c2
	ld sp,hl			;67c5
	ld hl,00000h		;67c6
	push hl			;67c9
	jp arranque		;67ca   ; s0 = 0; vuelve con arranque()
bdos:		; La funcion A de MSX-DOS
	ld c,a			;67cd
	jp 00005h		;67ce   ; -> f0005

; ----------------------------------------------------------------------
; DATOS cambia_trozos_v1: Variable de cambia_trozos
;   0x67d1..0x67d3  (2 bytes)
DATA_cambia_trozos_v1:
	defb 000h,000h	; 67d1

; ----------------------------------------------------------------------
; DATOS cambia_trozos_v2: Variable de cambia_trozos
;   0x67d3..0x67d5  (2 bytes)
DATA_cambia_trozos_v2:
	defb 000h,000h	; 67d3

; ----------------------------------------------------------------------
; DATOS cambia_trozos_v3: Variable de cambia_trozos
;   0x67d5..0x67d7  (2 bytes)
DATA_cambia_trozos_v3:
	defb 000h,000h	; 67d5

; ----------------------------------------------------------------------
; DATOS cambia_trozos_v4: Variable de cambia_trozos
;   0x67d7..0x67d9  (2 bytes)
DATA_cambia_trozos_v4:
	defb 000h,000h	; 67d7

; ----------------------------------------------------------------------
; DATOS cambia_trozos_v5: Variable de cambia_trozos
;   0x67d9..0x67db  (2 bytes)
DATA_cambia_trozos_v5:
	defb 000h,000h	; 67d9

; ----------------------------------------------------------------------
; DATOS cambia_trozos_v6: Variable de cambia_trozos
;   0x67db..0x67dd  (2 bytes)
DATA_cambia_trozos_v6:
	defb 000h,000h	; 67db

; ======================================================================
; CODIGO 0x67dd..0x6ad2  (757 bytes)
; ======================================================================


cambia_trozos:
	ld a,l			;67dd
	or h			;67de
	ret z			;67df   ; if (HL == 0) vuelve
	push hl			;67e0
	ld a,(de)			;67e1
	ld l,a			;67e2
	ld a,(bc)			;67e3
	ld (de),a			;67e4   ; *DE = *BC
	ld a,l			;67e5
	ld (bc),a			;67e6   ; *BC = *DE
	inc de			;67e7
	inc bc			;67e8
	pop hl			;67e9
	dec hl			;67ea
	jp cambia_trozos		;67eb   ; HL = HL-1; DE = DE+1; BC = BC+1; a 0x67DD
qsort:
	ld (067dbh),hl		;67ee   ; cambia_trozos_v6 = HL
	ex de,hl			;67f1
	ld (067d9h),hl		;67f2   ; cambia_trozos_v5 = DE
	ld l,c			;67f5
	ld h,b			;67f6
	ld (067d7h),hl		;67f7   ; cambia_trozos_v4 = BC
	ld de,00001h		;67fa   ; DE = 1
qsort_67FD:
	ld hl,(067d9h)		;67fd   ; cambia_trozos_v5
	ld a,e			;6800
	sub l			;6801
	ld a,d			;6802
	sbc a,h			;6803
	jp nc,qsort_680E		;6804   ; HL = cambia_trozos_v5; if (DE >= HLu) a 0x680E
	ex de,hl			;6807
	add hl,hl			;6808
	inc hl			;6809
	ex de,hl			;680a
	jp qsort_67FD		;680b   ; DE = DE*2+1; a 0x67FD
qsort_680E:
	ex de,hl			;680e
	dec hl			;680f
	ld de,00002h		;6810
	call divide_sin_signo		;6813
	ex de,hl			;6816
qsort_6817:
	ld a,e			;6817
	or d			;6818
	ret z			;6819   ; if ((DE-1)/2 == 0) vuelve; DE = (DE-1)/2
	push de			;681a
	ld hl,(067d7h)		;681b   ; cambia_trozos_v4
	call multiplica		;681e
	ld (067d5h),hl		;6821   ; cambia_trozos_v3 = DE*cambia_trozos_v4
	ex de,hl			;6824
	ld hl,(067dbh)		;6825   ; cambia_trozos_v6
	add hl,de			;6828
	ld (067d3h),hl		;6829   ; cambia_trozos_v2 = cambia_trozos_v6+DE*cambia_trozos_v4
qsort_682C:
	ld hl,(067d7h)		;682c   ; cambia_trozos_v4
	ex de,hl			;682f
	ld hl,(067d9h)		;6830   ; cambia_trozos_v5
	call multiplica		;6833
	ex de,hl			;6836
	ld hl,(067dbh)		;6837   ; cambia_trozos_v6
	add hl,de			;683a
	ex de,hl			;683b
	ld hl,(067d3h)		;683c   ; cambia_trozos_v2
	ld a,l			;683f
	sub e			;6840
	ld a,h			;6841
	sbc a,d			;6842
	jp nc,qsort_cambia_68B8		;6843   ; s0 = DE; DE = cambia_trozos_v6+cambia_trozos_v4*cambia_trozos_v5; if (cambia_trozos_v2 >= DEu) -> f68B8
	ld hl,(067d5h)		;6846   ; cambia_trozos_v3
	ex de,hl			;6849
	ld hl,(067d3h)		;684a   ; cambia_trozos_v2
	ld a,l			;684d
	sub e			;684e
	ld l,a			;684f
	ld a,h			;6850
	sbc a,d			;6851
	ld h,a			;6852
	ld (067d1h),hl		;6853   ; cambia_trozos_v1 = cambia_trozos_v2-cambia_trozos_v3
qsort_6856:
	ld hl,(067dbh)		;6856   ; cambia_trozos_v6
	ex de,hl			;6859
	ld hl,(067d1h)		;685a   ; cambia_trozos_v1
	ld a,l			;685d
	sub e			;685e
	ld a,h			;685f
	sbc a,d			;6860
	jp c,qsort_cambia_68AA		;6861   ; if (cambia_trozos_v1 < cambia_trozos_v6u) -> f68AA
	ld hl,qsort_cambia		;6864   ; La rutina qsort_cambia
	push hl			;6867
	call pila_10		;6868
	push hl			;686b
	ld hl,(067d5h)		;686c   ; cambia_trozos_v3
	ex de,hl			;686f
	ld hl,(067d1h)		;6870   ; cambia_trozos_v1
	add hl,de			;6873
	ex de,hl			;6874
	ld hl,(067d1h)		;6875   ; cambia_trozos_v1
	ret			;6878
qsort_cambia:
	ex de,hl			;6879
	ld hl,00000h		;687a
	call compara_con_signo		;687d
	jp nc,qsort_cambia_68AA		;6880   ; DE = HL; if (0 >= DE) a 0x68AA
	ld hl,(067d5h)		;6883   ; cambia_trozos_v3
	ex de,hl			;6886
	ld hl,(067d1h)		;6887   ; cambia_trozos_v1
	add hl,de			;688a
	ld c,l			;688b   ; Tercer parametro de cambia_trozos: cambia_trozos_v1+cambia_trozos_v3
	ld b,h			;688c
	ld hl,(067d1h)		;688d   ; Segundo parametro de cambia_trozos: cambia_trozos_v1
	ex de,hl			;6890
	ld hl,(067d7h)		;6891   ; Primer parametro de cambia_trozos: cambia_trozos_v4
	call cambia_trozos		;6894   ; cambia_trozos(cambia_trozos_v4, cambia_trozos_v1, cambia_trozos_v1+cambia_trozos_v3)
	ld hl,(067d5h)		;6897   ; cambia_trozos_v3
	ex de,hl			;689a
	ld hl,(067d1h)		;689b   ; cambia_trozos_v1
	ld a,l			;689e
	sub e			;689f
	ld l,a			;68a0
	ld a,h			;68a1
	sbc a,d			;68a2
	ld h,a			;68a3
	ld (067d1h),hl		;68a4   ; cambia_trozos_v1 -= cambia_trozos_v3
	jp qsort_6856		;68a7   ; -> f6856
qsort_cambia_68AA:
	ld hl,(067d7h)		;68aa   ; cambia_trozos_v4
	ex de,hl			;68ad
	ld hl,(067d3h)		;68ae   ; cambia_trozos_v2
	add hl,de			;68b1
	ld (067d3h),hl		;68b2   ; cambia_trozos_v2 += cambia_trozos_v4
	jp qsort_682C		;68b5   ; -> f682C
qsort_cambia_68B8:
	pop hl			;68b8
	dec hl			;68b9
	ld de,00002h		;68ba
	call divide_sin_signo		;68bd
	ex de,hl			;68c0
	jp qsort_6817		;68c1   ; -> f6817
max:
	call compara_con_signo		;68c4
	ret nc			;68c7   ; if (HL >= DE) vuelve con HL
	ld l,e			;68c8
	ld h,d			;68c9
	ret			;68ca   ; vuelve con DE
min:
	call compara_con_signo		;68cb
	ret c			;68ce   ; if (HL < DE) vuelve con HL
	ld l,e			;68cf
	ld h,d			;68d0
	ret			;68d1   ; vuelve con DE
tolower:
	cp 041h		;68d2
	ret c			;68d4   ; if (A < 65'A') vuelve con A
	cp 05bh		;68d5
	ret nc			;68d7   ; if (A >= 91'[') vuelve con A
	add a,020h		;68d8
	ret			;68da   ; vuelve con A+32
toupper:
	cp 061h		;68db
	ret c			;68dd   ; if (A < 97'a') vuelve con A
	cp 07bh		;68de
	ret nc			;68e0   ; if (A >= 123'{') vuelve con A
	add a,0e0h		;68e1
	ret			;68e3   ; vuelve con A-32
strlen:
	ld e,l			;68e4
	ld d,h			;68e5
	jp strlen_68EA		;68e6   ; DE = HL; a 0x68EA
strlen_68E9:
	inc hl			;68e9   ; HL = HL+1
strlen_68EA:
	ld a,(hl)			;68ea
	or a			;68eb
	jp nz,strlen_68E9		;68ec   ; if (*HL) a 0x68E9
	ld a,l			;68ef
	sub e			;68f0
	ld l,a			;68f1
	ld a,h			;68f2
	sbc a,d			;68f3
	ld h,a			;68f4
	ret			;68f5   ; vuelve con HL-DE
strcpy:
	ld c,l			;68f6
	ld b,h			;68f7   ; BC = HL
strcpy_68F8:
	ld a,(de)			;68f8
	inc de			;68f9
	ld (hl),a			;68fa   ; *HL = *DE
	inc hl			;68fb
	or a			;68fc
	jp nz,strcpy_68F8		;68fd   ; HL = HL+1; DE = DE+1; if (*DE) a 0x68F8
	ld l,c			;6900
	ld h,b			;6901
	ret			;6902   ; vuelve con BC
strcpy_6903:
	jp strcpy_6908		;6903   ; a 0x6908
strcpy_6906:
	inc hl			;6906
	inc de			;6907   ; HL = HL+1; DE = DE+1
strcpy_6908:
	ld a,(hl)			;6908
	or a			;6909
	jp z,strcpy_6912		;690a   ; if (!*HL) a 0x6912
	ld a,(de)			;690d
	cp (hl)			;690e
	jp z,strcpy_6906		;690f   ; if (*DE == *HL) a 0x6906
strcpy_6912:
	ld a,(hl)			;6912
	ld l,a			;6913
	ld h,000h		;6914
	ld a,(de)			;6916
	ld e,a			;6917
	ld d,000h		;6918
	ld a,l			;691a
	sub e			;691b
	ld l,a			;691c
	ld a,h			;691d
	sbc a,d			;691e
	ld h,a			;691f
	ret			;6920   ; vuelve con *HL-*DE
copia_memoria:		; BC bytes de HL a DE
	push de			;6921
	jp copia_memoria_692A		;6922   ; s0 = DE; a 0x692A
copia_memoria_6925:
	ld a,(hl)			;6925
	inc hl			;6926
	ld (de),a			;6927   ; *DE = *HL
	inc de			;6928
	dec bc			;6929   ; HL = HL+1; DE = DE+1; BC = BC-1
copia_memoria_692A:
	ld a,c			;692a
	or b			;692b
	jp nz,copia_memoria_6925		;692c   ; if (BC != 0) a 0x6925
	pop hl			;692f
	ret			;6930
rellena_memoria:		; DE bytes desde HL con C
	push hl			;6931
	jp rellena_memoria_6939		;6932   ; s0 = HL; C = C; a 0x6939
rellena_memoria_6935:
	ld a,c			;6935
	ld (hl),a			;6936   ; *HL = (char)BC
	inc hl			;6937
	dec de			;6938   ; HL = HL+1; DE = DE-1
rellena_memoria_6939:
	ld a,e			;6939
	or d			;693a
	jp nz,rellena_memoria_6935		;693b   ; if (DE != 0) a 0x6935
	pop hl			;693e
	ret			;693f
largo_guarda:
	pop bc			;6940
	pop de			;6941
	ld (hl),e			;6942
	inc hl			;6943
	ld (hl),d			;6944   ; *(int*)HL = pila
	inc hl			;6945
	pop de			;6946
	ld (hl),e			;6947
	inc hl			;6948
	ld (hl),d			;6949   ; *(int*)(HL+2) = pila
	dec hl			;694a
	dec hl			;694b
	dec hl			;694c
	push bc			;694d
	ret			;694e
largo_mete:
	pop bc			;694f
	inc hl			;6950
	inc hl			;6951
	inc hl			;6952
	ld d,(hl)			;6953
	dec hl			;6954
	ld e,(hl)			;6955
	push de			;6956
	dec hl			;6957
	ld d,(hl)			;6958
	dec hl			;6959
	ld e,(hl)			;695a
	push de			;695b
	push bc			;695c
	ret			;695d
largo_resto:
	ld hl,00006h		;695e
	add hl,sp			;6961
	push hl			;6962
	inc hl			;6963
	inc hl			;6964
	inc hl			;6965
	ld a,(hl)			;6966
	pop hl			;6967   ; Primer parametro de largo_cambia_signo: &s6
	or a			;6968
	push af			;6969
	push hl			;696a
	call m,largo_cambia_signo		;696b   ; if (s9 < 0) largo_cambia_signo(&s6)
	ld hl,00009h		;696e
	add hl,sp			;6971
	ld a,(hl)			;6972
	dec hl			;6973
	dec hl			;6974
	dec hl			;6975   ; Primer parametro de largo_cambia_signo: &s2
	or a			;6976
	call m,largo_cambia_signo		;6977   ; if (s5 < 0) largo_cambia_signo(&s2)
	pop hl			;697a   ; Primer parametro de largo_division: &s6
	call largo_division		;697b   ; r3 = largo_division(&s6)
	push hl			;697e
	ld (hl),e			;697f
	inc hl			;6980
	ld (hl),d			;6981   ; *(int*)r3 = DE?
	inc hl			;6982
	ld (hl),c			;6983
	inc hl			;6984
	ld (hl),b			;6985   ; *(int*)(r3+2) = BC?
	pop hl			;6986   ; Primer parametro de largo_cambia_signo: r3
	pop af			;6987
	call m,largo_cambia_signo		;6988   ; if (s9 < 0) largo_cambia_signo(r3)
	pop bc			;698b   ; Fuera de la pila: un parametro
	pop af			;698c
	pop af			;698d
	push bc			;698e
	ret			;698f
largo_divide:
	ld hl,00006h		;6990
	add hl,sp			;6993
	push hl			;6994
	inc hl			;6995
	inc hl			;6996
	inc hl			;6997
	ld a,(hl)			;6998
	pop hl			;6999   ; Primer parametro de largo_cambia_signo: &s6
	or a			;699a
	push af			;699b
	call m,largo_cambia_signo		;699c   ; if (s9 < 0) largo_cambia_signo(&s6)
	pop af			;699f
	ex de,hl			;69a0
	ld hl,00005h		;69a1
	add hl,sp			;69a4
	xor (hl)			;69a5
	push af			;69a6
	ld a,(hl)			;69a7
	dec hl			;69a8
	dec hl			;69a9
	dec hl			;69aa   ; Primer parametro de largo_cambia_signo: &s2
	or a			;69ab
	call m,largo_cambia_signo		;69ac   ; if (s5 < 0) largo_cambia_signo(&s2)
	ex de,hl			;69af
	call largo_division		;69b0   ; r3 = largo_division(HL)
	pop af			;69b3
	call m,largo_cambia_signo		;69b4   ; if ((s9^s5) < 0) largo_cambia_signo(r3)
	pop bc			;69b7   ; Fuera de la pila: un parametro
	pop af			;69b8
	pop af			;69b9
	push bc			;69ba
	ret			;69bb
largo_division:
	ld bc,00000h		;69bc
	ld d,b			;69bf
	ld e,b			;69c0
	ld a,020h		;69c1   ; DE = 0; BC = 0
largo_division_69C3:
	push af			;69c3
	push hl			;69c4
	ld a,(hl)			;69c5
	add a,a			;69c6
	ld (hl),a			;69c7   ; *HL = *HL<<1
	inc hl			;69c8
	ld a,(hl)			;69c9
	rla			;69ca
	ld (hl),a			;69cb   ; *(HL+1) = rla(*(HL+1))
	inc hl			;69cc
	ld a,(hl)			;69cd
	rla			;69ce
	ld (hl),a			;69cf   ; *(HL+2) = rla(*(HL+2))
	inc hl			;69d0
	ld a,(hl)			;69d1
	rla			;69d2
	ld (hl),a			;69d3   ; *(HL+3) = rla(*(HL+3))
	ld a,e			;69d4
	rla			;69d5
	ld e,a			;69d6
	ld a,d			;69d7
	rla			;69d8
	ld d,a			;69d9
	ld a,c			;69da
	rla			;69db
	ld c,a			;69dc
	ld a,b			;69dd
	rla			;69de
	ld b,a			;69df
	push de			;69e0
	push bc			;69e1
	ld hl,0000eh		;69e2
	add hl,sp			;69e5
	ld a,e			;69e6
	sub (hl)			;69e7
	ld e,a			;69e8
	inc hl			;69e9
	ld a,d			;69ea
	sbc a,(hl)			;69eb
	ld d,a			;69ec
	inc hl			;69ed
	ld a,c			;69ee
	sbc a,(hl)			;69ef
	ld c,a			;69f0
	inc hl			;69f1
	ld a,b			;69f2
	sbc a,(hl)			;69f3
	ld b,a			;69f4
	jp nc,largo_division_69FE		;69f5   ; s0 = A; s1 = HL; s2 = (rla(hi(DE)):rla((char)DE)); s3 = (rla(hi(BC)):rla((char)BC)); DE = (rla(hi(DE)):rla((char)DE))-s6; BC = (ho((rla(hi(BC)):rla((char)DE))-(s9:s6)):ho((rla((char)BC):rla((char)DE))-(s8:s6))); if ((rla(hi(BC...
	pop bc			;69f8
	pop de			;69f9
	pop hl			;69fa
	jp largo_division_6A02		;69fb   ; HL = s1; DE = s2; BC = s3; a 0x6A02
largo_division_69FE:
	pop af			;69fe
	pop af			;69ff
	pop hl			;6a00
	inc (hl)			;6a01   ; *s1 = *s1+1; HL = s1
largo_division_6A02:
	pop af			;6a02
	dec a			;6a03
	jp nz,largo_division_69C3		;6a04   ; if (hi(s0) != 1) a 0x69C3
	ret			;6a07   ; vuelve con HL
largo_divide_sin_signo:
	ld hl,00006h		;6a08
	add hl,sp			;6a0b   ; Primer parametro de largo_division: &s6
	push af			;6a0c
	call largo_division		;6a0d   ; largo_division(&s6)
	pop af			;6a10
	pop bc			;6a11
	pop af			;6a12
	pop af			;6a13
	push bc			;6a14
	ret			;6a15
largo_multiplica:
	ld hl,00006h		;6a16
	add hl,sp			;6a19
	ld bc,00000h		;6a1a
	ld d,b			;6a1d
	ld e,b			;6a1e
	push hl			;6a1f
	jp largo_multiplica_6A57		;6a20   ; s0 = &s6; DE = 0; BC = 0; a 0x6A57
largo_multiplica_6A23:
	ld a,(hl)			;6a23
	rra			;6a24
	ld (hl),a			;6a25   ; *HL = rra(*HL)
	dec hl			;6a26
	ld a,(hl)			;6a27
	rra			;6a28
	ld (hl),a			;6a29   ; *(HL-1) = rra(*(HL-1))
	dec hl			;6a2a
	ld a,(hl)			;6a2b
	rra			;6a2c
	ld (hl),a			;6a2d   ; *(HL-2) = rra(*(HL-2))
	dec hl			;6a2e
	ld a,(hl)			;6a2f
	rra			;6a30
	ld (hl),a			;6a31   ; *(HL-3) = rra(*(HL-3))
	jp nc,largo_multiplica_6A46		;6a32   ; if (nc?) a 0x6A46
	pop hl			;6a35
	push hl			;6a36
	ld a,e			;6a37
	add a,(hl)			;6a38
	ld e,a			;6a39
	inc hl			;6a3a
	ld a,d			;6a3b
	adc a,(hl)			;6a3c
	ld d,a			;6a3d
	inc hl			;6a3e
	ld a,c			;6a3f
	adc a,(hl)			;6a40
	ld c,a			;6a41
	inc hl			;6a42
	ld a,b			;6a43
	adc a,(hl)			;6a44
	ld b,a			;6a45   ; s0 = pila; DE = DE+*(int*)pila; BC = (ho((hi(BC):(char)DE)+(*(pila+3):*pila)):ho(((char)BC:(char)DE)+(*(pila+2):*pila)))
largo_multiplica_6A46:
	pop hl			;6a46
	push hl			;6a47
	ld a,(hl)			;6a48
	add a,a			;6a49
	ld (hl),a			;6a4a   ; *pila = *pila<<1
	inc hl			;6a4b
	ld a,(hl)			;6a4c
	rla			;6a4d
	ld (hl),a			;6a4e   ; *(pila+1) = rla(*(pila+1))
	inc hl			;6a4f
	ld a,(hl)			;6a50
	rla			;6a51
	ld (hl),a			;6a52   ; *(pila+2) = rla(*(pila+2))
	inc hl			;6a53
	ld a,(hl)			;6a54
	rla			;6a55
	ld (hl),a			;6a56   ; *(pila+3) = rla(*(pila+3)); s0 = pila
largo_multiplica_6A57:
	ld hl,00004h		;6a57
	add hl,sp			;6a5a
	ld a,(hl)			;6a5b
	inc hl			;6a5c
	or (hl)			;6a5d
	inc hl			;6a5e
	or (hl)			;6a5f
	inc hl			;6a60
	or (hl)			;6a61
	jp nz,largo_multiplica_6A23		;6a62   ; HL = &s5; if (((?('or0', ('m1', ('sp', 2)), ('m1', ('sp', 3)))|s4)|*HL)) a 0x6A23
	pop hl			;6a65
	push hl			;6a66
	ld (hl),e			;6a67
	inc hl			;6a68
	ld (hl),d			;6a69   ; *(int*)s0 = DE
	inc hl			;6a6a
	ld (hl),c			;6a6b
	inc hl			;6a6c
	ld (hl),b			;6a6d   ; *(int*)(s0+2) = BC
	pop hl			;6a6e
	pop bc			;6a6f
	pop af			;6a70
	pop af			;6a71
	push bc			;6a72
	ret			;6a73
largo_suma:
	ld hl,00006h		;6a74
	add hl,sp			;6a77   ; sigue en largo_suma_en
largo_suma_en:
	ex de,hl			;6a78
	ld hl,00002h		;6a79
	add hl,sp			;6a7c
	ld a,(de)			;6a7d
	add a,(hl)			;6a7e
	ld (de),a			;6a7f
	inc de			;6a80
	inc hl			;6a81
	ld a,(de)			;6a82
	adc a,(hl)			;6a83
	ld (de),a			;6a84   ; *(int*)HL += s2
	inc de			;6a85
	inc hl			;6a86
	ld a,(de)			;6a87
	adc a,(hl)			;6a88
	ld (de),a			;6a89   ; *(HL+2) = ho((*(HL+2):*HL)+(s4:s2))
	inc de			;6a8a
	inc hl			;6a8b
	ld a,(de)			;6a8c
	adc a,(hl)			;6a8d
	ld (de),a			;6a8e   ; *(HL+3) = ho((*(HL+3):*HL)+(s5:s2))
	dec de			;6a8f
	dec de			;6a90
	dec de			;6a91
	ex de,hl			;6a92
	pop bc			;6a93
	pop af			;6a94
	pop af			;6a95
	push bc			;6a96
	ret			;6a97
largo_compara:
	ld hl,00009h		;6a98
	add hl,sp			;6a9b
	ex de,hl			;6a9c
	ld hl,00005h		;6a9d
	add hl,sp			;6aa0
	ld a,(de)			;6aa1
	xor (hl)			;6aa2
	jp p,largo_comparado		;6aa3   ; HL = &s5; DE = &s9; if ((*DE^*HL) >= 0) -> largo_comparado
	ex de,hl			;6aa6
	jp largo_comparado		;6aa7   ; -> largo_comparado
largo_compara_sin_signo:
	ld hl,00009h		;6aaa
	add hl,sp			;6aad   ; Segundo parametro de largo_compara_bytes: &s9
	ex de,hl			;6aae
	ld hl,00005h		;6aaf
	add hl,sp			;6ab2   ; Primer parametro de largo_compara_bytes: &s5
largo_comparado:
	call largo_compara_bytes		;6ab3   ; largo_compara_bytes(&s5, &s9)
	pop de			;6ab6
	push af			;6ab7
	ld hl,0000ah		;6ab8
	add hl,sp			;6abb
	pop af			;6abc
	ld sp,hl			;6abd
	ex de,hl			;6abe
	jp (hl)			;6abf   ; jp (hl); sigue en largo_compara_bytes
largo_compara_bytes:
	ld a,(de)			;6ac0
	cp (hl)			;6ac1
	ret nz			;6ac2   ; if (*DE != *HL) vuelve
	dec de			;6ac3
	dec hl			;6ac4
	ld a,(de)			;6ac5
	cp (hl)			;6ac6
	ret nz			;6ac7   ; if (*(DE-1) != *(HL-1)) vuelve; HL = HL-1; DE = DE-1
	dec de			;6ac8
	dec hl			;6ac9
	ld a,(de)			;6aca
	cp (hl)			;6acb
	ret nz			;6acc   ; if (*(DE-1) != *(HL-1)) vuelve; HL = HL-1; DE = DE-1
	dec de			;6acd
	dec hl			;6ace
	ld a,(de)			;6acf
	cp (hl)			;6ad0
	ret			;6ad1

; ----------------------------------------------------------------------
; DATOS largo_cambia_signo_v1: Datos de largo_cambia_signo
;   0x6ad2..0x6ad6  (4 bytes)
DATA_largo_cambia_signo_v1:
	defb 021h,002h,000h,039h	; 6ad2

; ======================================================================
; CODIGO 0x6ad6..0x6b9b  (197 bytes)
; ======================================================================


largo_cambia_signo:
	xor a			;6ad6
	sub (hl)			;6ad7
	ld (hl),a			;6ad8
	inc hl			;6ad9
	ld a,000h		;6ada
	sbc a,(hl)			;6adc
	ld (hl),a			;6add   ; *(int*)HL = 0-*(int*)HL
	inc hl			;6ade
	ld a,000h		;6adf
	sbc a,(hl)			;6ae1
	ld (hl),a			;6ae2   ; *(HL+2) = ho(0-(*(HL+2):*HL))
	inc hl			;6ae3
	ld a,000h		;6ae4
	sbc a,(hl)			;6ae6
	ld (hl),a			;6ae7   ; *(HL+3) = ho(0-(*(HL+3):*HL))
	dec hl			;6ae8
	dec hl			;6ae9
	dec hl			;6aea
	ret			;6aeb   ; vuelve con HL
compara_bc_con_signo:		; HL con BC: acarreo si HL es menor
	ld a,h			;6aec
	xor b			;6aed
	jp p,compara_bc_con_signo_6AF4		;6aee   ; if ((hi(HL)^hi(BC)) >= 0) a 0x6AF4
	ld a,b			;6af1
	cp h			;6af2
	ret			;6af3
compara_bc_con_signo_6AF4:
	ld a,h			;6af4
	cp b			;6af5
	ret nz			;6af6   ; if (hi(HL) != hi(BC)) vuelve
	ld a,l			;6af7
	cp c			;6af8
	ret			;6af9
compara_con_signo:		; HL con DE: acarreo si HL es menor
	ld a,h			;6afa
	xor d			;6afb
	jp p,compara_con_signo_6B02		;6afc   ; if ((hi(HL)^hi(DE)) >= 0) a 0x6B02
	ld a,d			;6aff
	cp h			;6b00
	ret			;6b01
compara_con_signo_6B02:
	ld a,h			;6b02
	cp d			;6b03
	ret nz			;6b04   ; if (hi(HL) != hi(DE)) vuelve
	ld a,l			;6b05
	cp e			;6b06
	ret			;6b07
divide:		; HL entre DE, con signo; el resto, en DE
	ld a,h			;6b08
	or a			;6b09
	push af			;6b0a
	xor d			;6b0b
	push af			;6b0c
	call valor_absoluto		;6b0d   ; valor_absoluto(HL)
	ex de,hl			;6b10
	call valor_absoluto		;6b11   ; r2 = valor_absoluto(DE?)
	ex de,hl			;6b14
	call divide_sin_signo		;6b15
	pop af			;6b18
	call m,cambia_signo		;6b19   ; if ((hi(HL)^hi(DE)) < 0) cambia_signo(DE?/r2)
	pop af			;6b1c
	ex de,hl			;6b1d
	call m,cambia_signo		;6b1e   ; if (HL < 0) cambia_signo(DE?%r2)
	ex de,hl			;6b21
	ret			;6b22   ; vuelve con HL
valor_absoluto:
	ld a,h			;6b23
	or a			;6b24
	ret p			;6b25   ; if (HL >= 0) vuelve con HL
cambia_signo:
	dec hl			;6b26
	ld a,l			;6b27
	cpl			;6b28
	ld l,a			;6b29
	ld a,h			;6b2a
	cpl			;6b2b
	ld h,a			;6b2c
	ret			;6b2d   ; vuelve con HL-1^-1
divide_sin_signo:		; HL entre DE; el resto, en DE
	ld b,d			;6b2e
	ld c,e			;6b2f
	ex de,hl			;6b30
	ld hl,00000h		;6b31
	ld a,010h		;6b34   ; HL = 0; DE = HL; BC = DE
divide_sin_signo_6B36:
	push af			;6b36
	add hl,hl			;6b37
	xor a			;6b38
	ex de,hl			;6b39
	add hl,hl			;6b3a
	ex de,hl			;6b3b
	adc a,l			;6b3c
	sub c			;6b3d
	ld l,a			;6b3e
	ld a,h			;6b3f
	sbc a,b			;6b40
	ld h,a			;6b41
	inc e			;6b42
	jp nc,divide_sin_signo_6B48		;6b43   ; s0 = A; HL = (hi(HL*2):ho(0-((char)(HL*2):*HL)))-BC; DE = (hi(DE*2):(char)(DE*2)+1); if ((char)(DE*2) >= 255) a 0x6B48
	add hl,bc			;6b46
	dec e			;6b47   ; HL = HL+BC; DE = (hi(DE):(char)DE-1)
divide_sin_signo_6B48:
	pop af			;6b48
	dec a			;6b49
	jp nz,divide_sin_signo_6B36		;6b4a   ; if (hi(s0) != 1) a 0x6B36
	ex de,hl			;6b4d
	ret			;6b4e   ; vuelve con DE
multiplica:		; HL por DE
	ld b,h			;6b4f
	ld c,l			;6b50
	ld hl,00000h		;6b51
	ld a,010h		;6b54   ; HL = 0; BC = HL; A = 16
multiplica_6B56:
	add hl,hl			;6b56
	ex de,hl			;6b57
	add hl,hl			;6b58
	ex de,hl			;6b59
	jp nc,multiplica_6B5E		;6b5a   ; HL = HL*2; DE = DE*2; if (nc?) a 0x6B5E
	add hl,bc			;6b5d   ; HL = HL+BC
multiplica_6B5E:
	dec a			;6b5e
	jp nz,multiplica_6B56		;6b5f   ; A = A-1; if (A != 1) a 0x6B56
	ret			;6b62   ; vuelve con HL
mete_en_pila_6:
	ld de,00006h		;6b63
	jp mete_en_pila_6B75		;6b66   ; -> f6B75
mete_en_pila_4:
	ld de,00004h		;6b69
	jp mete_en_pila_6B75		;6b6c   ; -> f6B75
mete_en_pila:
	ex (sp),hl			;6b6f   ; ex (sp),hl
	ld e,(hl)			;6b70
	inc hl			;6b71
	ld d,(hl)			;6b72
	inc hl			;6b73
	ex (sp),hl			;6b74   ; ex (sp),hl
mete_en_pila_6B75:
	ex de,hl			;6b75
	add hl,sp			;6b76
	ld (hl),e			;6b77
	inc hl			;6b78
	ld (hl),d			;6b79   ; *(int*)SP+*(int*)HL = HL+2
	ex de,hl			;6b7a
	ret			;6b7b
pila_10:
	ld hl,00008h		;6b7c
	jp saca_de_pila_6B95		;6b7f   ; -> f6B95
pila_6:
	ld hl,00006h		;6b82
	jp saca_de_pila_6B95		;6b85   ; -> f6B95
pila_4:
	ld hl,00004h		;6b88
	jp saca_de_pila_6B95		;6b8b   ; -> f6B95
saca_de_pila:		; La palabra que esta tan honda en la pila como dicen los dos bytes de detras de la llamada
	pop hl			;6b8e
	ld e,(hl)			;6b8f
	inc hl			;6b90
	ld d,(hl)			;6b91
	inc hl			;6b92
	push hl			;6b93
	ex de,hl			;6b94
saca_de_pila_6B95:
	add hl,sp			;6b95
	ld e,(hl)			;6b96
	inc hl			;6b97
	ld d,(hl)			;6b98
	ex de,hl			;6b99
	ret			;6b9a
