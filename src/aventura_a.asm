; ==========================================================================
; LA AVENTURA ORIGINAL - MSX (Dinamic) - la base de datos de la primera parte
; ==========================================================================

	org 00100h


; ===== LA CABECERA =====
DATA_cabecera:
; version 1 de DAAD
	defb 001h	; 0100
; el ordenador (4, MSX) y el idioma (1, espaniol)
	defb 041h	; 0101
; la palabra vacia, _
	defb 05fh	; 0102
; cuantos hay: objetos 9, localidades 49, mensajes 140, mensajes del sistema 63 y procesos 17
	defb 009h,031h,08ch,03fh,011h	; 0103
; donde esta: letras
	defw 00795h	; 0108
; donde esta: procesos
	defw 0376ch	; 010a
; donde esta: textos de objetos
	defw 0211ch	; 010c
; donde esta: textos de localidades
	defw 02956h	; 010e
; donde esta: textos de mensajes
	defw 01f49h	; 0110
; donde esta: textos de sistema
	defw 00c0bh	; 0112
; donde esta: conexiones
	defw 02aa1h	; 0114
; donde esta: vocabulario
	defw 00120h	; 0116
; donde esta: donde
	defw 02b1eh	; 0118
; donde esta: nombres
	defw 02b03h	; 011a
; donde esta: pesos
	defw 02b15h	; 011c
; donde esta: el final
	defw 0378eh	; 011e

; ===== EL VOCABULARIO: cinco letras (al reves de bits), numero y clase =====
DATA_vocabulario:
; áRBOL: nombre 58
	defb 0eah,0adh,0bdh,0b0h,0b3h,03ah,002h	; 0120
; ABAJO: verbo 10
	defb 0beh,0bdh,0beh,0b5h,0b0h,00ah,000h	; 0127
; ABAND: verbo 103
	defb 0beh,0bdh,0beh,0b1h,0bbh,067h,000h	; 012e
; ABRIR: verbo 18
	defb 0beh,0bdh,0adh,0b6h,0adh,012h,000h	; 0135
; ABRO: verbo 18
	defb 0beh,0bdh,0adh,0b0h,0dfh,012h,000h	; 013c
; AD: verbo 116
	defb 0beh,0bbh,0dfh,0dfh,0dfh,074h,000h	; 0143
; AGARR: verbo 20
	defb 0beh,0b8h,0beh,0adh,0adh,014h,000h	; 014a
; AGITA: verbo 41
	defb 0beh,0b8h,0b6h,0abh,0beh,029h,000h	; 0151
; AGITO: verbo 41
	defb 0beh,0b8h,0b6h,0abh,0b0h,029h,000h	; 0158
; AGUA: nombre 57
	defb 0beh,0b8h,0aah,0beh,0dfh,039h,002h	; 015f
; AGUJE: nombre 77
	defb 0beh,0b8h,0aah,0b5h,0bah,04dh,002h	; 0166
; ALTOS: adjetivo 102
	defb 0beh,0b3h,0abh,0b0h,0ach,066h,003h	; 016d
; APAGA: verbo 24
	defb 0beh,0afh,0beh,0b8h,0beh,018h,000h	; 0174
; APAGO: verbo 24
	defb 0beh,0afh,0beh,0b8h,0b0h,018h,000h	; 017b
; ARBOL: nombre 58
	defb 0beh,0adh,0bdh,0b0h,0b3h,03ah,002h	; 0182
; ARRIB: verbo 9
	defb 0beh,0adh,0adh,0b6h,0bdh,009h,000h	; 0189
; ARROY: nombre 57
	defb 0beh,0adh,0adh,0b0h,0a6h,039h,002h	; 0190
; ASOMA: verbo 39
	defb 0beh,0ach,0b0h,0b2h,0beh,027h,000h	; 0197
; ASOMO: verbo 39
	defb 0beh,0ach,0b0h,0b2h,0b0h,027h,000h	; 019e
; ASUST: verbo 106
	defb 0beh,0ach,0aah,0ach,0abh,06ah,000h	; 01a5
; ATACA: verbo 106
	defb 0beh,0abh,0beh,0bch,0beh,06ah,000h	; 01ac
; ATACO: verbo 106
	defb 0beh,0abh,0beh,0bch,0b0h,06ah,000h	; 01b3
; AYUDA: verbo 15
	defb 0beh,0a6h,0aah,0bbh,0beh,00fh,000h	; 01ba
; AZUFR: nombre 60
	defb 0beh,0a5h,0aah,0b9h,0adh,03ch,002h	; 01c1
; BAJAR: verbo 10
	defb 0bdh,0beh,0b5h,0beh,0adh,00ah,000h	; 01c8
; BAJO: verbo 10
	defb 0bdh,0beh,0b5h,0b0h,0dfh,00ah,000h	; 01cf
; BARRO: nombre 90
	defb 0bdh,0beh,0adh,0adh,0b0h,05ah,002h	; 01d6
; BATER: nombre 55
	defb 0bdh,0beh,0abh,0bah,0adh,037h,002h	; 01dd
; BEBER: verbo 40
	defb 0bdh,0bah,0bdh,0bah,0adh,028h,000h	; 01e4
; BEBO: verbo 40
	defb 0bdh,0bah,0bdh,0b0h,0dfh,028h,000h	; 01eb
; BOCA: nombre 111
	defb 0bdh,0b0h,0bch,0beh,0dfh,06fh,002h	; 01f2
; BORDE: nombre 76
	defb 0bdh,0b0h,0adh,0bbh,0bah,04ch,002h	; 01f9
; BOSQU: nombre 58
	defb 0bdh,0b0h,0ach,0aeh,0aah,03ah,002h	; 0200
; BOTAS: nombre 101
	defb 0bdh,0b0h,0abh,0beh,0ach,065h,002h	; 0207
; BOTEL: nombre 53
	defb 0bdh,0b0h,0abh,0bah,0b3h,035h,002h	; 020e
; BRILL: nombre 107
	defb 0bdh,0adh,0b6h,0b3h,0b3h,06bh,002h	; 0215
; BUSCA: verbo 20
	defb 0bdh,0aah,0ach,0bch,0beh,014h,000h	; 021c
; BUSCO: verbo 20
	defb 0bdh,0aah,0ach,0bch,0b0h,014h,000h	; 0223
; CABAÑ: nombre 56
	defb 0bch,0beh,0bdh,0beh,0e4h,038h,002h	; 022a
; CABRó: verbo 96
	defb 0bch,0beh,0bdh,0adh,0e7h,060h,000h	; 0231
; CABRO: verbo 96
	defb 0bch,0beh,0bdh,0adh,0b0h,060h,000h	; 0238
; CAMIN: nombre 66
	defb 0bch,0beh,0b2h,0b6h,0b1h,042h,002h	; 023f
; CANDA: nombre 90
	defb 0bch,0beh,0b1h,0bbh,0beh,05ah,002h	; 0246
; CAPUL: verbo 95
	defb 0bch,0beh,0afh,0aah,0b3h,05fh,000h	; 024d
; CARGA: verbo 27
	defb 0bch,0beh,0adh,0b8h,0beh,01bh,000h	; 0254
; CARTE: nombre 93
	defb 0bch,0beh,0adh,0abh,0bah,05dh,002h	; 025b
; CASA: nombre 56
	defb 0bch,0beh,0ach,0beh,0dfh,038h,002h	; 0262
; CASCA: nombre 92
	defb 0bch,0beh,0ach,0bch,0beh,05ch,002h	; 0269
; CASIT: nombre 56
	defb 0bch,0beh,0ach,0b6h,0abh,038h,002h	; 0270
; CAVER: nombre 56
	defb 0bch,0beh,0a9h,0bah,0adh,038h,002h	; 0277
; CERRA: verbo 19
	defb 0bch,0bah,0adh,0adh,0beh,013h,000h	; 027e
; CHARC: nombre 75
	defb 0bch,0b7h,0beh,0adh,0bch,04bh,002h	; 0285
; CIERR: verbo 19
	defb 0bch,0b6h,0bah,0adh,0adh,013h,000h	; 028c
; CLARO: nombre 79
	defb 0bch,0b3h,0beh,0adh,0b0h,04fh,002h	; 0293
; COGE: verbo 20
	defb 0bch,0b0h,0b8h,0bah,0dfh,014h,000h	; 029a
; COGER: verbo 20
	defb 0bch,0b0h,0b8h,0bah,0adh,014h,000h	; 02a1
; COJO: verbo 20
	defb 0bch,0b0h,0b5h,0b0h,0dfh,014h,000h	; 02a8
; COLIN: nombre 65
	defb 0bch,0b0h,0b3h,0b6h,0b1h,041h,002h	; 02af
; COMER: verbo 38
	defb 0bch,0b0h,0b2h,0bah,0adh,026h,000h	; 02b6
; COMO: verbo 38
	defb 0bch,0b0h,0b2h,0b0h,0dfh,026h,000h	; 02bd
; CULO: verbo 96
	defb 0bch,0aah,0b3h,0b0h,0dfh,060h,000h	; 02c4
; D: verbo 47
	defb 0bbh,0dfh,0dfh,0dfh,0dfh,02fh,000h	; 02cb
; DAR: verbo 108
	defb 0bbh,0beh,0adh,0dfh,0dfh,06ch,000h	; 02d2
; DARLE: verbo 108
	defb 0bbh,0beh,0adh,0b3h,0bah,06ch,000h	; 02d9
; DECIR: verbo 105
	defb 0bbh,0bah,0bch,0b6h,0adh,069h,000h	; 02e0
; DEJA: verbo 21
	defb 0bbh,0bah,0b5h,0beh,0dfh,015h,000h	; 02e7
; DEJAR: verbo 21
	defb 0bbh,0bah,0b5h,0beh,0adh,015h,000h	; 02ee
; DEJO: verbo 21
	defb 0bbh,0bah,0b5h,0b0h,0dfh,015h,000h	; 02f5
; DEPRE: nombre 88
	defb 0bbh,0bah,0afh,0adh,0bah,058h,002h	; 02fc
; DESCO: nombre 71
	defb 0bbh,0bah,0ach,0bch,0b0h,047h,002h	; 0303
; DESCR: verbo 47
	defb 0bbh,0bah,0ach,0bch,0adh,02fh,000h	; 030a
; DIGO: verbo 105
	defb 0bbh,0b6h,0b8h,0b0h,0dfh,069h,000h	; 0311
; DOY: verbo 108
	defb 0bbh,0b0h,0a6h,0dfh,0dfh,06ch,000h	; 0318
; E: nombre 3
	defb 0bah,0dfh,0dfh,0dfh,0dfh,003h,002h	; 031f
; ELFIT: nombre 104
	defb 0bah,0b3h,0b9h,0b6h,0abh,068h,002h	; 0326
; ELFO: nombre 104
	defb 0bah,0b3h,0b9h,0b0h,0dfh,068h,002h	; 032d
; EMPUJ: verbo 18
	defb 0bah,0b2h,0afh,0aah,0b5h,012h,000h	; 0334
; ENANO: nombre 68
	defb 0bah,0b1h,0beh,0b1h,0b0h,044h,002h	; 033b
; ENCEN: verbo 23
	defb 0bah,0b1h,0bch,0bah,0b1h,017h,000h	; 0342
; ENCIE: verbo 23
	defb 0bah,0b1h,0bch,0b6h,0bah,017h,000h	; 0349
; ENTRA: verbo 11
	defb 0bah,0b1h,0abh,0adh,0beh,00bh,000h	; 0350
; ENTRO: verbo 11
	defb 0bah,0b1h,0abh,0adh,0b0h,00bh,000h	; 0357
; ESCAL: nombre 74
	defb 0bah,0ach,0bch,0beh,0b3h,04ah,002h	; 035e
; ESCUC: verbo 113
	defb 0bah,0ach,0bch,0aah,0bch,071h,000h	; 0365
; ESPER: verbo 25
	defb 0bah,0ach,0afh,0bah,0adh,019h,000h	; 036c
; ESPIR: nombre 78
	defb 0bah,0ach,0afh,0b6h,0adh,04eh,002h	; 0373
; ESTáS: nombre 18
	defb 0bah,0ach,0abh,0eah,0ach,012h,002h	; 037a
; ESTAS: nombre 18
	defb 0bah,0ach,0abh,0beh,0ach,012h,002h	; 0381
; ESTE: nombre 3
	defb 0bah,0ach,0abh,0bah,0dfh,003h,002h	; 0388
; ESTRU: nombre 114
	defb 0bah,0ach,0abh,0adh,0aah,072h,002h	; 038f
; EX: verbo 30
	defb 0bah,0a7h,0dfh,0dfh,0dfh,01eh,000h	; 0396
; EXAM: verbo 30
	defb 0bah,0a7h,0beh,0b2h,0dfh,01eh,000h	; 039d
; EXAMI: verbo 30
	defb 0bah,0a7h,0beh,0b2h,0b6h,01eh,000h	; 03a4
; FIGUR: nombre 104
	defb 0b9h,0b6h,0b8h,0aah,0adh,068h,002h	; 03ab
; FIN: verbo 103
	defb 0b9h,0b6h,0b1h,0dfh,0dfh,067h,000h	; 03b2
; FOLLA: verbo 95
	defb 0b9h,0b0h,0b3h,0b3h,0beh,05fh,000h	; 03b9
; FOLLE: verbo 95
	defb 0b9h,0b0h,0b3h,0b3h,0bah,05fh,000h	; 03c0
; FRAGA: nombre 60
	defb 0b9h,0adh,0beh,0b8h,0beh,03ch,002h	; 03c7
; GILIP: verbo 95
	defb 0b8h,0b6h,0b3h,0b6h,0afh,05fh,000h	; 03ce
; GRáFI: nombre 31
	defb 0b8h,0adh,0eah,0b9h,0b6h,01fh,002h	; 03d5
; GRABA: verbo 26
	defb 0b8h,0adh,0beh,0bdh,0beh,01ah,000h	; 03dc
; GRAFI: nombre 31
	defb 0b8h,0adh,0beh,0b9h,0b6h,01fh,002h	; 03e3
; GRIET: nombre 87
	defb 0b8h,0adh,0b6h,0bah,0abh,057h,002h	; 03ea
; GRITA: verbo 106
	defb 0b8h,0adh,0b6h,0abh,0beh,06ah,000h	; 03f1
; GRITO: verbo 106
	defb 0b8h,0adh,0b6h,0abh,0b0h,06ah,000h	; 03f8
; HABIT: nombre 69
	defb 0b7h,0beh,0bdh,0b6h,0abh,045h,002h	; 03ff
; HABLA: verbo 105
	defb 0b7h,0beh,0bdh,0b3h,0beh,069h,000h	; 0406
; HABLO: verbo 105
	defb 0b7h,0beh,0bdh,0b3h,0b0h,069h,000h	; 040d
; HOLA: nombre 115
	defb 0b7h,0b0h,0b3h,0beh,0dfh,073h,002h	; 0414
; I: nombre 14
	defb 0b6h,0dfh,0dfh,0dfh,0dfh,00eh,002h	; 041b
; IDIOT: verbo 95
	defb 0b6h,0bbh,0b6h,0b0h,0abh,05fh,000h	; 0422
; IMBEC: verbo 95
	defb 0b6h,0b2h,0bdh,0bah,0bch,05fh,000h	; 0429
; INSER: verbo 45
	defb 0b6h,0b1h,0ach,0bah,0adh,02dh,000h	; 0430
; INTRO: verbo 45
	defb 0b6h,0b1h,0abh,0adh,0b0h,02dh,000h	; 0437
; INVEN: nombre 14
	defb 0b6h,0b1h,0a9h,0bah,0b1h,00eh,002h	; 043e
; JODE: verbo 95
	defb 0b5h,0b0h,0bbh,0bah,0dfh,05fh,000h	; 0445
; JODER: verbo 95
	defb 0b5h,0b0h,0bbh,0bah,0adh,05fh,000h	; 044c
; JODES: verbo 95
	defb 0b5h,0b0h,0bbh,0bah,0ach,05fh,000h	; 0453
; JOPUT: verbo 96
	defb 0b5h,0b0h,0afh,0aah,0abh,060h,000h	; 045a
; LáMPA: nombre 50
	defb 0b3h,0eah,0b2h,0afh,0beh,032h,002h	; 0461
; LAMPA: nombre 50
	defb 0b3h,0beh,0b2h,0afh,0beh,032h,002h	; 0468
; LAVA: nombre 63
	defb 0b3h,0beh,0a9h,0beh,0dfh,03fh,002h	; 046f
; LECHO: nombre 86
	defb 0b3h,0bah,0bch,0b7h,0b0h,056h,002h	; 0476
; LEE: verbo 37
	defb 0b3h,0bah,0bah,0dfh,0dfh,025h,000h	; 047d
; LEER: verbo 37
	defb 0b3h,0bah,0bah,0adh,0dfh,025h,000h	; 0484
; LEO: verbo 37
	defb 0b3h,0bah,0b0h,0dfh,0dfh,025h,000h	; 048b
; LETRE: nombre 93
	defb 0b3h,0bah,0abh,0adh,0bah,05dh,002h	; 0492
; LINTE: nombre 50
	defb 0b3h,0b6h,0b1h,0abh,0bah,032h,002h	; 0499
; LLAMA: nombre 109
	defb 0b3h,0b3h,0beh,0b2h,0beh,06dh,002h	; 04a0
; LLAVE: nombre 54
	defb 0b3h,0b3h,0beh,0a9h,0bah,036h,002h	; 04a7
; LLENA: verbo 34
	defb 0b3h,0b3h,0bah,0b1h,0beh,022h,000h	; 04ae
; LLENO: verbo 34
	defb 0b3h,0b3h,0bah,0b1h,0b0h,022h,000h	; 04b5
; LLORA: nombre 18
	defb 0b3h,0b3h,0b0h,0adh,0beh,012h,002h	; 04bc
; LOAD: verbo 27
	defb 0b3h,0b0h,0beh,0bbh,0dfh,01bh,000h	; 04c3
; LUZ: verbo 100
	defb 0b3h,0aah,0a5h,0dfh,0dfh,064h,000h	; 04ca
; M: verbo 47
	defb 0b2h,0dfh,0dfh,0dfh,0dfh,02fh,000h	; 04d1
; MAGMA: nombre 63
	defb 0b2h,0beh,0b8h,0b2h,0beh,03fh,002h	; 04d8
; MARIC: verbo 95
	defb 0b2h,0beh,0adh,0b6h,0bch,05fh,000h	; 04df
; MATAR: verbo 16
	defb 0b2h,0beh,0abh,0beh,0adh,010h,000h	; 04e6
; MATO: verbo 16
	defb 0b2h,0beh,0abh,0b0h,0dfh,010h,000h	; 04ed
; MESA: nombre 82
	defb 0b2h,0bah,0ach,0beh,0dfh,052h,002h	; 04f4
; MESAS: nombre 82
	defb 0b2h,0bah,0ach,0beh,0ach,052h,002h	; 04fb
; METER: verbo 45
	defb 0b2h,0bah,0abh,0bah,0adh,02dh,000h	; 0502
; METO: verbo 45
	defb 0b2h,0bah,0abh,0b0h,0dfh,02dh,000h	; 0509
; MIERD: verbo 95
	defb 0b2h,0b6h,0bah,0adh,0bbh,05fh,000h	; 0510
; MIRAR: verbo 47
	defb 0b2h,0b6h,0adh,0beh,0adh,02fh,000h	; 0517
; MONED: nombre 51
	defb 0b2h,0b0h,0b1h,0bah,0bbh,033h,002h	; 051e
; MOVER: verbo 41
	defb 0b2h,0b0h,0a9h,0bah,0adh,029h,000h	; 0525
; MUEVO: verbo 41
	defb 0b2h,0aah,0bah,0a9h,0b0h,029h,000h	; 052c
; N: nombre 13
	defb 0b1h,0dfh,0dfh,0dfh,0dfh,00dh,002h	; 0533
; NE: nombre 5
	defb 0b1h,0bah,0dfh,0dfh,0dfh,005h,002h	; 053a
; NO: nombre 6
	defb 0b1h,0b0h,0dfh,0dfh,0dfh,006h,002h	; 0541
; NOMBR: nombre 109
	defb 0b1h,0b0h,0b2h,0bdh,0adh,06dh,002h	; 0548
; NORES: nombre 5
	defb 0b1h,0b0h,0adh,0bah,0ach,005h,002h	; 054f
; NOROE: nombre 6
	defb 0b1h,0b0h,0adh,0b0h,0bah,006h,002h	; 0556
; NORTE: nombre 13
	defb 0b1h,0b0h,0adh,0abh,0bah,00dh,002h	; 055d
; O: nombre 4
	defb 0b0h,0dfh,0dfh,0dfh,0dfh,004h,002h	; 0564
; OCURR: nombre 18
	defb 0b0h,0bch,0aah,0adh,0adh,012h,002h	; 056b
; OESTE: nombre 4
	defb 0b0h,0bah,0ach,0abh,0bah,004h,002h	; 0572
; OIGO: verbo 113
	defb 0b0h,0b6h,0b8h,0b0h,0dfh,071h,000h	; 0579
; OIR: verbo 113
	defb 0b0h,0b6h,0adh,0dfh,0dfh,071h,000h	; 0580
; PARED: nombre 70
	defb 0afh,0beh,0adh,0bah,0bbh,046h,002h	; 0587
; PASA: nombre 18
	defb 0afh,0beh,0ach,0beh,0dfh,012h,002h	; 058e
; PEDIR: verbo 44
	defb 0afh,0bah,0bbh,0b6h,0adh,02ch,000h	; 0595
; PEGAR: verbo 106
	defb 0afh,0bah,0b8h,0beh,0adh,06ah,000h	; 059c
; PEGO: verbo 106
	defb 0afh,0bah,0b8h,0b0h,0dfh,06ah,000h	; 05a3
; PESTE: nombre 60
	defb 0afh,0bah,0ach,0abh,0bah,03ch,002h	; 05aa
; PICNI: nombre 81
	defb 0afh,0b6h,0bch,0b1h,0b6h,051h,002h	; 05b1
; PILA: nombre 55
	defb 0afh,0b6h,0b3h,0beh,0dfh,037h,002h	; 05b8
; PILAS: nombre 55
	defb 0afh,0b6h,0b3h,0beh,0ach,037h,002h	; 05bf
; PONER: verbo 45
	defb 0afh,0b0h,0b1h,0bah,0adh,02dh,000h	; 05c6
; PONGO: verbo 45
	defb 0afh,0b0h,0b1h,0b8h,0b0h,02dh,000h	; 05cd
; POZO: nombre 111
	defb 0afh,0b0h,0a5h,0b0h,0dfh,06fh,002h	; 05d4
; PRECI: nombre 67
	defb 0afh,0adh,0bah,0bch,0b6h,043h,002h	; 05db
; PREGU: verbo 105
	defb 0afh,0adh,0bah,0b8h,0aah,069h,000h	; 05e2
; PUERT: nombre 89
	defb 0afh,0aah,0bah,0adh,0abh,059h,002h	; 05e9
; PUTA: verbo 96
	defb 0afh,0aah,0abh,0beh,0dfh,060h,000h	; 05f0
; QUIER: nombre 18
	defb 0aeh,0aah,0b6h,0bah,0adh,012h,002h	; 05f7
; QUITA: verbo 46
	defb 0aeh,0aah,0b6h,0abh,0beh,02eh,000h	; 05fe
; QUITO: verbo 46
	defb 0aeh,0aah,0b6h,0abh,0b0h,02eh,000h	; 0605
; RABIA: nombre 18
	defb 0adh,0beh,0bdh,0b6h,0beh,012h,002h	; 060c
; RAM: nombre 99
	defb 0adh,0beh,0b2h,0dfh,0dfh,063h,002h	; 0613
; RAMA: nombre 58
	defb 0adh,0beh,0b2h,0beh,0dfh,03ah,002h	; 061a
; RAMAS: nombre 58
	defb 0adh,0beh,0b2h,0beh,0ach,03ah,002h	; 0621
; RAMPA: nombre 66
	defb 0adh,0beh,0b2h,0afh,0beh,042h,002h	; 0628
; REJA: nombre 89
	defb 0adh,0bah,0b5h,0beh,0dfh,059h,002h	; 062f
; REJAS: nombre 89
	defb 0adh,0bah,0b5h,0beh,0ach,059h,002h	; 0636
; RETIR: verbo 103
	defb 0adh,0bah,0abh,0b6h,0adh,067h,000h	; 063d
; RINDO: verbo 103
	defb 0adh,0b6h,0b1h,0bbh,0b0h,067h,000h	; 0644
; RIO: nombre 57
	defb 0adh,0b6h,0b0h,0dfh,0dfh,039h,002h	; 064b
; ROMPE: verbo 49
	defb 0adh,0b0h,0b2h,0afh,0bah,031h,000h	; 0652
; ROMPO: verbo 49
	defb 0adh,0b0h,0b2h,0afh,0b0h,031h,000h	; 0659
; SíGUE: nombre 106
	defb 0ach,0e8h,0b8h,0aah,0bah,06ah,002h	; 0660
; S: nombre 2
	defb 0ach,0dfh,0dfh,0dfh,0dfh,002h,002h	; 0667
; SACAR: verbo 46
	defb 0ach,0beh,0bch,0beh,0adh,02eh,000h	; 066e
; SACO: verbo 46
	defb 0ach,0beh,0bch,0b0h,0dfh,02eh,000h	; 0675
; SACUD: verbo 41
	defb 0ach,0beh,0bch,0aah,0bbh,029h,000h	; 067c
; SALGO: verbo 12
	defb 0ach,0beh,0b3h,0b8h,0b0h,00ch,000h	; 0683
; SALID: verbo 110
	defb 0ach,0beh,0b3h,0b6h,0bbh,06eh,000h	; 068a
; SALIR: verbo 12
	defb 0ach,0beh,0b3h,0b6h,0adh,00ch,000h	; 0691
; SALTA: verbo 94
	defb 0ach,0beh,0b3h,0abh,0beh,05eh,000h	; 0698
; SALTO: verbo 94
	defb 0ach,0beh,0b3h,0abh,0b0h,05eh,000h	; 069f
; SALUD: verbo 112
	defb 0ach,0beh,0b3h,0aah,0bbh,070h,000h	; 06a6
; SAVE: verbo 26
	defb 0ach,0beh,0a9h,0bah,0dfh,01ah,000h	; 06ad
; SE: nombre 7
	defb 0ach,0bah,0dfh,0dfh,0dfh,007h,002h	; 06b4
; SENDA: nombre 66
	defb 0ach,0bah,0b1h,0bbh,0beh,042h,002h	; 06bb
; SENTA: verbo 48
	defb 0ach,0bah,0b1h,0abh,0beh,030h,000h	; 06c2
; SIENT: verbo 48
	defb 0ach,0b6h,0bah,0b1h,0abh,030h,000h	; 06c9
; SIGUE: nombre 106
	defb 0ach,0b6h,0b8h,0aah,0bah,06ah,002h	; 06d0
; SILLA: nombre 83
	defb 0ach,0b6h,0b3h,0b3h,0beh,053h,002h	; 06d7
; SO: nombre 8
	defb 0ach,0b0h,0dfh,0dfh,0dfh,008h,002h	; 06de
; SOLTA: verbo 21
	defb 0ach,0b0h,0b3h,0abh,0beh,015h,000h	; 06e5
; SUBIR: verbo 9
	defb 0ach,0aah,0bdh,0b6h,0adh,009h,000h	; 06ec
; SUBO: verbo 9
	defb 0ach,0aah,0bdh,0b0h,0dfh,009h,000h	; 06f3
; SUCED: nombre 18
	defb 0ach,0aah,0bch,0bah,0bbh,012h,002h	; 06fa
; SUELO: nombre 72
	defb 0ach,0aah,0bah,0b3h,0b0h,048h,002h	; 0701
; SUELT: verbo 21
	defb 0ach,0aah,0bah,0b3h,0abh,015h,000h	; 0708
; SUR: nombre 2
	defb 0ach,0aah,0adh,0dfh,0dfh,002h,002h	; 070f
; SURES: nombre 7
	defb 0ach,0aah,0adh,0bah,0ach,007h,002h	; 0716
; SUROE: nombre 8
	defb 0ach,0aah,0adh,0b0h,0bah,008h,002h	; 071d
; TIEMP: nombre 36
	defb 0abh,0b6h,0bah,0b2h,0afh,024h,002h	; 0724
; TODO: nombre 22
	defb 0abh,0b0h,0bbh,0b0h,0dfh,016h,002h	; 072b
; TORTI: nombre 52
	defb 0abh,0b0h,0adh,0abh,0b6h,034h,002h	; 0732
; TREPA: verbo 9
	defb 0abh,0adh,0bah,0afh,0beh,009h,000h	; 0739
; TREPO: verbo 9
	defb 0abh,0adh,0bah,0afh,0b0h,009h,000h	; 0740
; VACIA: verbo 33
	defb 0a9h,0beh,0bch,0b6h,0beh,021h,000h	; 0747
; VACIO: verbo 33
	defb 0a9h,0beh,0bch,0b6h,0b0h,021h,000h	; 074e
; VALLE: nombre 80
	defb 0a9h,0beh,0b3h,0b3h,0bah,050h,002h	; 0755
; VEN: nombre 106
	defb 0a9h,0bah,0b1h,0dfh,0dfh,06ah,002h	; 075c
; VENTA: nombre 73
	defb 0a9h,0bah,0b1h,0abh,0beh,049h,002h	; 0763
; VENTE: nombre 106
	defb 0a9h,0bah,0b1h,0abh,0bah,06ah,002h	; 076a
; VIENE: nombre 106
	defb 0a9h,0b6h,0bah,0b1h,0bah,06ah,002h	; 0771
; VIVES: nombre 56
	defb 0a9h,0b6h,0a9h,0bah,0ach,038h,002h	; 0778
; VOLCA: nombre 62
	defb 0a9h,0b0h,0b3h,0bch,0beh,03eh,002h	; 077f
; Y: conjuncion 35
	defb 0a6h,0dfh,0dfh,0dfh,0dfh,023h,005h	; 0786
; ZAPAT: nombre 101
	defb 0a5h,0beh,0afh,0beh,0abh,065h,002h	; 078d
; fin del vocabulario
	defb 000h	; 0794

; ===== LOS 128 TROZOS DE TEXTO QUE SE REPITEN: el bit 7 marca la ultima letra =====
DATA_trozos:
; el primero esta vacio
	defb 0ffh	; 0795
; 128: "     "
	defb 020h,020h,020h,020h,0a0h	; 0796
; 129: " una "
	defb 020h,075h,06eh,061h,0a0h	; 079b
; 130: " del "
	defb 020h,064h,065h,06ch,0a0h	; 07a0
; 131: " que "
	defb 020h,071h,075h,065h,0a0h	; 07a5
; 132: "bosqu"
	defb 062h,06fh,073h,071h,0f5h	; 07aa
; 133: "stás "
	defb 073h,074h,015h,073h,0a0h	; 07af
; 134: "a de "
	defb 061h,020h,064h,065h,0a0h	; 07b4
; 135: "n el "
	defb 06eh,020h,065h,06ch,0a0h	; 07b9
; 136: "volcá"
	defb 076h,06fh,06ch,063h,095h	; 07be
; 137: "a el "
	defb 061h,020h,065h,06ch,0a0h	; 07c3
; 138: "entra"
	defb 065h,06eh,074h,072h,0e1h	; 07c8
; 139: "Este "
	defb 045h,073h,074h,065h,0a0h	; 07cd
; 140: "A DE "
	defb 041h,020h,044h,045h,0a0h	; 07d2
; 141: "o te "
	defb 06fh,020h,074h,065h,0a0h	; 07d7
; 142: "o se "
	defb 06fh,020h,073h,065h,0a0h	; 07dc
; 143: "valle"
	defb 076h,061h,06ch,06ch,0e5h	; 07e1
; 144: "a un "
	defb 061h,020h,075h,06eh,0a0h	; 07e6
; 145: "arece"
	defb 061h,072h,065h,063h,0e5h	; 07eb
; 146: "árbol"
	defb 015h,072h,062h,06fh,0ech	; 07f0
; 147: "E DE "
	defb 045h,020h,044h,045h,0a0h	; 07f5
; 148: " con "
	defb 020h,063h,06fh,06eh,0a0h	; 07fa
; 149: "ente "
	defb 065h,06eh,074h,065h,0a0h	; 07ff
; 150: "s la "
	defb 073h,020h,06ch,061h,0a0h	; 0804
; 151: " tien"
	defb 020h,074h,069h,065h,0eeh	; 0809
; 152: "o la "
	defb 06fh,020h,06ch,061h,0a0h	; 080e
; 153: "File "
	defb 046h,069h,06ch,065h,0a0h	; 0813
; 154: " suel"
	defb 020h,073h,075h,065h,0ech	; 0818
; 155: "uerte"
	defb 075h,065h,072h,074h,0e5h	; 081d
; 156: " por "
	defb 020h,070h,06fh,072h,0a0h	; 0822
; 157: "o de "
	defb 06fh,020h,064h,065h,0a0h	; 0827
; 158: "las p"
	defb 06ch,061h,073h,020h,0f0h	; 082c
; 159: "a la "
	defb 061h,020h,06ch,061h,0a0h	; 0831
; 160: "es el"
	defb 065h,073h,020h,065h,0ech	; 0836
; 161: "e la "
	defb 065h,020h,06ch,061h,0a0h	; 083b
; 162: "   CL"
	defb 020h,020h,020h,043h,0cch	; 0840
; 163: "ACCES"
	defb 041h,043h,043h,045h,0d3h	; 0845
; 164: "rofun"
	defb 072h,06fh,066h,075h,0eeh	; 084a
; 165: "*****"
	defb 02ah,02ah,02ah,02ah,0aah	; 084f
; 166: "Norte"
	defb 04eh,06fh,072h,074h,0e5h	; 0854
; 167: ". Al "
	defb 02eh,020h,041h,06ch,0a0h	; 0859
; 168: " al "
	defb 020h,061h,06ch,0a0h	; 085e
; 169: " de "
	defb 020h,064h,065h,0a0h	; 0862
; 170: "UNA "
	defb 055h,04eh,041h,0a0h	; 0866
; 171: " est"
	defb 020h,065h,073h,0f4h	; 086a
; 172: " un "
	defb 020h,075h,06eh,0a0h	; 086e
; 173: " en "
	defb 020h,065h,06eh,0a0h	; 0872
; 174: " hac"
	defb 020h,068h,061h,0e3h	; 0876
; 175: "leva"
	defb 06ch,065h,076h,0e1h	; 087a
; 176: " com"
	defb 020h,063h,06fh,0edh	; 087e
; 177: " la "
	defb 020h,06ch,061h,0a0h	; 0882
; 178: "ante"
	defb 061h,06eh,074h,0e5h	; 0886
; 179: "ada "
	defb 061h,064h,061h,0a0h	; 088a
; 180: "dado"
	defb 064h,061h,064h,0efh	; 088e
; 181: "    "
	defb 020h,020h,020h,0a0h	; 0892
; 182: "nto "
	defb 06eh,074h,06fh,0a0h	; 0896
; 183: ". De"
	defb 02eh,020h,044h,0e5h	; 089a
; 184: " se "
	defb 020h,073h,065h,0a0h	; 089e
; 185: "as "
	defb 061h,073h,0a0h	; 08a2
; 186: "es "
	defb 065h,073h,0a0h	; 08a5
; 187: " ca"
	defb 020h,063h,0e1h	; 08a8
; 188: "ien"
	defb 069h,065h,0eeh	; 08ab
; 189: "e a"
	defb 065h,020h,0e1h	; 08ae
; 190: "ra "
	defb 072h,061h,0a0h	; 08b1
; 191: "los"
	defb 06ch,06fh,0f3h	; 08b4
; 192: "o. "
	defb 06fh,02eh,0a0h	; 08b7
; 193: "ida"
	defb 069h,064h,0e1h	; 08ba
; 194: "lo "
	defb 06ch,06fh,0a0h	; 08bd
; 195: "nan"
	defb 06eh,061h,0eeh	; 08c0
; 196: "te "
	defb 074h,065h,0a0h	; 08c3
; 197: "No "
	defb 04eh,06fh,0a0h	; 08c6
; 198: "ndo"
	defb 06eh,064h,0efh	; 08c9
; 199: "sta"
	defb 073h,074h,0e1h	; 08cc
; 200: "El "
	defb 045h,06ch,0a0h	; 08cf
; 201: "art"
	defb 061h,072h,0f4h	; 08d2
; 202: " y "
	defb 020h,079h,0a0h	; 08d5
; 203: " el"
	defb 020h,065h,0ech	; 08d8
; 204: "eci"
	defb 065h,063h,0e9h	; 08db
; 205: "a "
	defb 061h,0a0h	; 08de
; 206: "es"
	defb 065h,0f3h	; 08e0
; 207: "ra"
	defb 072h,0e1h	; 08e2
; 208: "er"
	defb 065h,0f2h	; 08e4
; 209: "o "
	defb 06fh,0a0h	; 08e6
; 210: "os"
	defb 06fh,0f3h	; 08e8
; 211: "en"
	defb 065h,0eeh	; 08ea
; 212: "al"
	defb 061h,0ech	; 08ec
; 213: "as"
	defb 061h,0f3h	; 08ee
; 214: "a."
	defb 061h,0aeh	; 08f0
; 215: "ic"
	defb 069h,0e3h	; 08f2
; 216: "re"
	defb 072h,0e5h	; 08f4
; 217: "or"
	defb 06fh,0f2h	; 08f6
; 218: "ar"
	defb 061h,0f2h	; 08f8
; 219: "ab"
	defb 061h,0e2h	; 08fa
; 220: "n "
	defb 06eh,0a0h	; 08fc
; 221: "y "
	defb 079h,0a0h	; 08fe
; 222: "  "
	defb 020h,0a0h	; 0900
; 223: "e "
	defb 065h,0a0h	; 0902
; 224: "o."
	defb 06fh,0aeh	; 0904
; 225: "ad"
	defb 061h,0e4h	; 0906
; 226: "it"
	defb 069h,0f4h	; 0908
; 227: "ro"
	defb 072h,0efh	; 090a
; 228: "ue"
	defb 075h,0e5h	; 090c
; 229: ". "
	defb 02eh,0a0h	; 090e
; 230: "A "
	defb 041h,0a0h	; 0910
; 231: "de"
	defb 064h,0e5h	; 0912
; 232: " m"
	defb 020h,0edh	; 0914
; 233: "ll"
	defb 06ch,0ech	; 0916
; 234: "ha"
	defb 068h,0e1h	; 0918
; 235: "EN"
	defb 045h,0ceh	; 091a
; 236: "on"
	defb 06fh,0eeh	; 091c
; 237: "ur"
	defb 075h,0f2h	; 091e
; 238: ", "
	defb 02ch,0a0h	; 0920
; 239: "gu"
	defb 067h,0f5h	; 0922
; 240: "qu"
	defb 071h,0f5h	; 0924
; 241: "mp"
	defb 06dh,0f0h	; 0926
; 242: "ri"
	defb 072h,0e9h	; 0928
; 243: ": "
	defb 03ah,0a0h	; 092a
; 244: "ci"
	defb 063h,0e9h	; 092c
; 245: "to"
	defb 074h,0efh	; 092e
; 246: "ol"
	defb 06fh,0ech	; 0930
; 247: "s "
	defb 073h,0a0h	; 0932
; 248: "e."
	defb 065h,0aeh	; 0934
; 249: "ta"
	defb 074h,0e1h	; 0936
; 250: "AS"
	defb 041h,0d3h	; 0938
; 251: "ca"
	defb 063h,0e1h	; 093a
; 252: "st"
	defb 073h,0f4h	; 093c
; 253: "ot"
	defb 06fh,0f4h	; 093e
; 254: "ve"
	defb 076h,0e5h	; 0940
; 255: "in"
	defb 069h,0eeh	; 0942

; ===== LOS MENSAJES DEL SISTEMA: los textos, con los bits al reves =====
DATA_mensajes_del_sistema_0:
; sistema 0: ¡Este sitio apesta y está oscuro!
	defb 0eeh,0bah,08ch,08bh,09ah,0dfh,08ch,096h,08bh,096h,090h,0dfh,09eh,08fh,09ah,08ch	; 0944
	defb 08bh,09eh,0dfh,086h,0dfh,09ah,08ch,08bh,0eah,0dfh,090h,08ch,09ch,08ah,08dh,090h	; 0954
	defb 0deh,0f5h	; 0964
; sistema 1: Puedes ver 
	defb 0afh,08ah,09ah,09bh,09ah,08ch,0dfh,089h,09ah,08dh,0dfh,0f5h	; 0966
; sistema 2: 
	defb 0f5h	; 0972
; sistema 3: ir al 
	defb 096h,08dh,0dfh,09eh,093h,0dfh,0f5h	; 0973
; sistema 4: . 
	defb 0d1h,0dfh,0f5h	; 097a
; sistema 5: Vicente Misas 
	defb 0a9h,096h,09ch,09ah,091h,08bh,09ah,0dfh,0b2h,096h,08ch,09eh,08ch,0dfh,0f5h	; 097d
; sistema 6: Lo siento, no te entiendo. / 
	defb 0b3h,090h,0dfh,08ch,096h,09ah,091h,08bh,090h,0d3h,0dfh,091h,090h,0dfh,08bh,09ah	; 098c
	defb 0dfh,09ah,091h,08bh,096h,09ah,091h,09bh,090h,0d1h,0f2h,0f5h	; 099c
; sistema 7: No puedes 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,0f5h	; 09a8
; sistema 8: No puedes hacerlo. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,097h,09eh,09ch,09ah,08dh,093h	; 09b3
	defb 090h,0d1h,0f2h,0f5h	; 09c3
; sistema 9: Tienes 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,0f5h	; 09c7
; sistema 10: 
	defb 0f5h	; 09cf
; sistema 11: 
	defb 0f5h	; 09d0
; sistema 12: ¡Je, Je! Ya estás cabreado. / ¿Estás seguro?
	defb 0eeh,0b5h,09ah,0d3h,0dfh,0b5h,09ah,0deh,0dfh,0a6h,09eh,0dfh,09ah,08ch,08bh,0eah	; 09d1
	defb 08ch,0dfh,09ch,09eh,09dh,08dh,09ah,09eh,09bh,090h,0d1h,0f2h,0edh,0bah,08ch,08bh	; 09e1
	defb 0eah,08ch,0dfh,08ch,09ah,098h,08ah,08dh,090h,0c0h,0f5h	; 09f1
; sistema 13: / ¿Hace otra partidita?
	defb 0f2h,0edh,0b7h,09eh,09ch,09ah,0dfh,090h,08bh,08dh,09eh,0dfh,08fh,09eh,08dh,08bh	; 09fc
	defb 096h,09bh,096h,08bh,09eh,0c0h,0f5h	; 0a0c
; sistema 14: / 
	defb 0f2h,0f5h	; 0a13
; sistema 15: Vale. / 
	defb 0a9h,09eh,093h,09ah,0d1h,0f2h,0f5h	; 0a15
; sistema 16: 
	defb 0f5h	; 0a1c
; sistema 17: Has dado 
	defb 0b7h,09eh,08ch,0dfh,09bh,09eh,09bh,090h,0dfh,0f5h	; 0a1d
; sistema 18: orden
	defb 0dfh,090h,08dh,09bh,09ah,091h,0f5h	; 0a27
; sistema 19: es
	defb 09ah,08ch,0f5h	; 0a2e
; sistema 20: . / 
	defb 0d1h,0f2h,0f5h	; 0a31
; sistema 21: 
	defb 0f5h	; 0a34
; sistema 22: 
	defb 0f5h	; 0a35
; sistema 23: Estás en una depresión de 7 mts. El valle se estrecha hacia el Sur. 
	defb 0bah,08ch,08bh,0eah,08ch,0dfh,09ah,091h,0dfh,08ah,091h,09eh,0dfh,09bh,09ah,08fh	; 0a36
	defb 08dh,09ah,08ch,096h,0e7h,091h,0dfh,09bh,09ah,0dfh,0c8h,0dfh,092h,08bh,08ch,0d1h	; 0a46
	defb 0dfh,0bah,093h,0dfh,089h,09eh,093h,093h,09ah,0dfh,08ch,09ah,0dfh,09ah,08ch,08bh	; 0a56
	defb 08dh,09ah,09ch,097h,09eh,0dfh,097h,09eh,09ch,096h,09eh,0dfh,09ah,093h,0dfh,0ach	; 0a66
	defb 08ah,08dh,0d1h,0dfh,0f5h	; 0a76
; sistema 24: 
	defb 0f5h	; 0a7b
; sistema 25: Ya tenías _. / 
	defb 0a6h,09eh,0dfh,08bh,09ah,091h,0e8h,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0a7c
; sistema 26: ¡Aquí no hay de eso! / 
	defb 0eeh,0beh,08eh,08ah,0e8h,0dfh,091h,090h,0dfh,097h,09eh,086h,0dfh,09bh,09ah,0dfh	; 0a8a
	defb 09ah,08ch,090h,0deh,0f2h,0f5h	; 0a9a
; sistema 27: Ya no puedes llevar más trastos.  
	defb 0a6h,09eh,0dfh,091h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,093h,093h,09ah	; 0aa0
	defb 089h,09eh,08dh,0dfh,092h,0eah,08ch,0dfh,08bh,08dh,09eh,08ch,08bh,090h,08ch,0d1h	; 0ab0
	defb 0dfh,0dfh,0f5h	; 0ac0
; sistema 28: Pero... ¡Si no tienes eso! / 
	defb 0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,0eeh,0ach,096h,0dfh,091h,090h,0dfh,08bh	; 0ac3
	defb 096h,09ah,091h,09ah,08ch,0dfh,09ah,08ch,090h,0deh,0f2h,0f5h	; 0ad3
; sistema 29: 
	defb 0f5h	; 0adf
; sistema 30: S
	defb 0ach,0f5h	; 0ae0
; sistema 31: N
	defb 0b1h,0f5h	; 0ae2
; sistema 32: *Pulsa una tecla*
	defb 0d5h,0afh,08ah,093h,08ch,09eh,0dfh,08ah,091h,09eh,0dfh,08bh,09ah,09ch,093h,09eh	; 0ae4
	defb 0d5h,0f5h	; 0af4
; sistema 33: / > 
	defb 0f2h,0c1h,0dfh,0f5h	; 0af6
; sistema 34: 
	defb 0f5h	; 0afa
; sistema 35: / El tiempo pasa... ¡Y no vuelve! / 
	defb 0f2h,0bah,093h,0dfh,08bh,096h,09ah,092h,08fh,090h,0dfh,08fh,09eh,08ch,09eh,0d1h	; 0afb
	defb 0d1h,0d1h,0dfh,0eeh,0a6h,0dfh,091h,090h,0dfh,089h,08ah,09ah,093h,089h,09ah,0deh	; 0b0b
	defb 0f2h,0f5h	; 0b1b
; sistema 36: Has cogido _. / 
	defb 0b7h,09eh,08ch,0dfh,09ch,090h,098h,096h,09bh,090h,0dfh,0a0h,0d1h,0f2h,0f5h	; 0b1d
; sistema 37: 
	defb 0f5h	; 0b2c
; sistema 38: 
	defb 0f5h	; 0b2d
; sistema 39: Has dejado _. / 
	defb 0b7h,09eh,08ch,0dfh,09bh,09ah,095h,09eh,09bh,090h,0dfh,0a0h,0d1h,0f2h,0f5h	; 0b2e
; sistema 40: 
	defb 0f5h	; 0b3d
; sistema 41: 
	defb 0f5h	; 0b3e
; sistema 42: 
	defb 0f5h	; 0b3f
; sistema 43: 
	defb 0f5h	; 0b40
; sistema 44: 
	defb 0f5h	; 0b41
; sistema 45: 
	defb 0f5h	; 0b42
; sistema 46: , 
	defb 0d3h,0dfh,0f5h	; 0b43
; sistema 47: y 
	defb 0dfh,086h,0dfh,0f5h	; 0b46
; sistema 48: . / 
	defb 0d1h,0f2h,0f5h	; 0b4a
; sistema 49: No tienes _ / 
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,0a0h,0f2h,0f5h	; 0b4d
; sistema 50: 
	defb 0f5h	; 0b5a
; sistema 51: 
	defb 0f5h	; 0b5b
; sistema 52: 
	defb 0f5h	; 0b5c
; sistema 53: 
	defb 0f5h	; 0b5d
; sistema 54: C
	defb 0bch,0f5h	; 0b5e
; sistema 55: D
	defb 0bbh,0f5h	; 0b60
; sistema 56: Disco no preparado. Pulsa una tecla para repetir. / 
	defb 0bbh,096h,08ch,09ch,090h,0dfh,091h,090h,0dfh,08fh,08dh,09ah,08fh,09eh,08dh,09eh	; 0b62
	defb 09bh,090h,0d1h,0dfh,0afh,08ah,093h,08ch,09eh,0dfh,08ah,091h,09eh,0dfh,08bh,09ah	; 0b72
	defb 09ch,093h,09eh,0dfh,08fh,09eh,08dh,09eh,0dfh,08dh,09ah,08fh,09ah,08bh,096h,08dh	; 0b82
	defb 0d1h,0f2h,0f5h	; 0b92
; sistema 57: Error de entrada/salida. 
	defb 0bah,08dh,08dh,090h,08dh,0dfh,09bh,09ah,0dfh,09ah,091h,08bh,08dh,09eh,09bh,09eh	; 0b95
	defb 0d0h,08ch,09eh,093h,096h,09bh,09eh,0d1h,0dfh,0f5h	; 0ba5
; sistema 58: Disco lleno. 
	defb 0bbh,096h,08ch,09ch,090h,0dfh,093h,093h,09ah,091h,090h,0d1h,0dfh,0f5h	; 0baf
; sistema 59: Nombre erróneo. 
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09ah,08dh,08dh,0e7h,091h,09ah,090h,0d1h,0dfh	; 0bbd
	defb 0f5h	; 0bcd
; sistema 60: Nombre del fichero:
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09bh,09ah,093h,0dfh,099h,096h,09ch,097h,09ah	; 0bce
	defb 08dh,090h,0c5h,0f5h	; 0bde
; sistema 61: Prepara la cinta. / 
	defb 0afh,08dh,09ah,08fh,09eh,08dh,09eh,0dfh,093h,09eh,0dfh,09ch,096h,091h,08bh,09eh	; 0be2
	defb 0d1h,0f2h,0f5h	; 0bf2
; sistema 62: ¿Cinta o Disco? (C/D)
	defb 0edh,0bch,096h,091h,08bh,09eh,0dfh,090h,0dfh,0bbh,096h,08ch,09ch,090h,0c0h,0dfh	; 0bf5
	defb 0d7h,0bch,0d0h,0bbh,0d6h,0f5h	; 0c05

; ===== LOS MENSAJES DEL SISTEMA: donde esta cada texto =====
DATA_mensajes_del_sistema:
; donde empieza cada uno
	defw 00944h,00966h,00972h,00973h,0097ah,0097dh,0098ch,009a8h	; 0c0b
	defw 009b3h,009c7h,009cfh,009d0h,009d1h,009fch,00a13h,00a15h	; 0c1b
	defw 00a1ch,00a1dh,00a27h,00a2eh,00a31h,00a34h,00a35h,00a36h	; 0c2b
	defw 00a7bh,00a7ch,00a8ah,00aa0h,00ac3h,00adfh,00ae0h,00ae2h	; 0c3b
	defw 00ae4h,00af6h,00afah,00afbh,00b1dh,00b2ch,00b2dh,00b2eh	; 0c4b
	defw 00b3dh,00b3eh,00b3fh,00b40h,00b41h,00b42h,00b43h,00b46h	; 0c5b
	defw 00b4ah,00b4dh,00b5ah,00b5bh,00b5ch,00b5dh,00b5eh,00b60h	; 0c6b
	defw 00b62h,00b95h,00bafh,00bbdh,00bceh,00be2h,00bf5h	; 0c7b

; ===== LOS MENSAJES: los textos, con los bits al reves =====
DATA_mensajes_0:
; mensaje 0: 
	defb 0f5h	; 0c89
; mensaje 1: Te arrastras como una cucaracha por todo el suelo, 
	defb 0abh,09ah,0dfh,09eh,08dh,08dh,09eh,08ch,08bh,08dh,09eh,08ch,0dfh,09ch,090h,092h	; 0c8a
	defb 090h,0dfh,08ah,091h,09eh,0dfh,09ch,08ah,09ch,09eh,08dh,09eh,09ch,097h,09eh,0dfh	; 0c9a
	defb 08fh,090h,08dh,0dfh,08bh,090h,09bh,090h,0dfh,09ah,093h,0dfh,08ch,08ah,09ah,093h	; 0caa
	defb 090h,0d3h,0dfh,0f5h	; 0cba
; mensaje 2: Vale, linterna lista.
	defb 0a9h,09eh,093h,09ah,0d3h,0dfh,093h,096h,091h,08bh,09ah,08dh,091h,09eh,0dfh,093h	; 0cbe
	defb 096h,08ch,08bh,09eh,0d1h,0f5h	; 0cce
; mensaje 3: ¡Qué horror, el palizas otra vez! ¡Prefiero la muerte!
	defb 0eeh,0aeh,08ah,0e9h,0dfh,097h,090h,08dh,08dh,090h,08dh,0d3h,0dfh,09ah,093h,0dfh	; 0cd4
	defb 08fh,09eh,093h,096h,085h,09eh,08ch,0dfh,090h,08bh,08dh,09eh,0dfh,089h,09ah,085h	; 0ce4
	defb 0deh,0dfh,0eeh,0afh,08dh,09ah,099h,096h,09ah,08dh,090h,0dfh,093h,09eh,0dfh,092h	; 0cf4
	defb 08ah,09ah,08dh,08bh,09ah,0deh,0f5h	; 0d04
; mensaje 4: ¡Riquísima!
	defb 0eeh,0adh,096h,08eh,08ah,0e8h,08ch,096h,092h,09eh,0deh,0f5h	; 0d0b
; mensaje 5: Algo que has hecho te impide completar la aventura.
	defb 0beh,093h,098h,090h,0dfh,08eh,08ah,09ah,0dfh,097h,09eh,08ch,0dfh,097h,09ah,09ch	; 0d17
	defb 097h,090h,0dfh,08bh,09ah,0dfh,096h,092h,08fh,096h,09bh,09ah,0dfh,09ch,090h,092h	; 0d27
	defb 08fh,093h,09ah,08bh,09eh,08dh,0dfh,093h,09eh,0dfh,09eh,089h,09ah,091h,08bh,08ah	; 0d37
	defb 08dh,09eh,0d1h,0f5h	; 0d47
; mensaje 6: Chapoteas tocando gelatinosas babosidades 
	defb 0bch,097h,09eh,08fh,090h,08bh,09ah,09eh,08ch,0dfh,08bh,090h,09ch,09eh,091h,09bh	; 0d4b
	defb 090h,0dfh,098h,09ah,093h,09eh,08bh,096h,091h,090h,08ch,09eh,08ch,0dfh,09dh,09eh	; 0d5b
	defb 09dh,090h,08ch,096h,09bh,09eh,09bh,09ah,08ch,0dfh,0f5h	; 0d6b
; mensaje 7: pero de pronto descubres que hay ¡una moneda!
	defb 08fh,09ah,08dh,090h,0dfh,09bh,09ah,0dfh,08fh,08dh,090h,091h,08bh,090h,0dfh,09bh	; 0d76
	defb 09ah,08ch,09ch,08ah,09dh,08dh,09ah,08ch,0dfh,08eh,08ah,09ah,0dfh,097h,09eh,086h	; 0d86
	defb 0dfh,0eeh,08ah,091h,09eh,0dfh,092h,090h,091h,09ah,09bh,09eh,0deh,0f5h	; 0d96
; mensaje 8: ¡Busca luz!
	defb 0eeh,0bdh,08ah,08ch,09ch,09eh,0dfh,093h,08ah,085h,0deh,0f5h	; 0da4
; mensaje 9: ¡Deja objetos como pistas!
	defb 0eeh,0bbh,09ah,095h,09eh,0dfh,090h,09dh,095h,09ah,08bh,090h,08ch,0dfh,09ch,090h	; 0db0
	defb 092h,090h,0dfh,08fh,096h,08ch,08bh,09eh,08ch,0deh,0f5h	; 0dc0
; mensaje 10: ¿Qué necesita un candado?
	defb 0edh,0aeh,08ah,0e9h,0dfh,091h,09ah,09ch,09ah,08ch,096h,08bh,09eh,0dfh,08ah,091h	; 0dcb
	defb 0dfh,09ch,09eh,091h,09bh,09eh,09bh,090h,0c0h,0f5h	; 0ddb
; mensaje 11: Sé lógico y hazte un mapa.
	defb 0ach,0e9h,0dfh,093h,0e7h,098h,096h,09ch,090h,0dfh,086h,0dfh,097h,09eh,085h,08bh	; 0de5
	defb 09ah,0dfh,08ah,091h,0dfh,092h,09eh,08fh,09eh,0d1h,0f5h	; 0df5
; mensaje 12: ¡pero de monedas nada, listillo!
	defb 0eeh,08fh,09ah,08dh,090h,0dfh,09bh,09ah,0dfh,092h,090h,091h,09ah,09bh,09eh,08ch	; 0e00
	defb 0dfh,091h,09eh,09bh,09eh,0d3h,0dfh,093h,096h,08ch,08bh,096h,093h,093h,090h,0deh	; 0e10
	defb 0f5h	; 0e20
; mensaje 13: Pone: "{14}CUIDADO CON TUS OBJETOS{15}".
	defb 0afh,090h,091h,09ah,0c5h,0dfh,0ddh,0f1h,0bch,0aah,0b6h,0bbh,0beh,0bbh,0b0h,0dfh	; 0e21
	defb 0bch,0b0h,0b1h,0dfh,0abh,0aah,0ach,0dfh,0b0h,0bdh,0b5h,0bah,0abh,0b0h,0ach,0f0h	; 0e31
	defb 0ddh,0d1h,0f5h	; 0e41
; mensaje 14: ¡No ves nada especial!
	defb 0eeh,0b1h,090h,0dfh,089h,09ah,08ch,0dfh,091h,09eh,09bh,09eh,0dfh,09ah,08ch,08fh	; 0e44
	defb 09ah,09ch,096h,09eh,093h,0deh,0f5h	; 0e54
; mensaje 15: Está encendida.
	defb 0bah,08ch,08bh,0eah,0dfh,09ah,091h,09ch,09ah,091h,09bh,096h,09bh,09eh,0d1h,0f5h	; 0e5b
; mensaje 16: Está apagada.
	defb 0bah,08ch,08bh,0eah,0dfh,09eh,08fh,09eh,098h,09eh,09bh,09eh,0d1h,0f5h	; 0e6b
; mensaje 17: Esta antigua moneda perteneció a los Elfos.
	defb 0bah,08ch,08bh,09eh,0dfh,09eh,091h,08bh,096h,098h,08ah,09eh,0dfh,092h,090h,091h	; 0e79
	defb 09ah,09bh,09eh,0dfh,08fh,09ah,08dh,08bh,09ah,091h,09ah,09ch,096h,0e7h,0dfh,09eh	; 0e89
	defb 0dfh,093h,090h,08ch,0dfh,0bah,093h,099h,090h,08ch,0d1h,0f5h	; 0e99
; mensaje 18: ?
	defb 0c0h,0f5h	; 0ea5
; mensaje 19: Dejaría satisfecho hasta a un oso.
	defb 0bbh,09ah,095h,09eh,08dh,0e8h,09eh,0dfh,08ch,09eh,08bh,096h,08ch,099h,09ah,09ch	; 0ea7
	defb 097h,090h,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,09eh,0dfh,08ah,091h,0dfh,090h,08ch	; 0eb7
	defb 090h,0d1h,0f5h	; 0ec7
; mensaje 20: Es de vidrio y está vacía.
	defb 0bah,08ch,0dfh,09bh,09ah,0dfh,089h,096h,09bh,08dh,096h,090h,0dfh,086h,0dfh,09ah	; 0eca
	defb 08ch,08bh,0eah,0dfh,089h,09eh,09ch,0e8h,09eh,0d1h,0f5h	; 0eda
; mensaje 21: Lleva la insignia del Rey Elfo.
	defb 0b3h,093h,09ah,089h,09eh,0dfh,093h,09eh,0dfh,096h,091h,08ch,096h,098h,091h,096h	; 0ee5
	defb 09eh,0dfh,09bh,09ah,093h,0dfh,0adh,09ah,086h,0dfh,0bah,093h,099h,090h,0d1h,0f5h	; 0ef5
; mensaje 22: "{14}SEMPER LUX{15}" (No lo creas).
	defb 0ddh,0f1h,0ach,0bah,0b2h,0afh,0bah,0adh,0dfh,0b3h,0aah,0a7h,0f0h,0ddh,0dfh,0d7h	; 0f05
	defb 0b1h,090h,0dfh,093h,090h,0dfh,09ch,08dh,09ah,09eh,08ch,0d6h,0d1h,0f5h	; 0f15
; mensaje 23: Es una sólida construcción que antaño perteneció a los dueños del valle, hoy está abandonada.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,08ch,0e7h,093h,096h,09bh,09eh,0dfh,09ch,090h	; 0f23
	defb 091h,08ch,08bh,08dh,08ah,09ch,09ch,096h,0e7h,091h,0dfh,08eh,08ah,09ah,0dfh,09eh	; 0f33
	defb 091h,08bh,09eh,0e5h,090h,0dfh,08fh,09ah,08dh,08bh,09ah,091h,09ah,09ch,096h,0e7h	; 0f43
	defb 0dfh,09eh,0dfh,093h,090h,08ch,0dfh,09bh,08ah,09ah,0e5h,090h,08ch,0dfh,09bh,09ah	; 0f53
	defb 093h,0dfh,089h,09eh,093h,093h,09ah,0d3h,0dfh,097h,090h,086h,0dfh,09ah,08ch,08bh	; 0f63
	defb 0eah,0dfh,09eh,09dh,09eh,091h,09bh,090h,091h,09eh,09bh,09eh,0d1h,0f5h	; 0f73
; mensaje 24: ¡@ ha caido al suelo!
	defb 0eeh,0bfh,0dfh,097h,09eh,0dfh,09ch,09eh,096h,09bh,090h,0dfh,09eh,093h,0dfh,08ch	; 0f81
	defb 08ah,09ah,093h,090h,0deh,0f5h	; 0f91
; mensaje 25: ¡Asesino nanicida!
	defb 0eeh,0beh,08ch,09ah,08ch,096h,091h,090h,0dfh,091h,09eh,091h,096h,09ch,096h,09bh	; 0f97
	defb 09eh,0deh,0f5h	; 0fa7
; mensaje 26: No estás en clase de botánica.
	defb 0b1h,090h,0dfh,09ah,08ch,08bh,0eah,08ch,0dfh,09ah,091h,0dfh,09ch,093h,09eh,08ch	; 0faa
	defb 09ah,0dfh,09bh,09ah,0dfh,09dh,090h,08bh,0eah,091h,096h,09ch,09eh,0d1h,0f5h	; 0fba
; mensaje 27: Un bujero quecha humo y pedorreta.
	defb 0aah,091h,0dfh,09dh,08ah,095h,09ah,08dh,090h,0dfh,08eh,08ah,09ah,09ch,097h,09eh	; 0fc9
	defb 0dfh,097h,08ah,092h,090h,0dfh,086h,0dfh,08fh,09ah,09bh,090h,08dh,08dh,09ah,08bh	; 0fd9
	defb 09eh,0d1h,0f5h	; 0fe9
; mensaje 28: ¡No te pases!
	defb 0eeh,0b1h,090h,0dfh,08bh,09ah,0dfh,08fh,09eh,08ch,09ah,08ch,0deh,0f5h	; 0fec
; mensaje 29: La lava te reduce a cenizas.
	defb 0b3h,09eh,0dfh,093h,09eh,089h,09eh,0dfh,08bh,09ah,0dfh,08dh,09ah,09bh,08ah,09ch	; 0ffa
	defb 09ah,0dfh,09eh,0dfh,09ch,09ah,091h,096h,085h,09eh,08ch,0d1h,0f5h	; 100a
; mensaje 30: Tiene una fuerte reja.
	defb 0abh,096h,09ah,091h,09ah,0dfh,08ah,091h,09eh,0dfh,099h,08ah,09ah,08dh,08bh,09ah	; 1017
	defb 0dfh,08dh,09ah,095h,09eh,0d1h,0f5h	; 1027
; mensaje 31: Baja p'abajo.
	defb 0bdh,09eh,095h,09eh,0dfh,08fh,0d8h,09eh,09dh,09eh,095h,090h,0d1h,0f5h	; 102e
; mensaje 32: Sube p'arriba.
	defb 0ach,08ah,09dh,09ah,0dfh,08fh,0d8h,09eh,08dh,08dh,096h,09dh,09eh,0d1h,0f5h	; 103c
; mensaje 33: Es una construcción altísima y de un brillo metálico, pero de superficie tan resbaladiza que la hace inexpugnable.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,09ch,090h,091h,08ch,08bh,08dh,08ah,09ch,09ch	; 104b
	defb 096h,0e7h,091h,0dfh,09eh,093h,08bh,0e8h,08ch,096h,092h,09eh,0dfh,086h,0dfh,09bh	; 105b
	defb 09ah,0dfh,08ah,091h,0dfh,09dh,08dh,096h,093h,093h,090h,0dfh,092h,09ah,08bh,0eah	; 106b
	defb 093h,096h,09ch,090h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,09bh,09ah,0dfh,08ch,08ah	; 107b
	defb 08fh,09ah,08dh,099h,096h,09ch,096h,09ah,0dfh,08bh,09eh,091h,0dfh,08dh,09ah,08ch	; 108b
	defb 09dh,09eh,093h,09eh,09bh,096h,085h,09eh,0dfh,08eh,08ah,09ah,0dfh,093h,09eh,0dfh	; 109b
	defb 097h,09eh,09ch,09ah,0dfh,096h,091h,09ah,087h,08fh,08ah,098h,091h,09eh,09dh,093h	; 10ab
	defb 09ah,0d1h,0f5h	; 10bb
; mensaje 34: De hechura rústica y buena madera. Muy usada por los enanos del bosque.
	defb 0bbh,09ah,0dfh,097h,09ah,09ch,097h,08ah,08dh,09eh,0dfh,08dh,0e6h,08ch,08bh,096h	; 10be
	defb 09ch,09eh,0dfh,086h,0dfh,09dh,08ah,09ah,091h,09eh,0dfh,092h,09eh,09bh,09ah,08dh	; 10ce
	defb 09eh,0d1h,0dfh,0b2h,08ah,086h,0dfh,08ah,08ch,09eh,09bh,09eh,0dfh,08fh,090h,08dh	; 10de
	defb 0dfh,093h,090h,08ch,0dfh,09ah,091h,09eh,091h,090h,08ch,0dfh,09bh,09ah,093h,0dfh	; 10ee
	defb 09dh,090h,08ch,08eh,08ah,09ah,0d1h,0f5h	; 10fe
; mensaje 35: ...y te levantas para seguir jugando.
	defb 0d1h,0d1h,0d1h,086h,0dfh,08bh,09ah,0dfh,093h,09ah,089h,09eh,091h,08bh,09eh,08ch	; 1106
	defb 0dfh,08fh,09eh,08dh,09eh,0dfh,08ch,09ah,098h,08ah,096h,08dh,0dfh,095h,08ah,098h	; 1116
	defb 09eh,091h,09bh,090h,0d1h,0f5h	; 1126
; mensaje 36: ¡Tate pa la faena!
	defb 0eeh,0abh,09eh,08bh,09ah,0dfh,08fh,09eh,0dfh,093h,09eh,0dfh,099h,09eh,09ah,091h	; 112c
	defb 09eh,0deh,0f5h	; 113c
; mensaje 37: Son ranuras estrechas por las que se cuela el agua del rio.
	defb 0ach,090h,091h,0dfh,08dh,09eh,091h,08ah,08dh,09eh,08ch,0dfh,09ah,08ch,08bh,08dh	; 113f
	defb 09ah,09ch,097h,09eh,08ch,0dfh,08fh,090h,08dh,0dfh,093h,09eh,08ch,0dfh,08eh,08ah	; 114f
	defb 09ah,0dfh,08ch,09ah,0dfh,09ch,08ah,09ah,093h,09eh,0dfh,09ah,093h,0dfh,09eh,098h	; 115f
	defb 08ah,09eh,0dfh,09bh,09ah,093h,0dfh,08dh,096h,090h,0d1h,0f5h	; 116f
; mensaje 38: Es muy fuerte. Impide la entrada.
	defb 0bah,08ch,0dfh,092h,08ah,086h,0dfh,099h,08ah,09ah,08dh,08bh,09ah,0d1h,0dfh,0b6h	; 117b
	defb 092h,08fh,096h,09bh,09ah,0dfh,093h,09eh,0dfh,09ah,091h,08bh,08dh,09eh,09bh,09eh	; 118b
	defb 0d1h,0f5h	; 119b
; mensaje 39: Es la Gran Cascada del jefe de los enanos.
	defb 0bah,08ch,0dfh,093h,09eh,0dfh,0b8h,08dh,09eh,091h,0dfh,0bch,09eh,08ch,09ch,09eh	; 119d
	defb 09bh,09eh,0dfh,09bh,09ah,093h,0dfh,095h,09ah,099h,09ah,0dfh,09bh,09ah,0dfh,093h	; 11ad
	defb 090h,08ch,0dfh,09ah,091h,09eh,091h,090h,08ch,0d1h,0f5h	; 11bd
; mensaje 40: Flotas en forma de nube.
	defb 0b9h,093h,090h,08bh,09eh,08ch,0dfh,09ah,091h,0dfh,099h,090h,08dh,092h,09eh,0dfh	; 11c8
	defb 09bh,09ah,0dfh,091h,08ah,09dh,09ah,0d1h,0f5h	; 11d8
; mensaje 41: Con un gracioso saltito emprendes el vuelo.
	defb 0bch,090h,091h,0dfh,08ah,091h,0dfh,098h,08dh,09eh,09ch,096h,090h,08ch,090h,0dfh	; 11e1
	defb 08ch,09eh,093h,08bh,096h,08bh,090h,0dfh,09ah,092h,08fh,08dh,09ah,091h,09bh,09ah	; 11f1
	defb 08ch,0dfh,09ah,093h,0dfh,089h,08ah,09ah,093h,090h,0d1h,0f5h	; 1201
; mensaje 42: Tremendo batacazo en el fondo del abismo.
	defb 0abh,08dh,09ah,092h,09ah,091h,09bh,090h,0dfh,09dh,09eh,08bh,09eh,09ch,09eh,085h	; 120d
	defb 090h,0dfh,09ah,091h,0dfh,09ah,093h,0dfh,099h,090h,091h,09bh,090h,0dfh,09bh,09ah	; 121d
	defb 093h,0dfh,09eh,09dh,096h,08ch,092h,090h,0d1h,0f5h	; 122d
; mensaje 43: Pareces estar un poco muerto.
	defb 0afh,09eh,08dh,09ah,09ch,09ah,08ch,0dfh,09ah,08ch,08bh,09eh,08dh,0dfh,08ah,091h	; 1237
	defb 0dfh,08fh,090h,09ch,090h,0dfh,092h,08ah,09ah,08dh,08bh,090h,0d1h,0f5h	; 1247
; mensaje 44: Te rompes el hocico contra la raíz del árbol.
	defb 0abh,09ah,0dfh,08dh,090h,092h,08fh,09ah,08ch,0dfh,09ah,093h,0dfh,097h,090h,09ch	; 1255
	defb 096h,09ch,090h,0dfh,09ch,090h,091h,08bh,08dh,09eh,0dfh,093h,09eh,0dfh,08dh,09eh	; 1265
	defb 0e8h,085h,0dfh,09bh,09ah,093h,0dfh,0eah,08dh,09dh,090h,093h,0d1h,0f5h	; 1275
; mensaje 45: Te observa por unos instantes y esboza una sonrisa.
	defb 0abh,09ah,0dfh,090h,09dh,08ch,09ah,08dh,089h,09eh,0dfh,08fh,090h,08dh,0dfh,08ah	; 1283
	defb 091h,090h,08ch,0dfh,096h,091h,08ch,08bh,09eh,091h,08bh,09ah,08ch,0dfh,086h,0dfh	; 1293
	defb 09ah,08ch,09dh,090h,085h,09eh,0dfh,08ah,091h,09eh,0dfh,08ch,090h,091h,08dh,096h	; 12a3
	defb 08ch,09eh,0d1h,0f5h	; 12b3
; mensaje 46: / Ya te lo advertí...
	defb 0f2h,0a6h,09eh,0dfh,08bh,09ah,0dfh,093h,090h,0dfh,09eh,09bh,089h,09ah,08dh,08bh	; 12b7
	defb 0e8h,0d1h,0d1h,0d1h,0f5h	; 12c7
; mensaje 47: ¡¡¡{14}FELICIDADES{15}!!!
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0eeh,0eeh,0eeh,0f1h,0b9h,0bah,0b3h,0b6h,0bch,0b6h	; 12cc
	defb 0bbh,0beh,0bbh,0bah,0ach,0f0h,0deh,0deh,0deh,0f5h	; 12dc
; mensaje 48: CLAVE DE ACCESO: {14}TIMACUS{15}
	defb 0dfh,0dfh,0dfh,0bch,0b3h,0beh,0a9h,0bah,0dfh,0bbh,0bah,0dfh,0beh,0bch,0bch,0bah	; 12e6
	defb 0ach,0b0h,0c5h,0dfh,0f1h,0abh,0b6h,0b2h,0beh,0bch,0aah,0ach,0f0h,0f5h	; 12f6
; mensaje 49: CLAVE DE ACCESO: {14}WHALKIRA{15}
	defb 0dfh,0dfh,0dfh,0bch,0b3h,0beh,0a9h,0bah,0dfh,0bbh,0bah,0dfh,0beh,0bch,0bch,0bah	; 1304
	defb 0ach,0b0h,0c5h,0dfh,0f1h,0a8h,0b7h,0beh,0b3h,0b4h,0b6h,0adh,0beh,0f0h,0f5h	; 1314
; mensaje 50: CLAVE DE ACCESO: {14}BATRACCIO{15}
	defb 0dfh,0dfh,0dfh,0bch,0b3h,0beh,0a9h,0bah,0dfh,0bbh,0bah,0dfh,0beh,0bch,0bch,0bah	; 1323
	defb 0ach,0b0h,0c5h,0dfh,0f1h,0bdh,0beh,0abh,0adh,0beh,0bch,0bch,0b6h,0b0h,0f0h,0f5h	; 1333
; mensaje 51: CLAVE DE ACCESO: {14}GUACHARO{15}
	defb 0dfh,0dfh,0dfh,0bch,0b3h,0beh,0a9h,0bah,0dfh,0bbh,0bah,0dfh,0beh,0bch,0bch,0bah	; 1343
	defb 0ach,0b0h,0c5h,0dfh,0f1h,0b8h,0aah,0beh,0bch,0b7h,0beh,0adh,0b0h,0f0h,0f5h	; 1353
; mensaje 52: ¿No sabes leer? ¡Un enanito desaparece con lo dejado!
	defb 0edh,0b1h,090h,0dfh,08ch,09eh,09dh,09ah,08ch,0dfh,093h,09ah,09ah,08dh,0c0h,0dfh	; 1362
	defb 0eeh,0aah,091h,0dfh,09ah,091h,09eh,091h,096h,08bh,090h,0dfh,09bh,09ah,08ch,09eh	; 1372
	defb 08fh,09eh,08dh,09ah,09ch,09ah,0dfh,09ch,090h,091h,0dfh,093h,090h,0dfh,09bh,09ah	; 1382
	defb 095h,09eh,09bh,090h,0deh,0f5h	; 1392
; mensaje 53: Hay una fuerte reja metálica
	defb 0b7h,09eh,086h,0dfh,08ah,091h,09eh,0dfh,099h,08ah,09ah,08dh,08bh,09ah,0dfh,08dh	; 1398
	defb 09ah,095h,09eh,0dfh,092h,09ah,08bh,0eah,093h,096h,09ch,09eh,0f5h	; 13a8
; mensaje 54: . Detrás de ella se ve una misteriosa entrada a las profundidades.
	defb 0d1h,0dfh,0bbh,09ah,08bh,08dh,0eah,08ch,0dfh,09bh,09ah,0dfh,09ah,093h,093h,09eh	; 13b5
	defb 0dfh,08ch,09ah,0dfh,089h,09ah,0dfh,08ah,091h,09eh,0dfh,092h,096h,08ch,08bh,09ah	; 13c5
	defb 08dh,096h,090h,08ch,09eh,0dfh,09ah,091h,08bh,08dh,09eh,09bh,09eh,0dfh,09eh,0dfh	; 13d5
	defb 093h,09eh,08ch,0dfh,08fh,08dh,090h,099h,08ah,091h,09bh,096h,09bh,09eh,09bh,09ah	; 13e5
	defb 08ch,0d1h,0f5h	; 13f5
; mensaje 55: cerrada con un candado
	defb 0dfh,09ch,09ah,08dh,08dh,09eh,09bh,09eh,0dfh,09ch,090h,091h,0dfh,08ah,091h,0dfh	; 13f8
	defb 09ch,09eh,091h,09bh,09eh,09bh,090h,0f5h	; 1408
; mensaje 56: con un candado abierto
	defb 0dfh,09ch,090h,091h,0dfh,08ah,091h,0dfh,09ch,09eh,091h,09bh,09eh,09bh,090h,0dfh	; 1410
	defb 09eh,09dh,096h,09ah,08dh,08bh,090h,0f5h	; 1420
; mensaje 57: Tienes ante tí la entrada a La Gran Caverna.
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,09eh,091h,08bh,09ah,0dfh,08bh,0e8h,0dfh,093h	; 1428
	defb 09eh,0dfh,09ah,091h,08bh,08dh,09eh,09bh,09eh,0dfh,09eh,0dfh,0b3h,09eh,0dfh,0b8h	; 1438
	defb 08dh,09eh,091h,0dfh,0bch,09eh,089h,09ah,08dh,091h,09eh,0d1h,0f5h	; 1448
; mensaje 58: Al quitarlo... ¡desaparece de tus manos!
	defb 0beh,093h,0dfh,08eh,08ah,096h,08bh,09eh,08dh,093h,090h,0d1h,0d1h,0d1h,0dfh,0eeh	; 1455
	defb 09bh,09ah,08ch,09eh,08fh,09eh,08dh,09ah,09ch,09ah,0dfh,09bh,09ah,0dfh,08bh,08ah	; 1465
	defb 08ch,0dfh,092h,09eh,091h,090h,08ch,0deh,0f5h	; 1475
; mensaje 59: "¡Largo de aquí!"
	defb 0ddh,0eeh,0b3h,09eh,08dh,098h,090h,0dfh,09bh,09ah,0dfh,09eh,08eh,08ah,0e8h,0deh	; 147e
	defb 0ddh,0f5h	; 148e
; mensaje 60: junto a un enano que rabia de amargura.
	defb 0dfh,095h,08ah,091h,08bh,090h,0dfh,09eh,0dfh,08ah,091h,0dfh,09ah,091h,09eh,091h	; 1490
	defb 090h,0dfh,08eh,08ah,09ah,0dfh,08dh,09eh,09dh,096h,09eh,0dfh,09bh,09ah,0dfh,09eh	; 14a0
	defb 092h,09eh,08dh,098h,08ah,08dh,09eh,0d1h,0f5h	; 14b0
; mensaje 61: Don Enano se calza y agradecido te deja una linterna.
	defb 0bbh,090h,091h,0dfh,0bah,091h,09eh,091h,090h,0dfh,08ch,09ah,0dfh,09ch,09eh,093h	; 14b9
	defb 085h,09eh,0dfh,086h,0dfh,09eh,098h,08dh,09eh,09bh,09ah,09ch,096h,09bh,090h,0dfh	; 14c9
	defb 08bh,09ah,0dfh,09bh,09ah,095h,09eh,0dfh,08ah,091h,09eh,0dfh,093h,096h,091h,08bh	; 14d9
	defb 09ah,08dh,091h,09eh,0d1h,0f5h	; 14e9
; mensaje 62: Oyes un débil llanto y con dificultad ves una figura traslúcida.
	defb 0b0h,086h,09ah,08ch,0dfh,08ah,091h,0dfh,09bh,0e9h,09dh,096h,093h,0dfh,093h,093h	; 14ef
	defb 09eh,091h,08bh,090h,0dfh,086h,0dfh,09ch,090h,091h,0dfh,09bh,096h,099h,096h,09ch	; 14ff
	defb 08ah,093h,08bh,09eh,09bh,0dfh,089h,09ah,08ch,0dfh,08ah,091h,09eh,0dfh,099h,096h	; 150f
	defb 098h,08ah,08dh,09eh,0dfh,08bh,08dh,09eh,08ch,093h,0e6h,09ch,096h,09bh,09eh,0d1h	; 151f
	defb 0f5h	; 152f
; mensaje 63: Es un elfo que llora acurrucado junto a un árbol.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,09ah,093h,099h,090h,0dfh,08eh,08ah,09ah,0dfh,093h	; 1530
	defb 093h,090h,08dh,09eh,0dfh,09eh,09ch,08ah,08dh,08dh,08ah,09ch,09eh,09bh,090h,0dfh	; 1540
	defb 095h,08ah,091h,08bh,090h,0dfh,09eh,0dfh,08ah,091h,0dfh,0eah,08dh,09dh,090h,093h	; 1550
	defb 0d1h,0f5h	; 1560
; mensaje 64: No hay suficiente luz.
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,08ch,08ah,099h,096h,09ch,096h,09ah,091h,08bh	; 1562
	defb 09ah,0dfh,093h,08ah,085h,0d1h,0f5h	; 1572
; mensaje 65: Y desesperado Don Enano se lanza al volcán. ¡Descanse en paz!
	defb 0a6h,0dfh,09bh,09ah,08ch,09ah,08ch,08fh,09ah,08dh,09eh,09bh,090h,0dfh,0bbh,090h	; 1579
	defb 091h,0dfh,0bah,091h,09eh,091h,090h,0dfh,08ch,09ah,0dfh,093h,09eh,091h,085h,09eh	; 1589
	defb 0dfh,09eh,093h,0dfh,089h,090h,093h,09ch,0eah,091h,0d1h,0dfh,0eeh,0bbh,09ah,08ch	; 1599
	defb 09ch,09eh,091h,08ch,09ah,0dfh,09ah,091h,0dfh,08fh,09eh,085h,0deh,0f5h	; 15a9
; mensaje 66: "¡No quiero!"
	defb 0ddh,0eeh,0b1h,090h,0dfh,08eh,08ah,096h,09ah,08dh,090h,0deh,0ddh,0f5h	; 15b7
; mensaje 67: / "¡Mi casa!"
	defb 0f2h,0ddh,0eeh,0b2h,096h,0dfh,09ch,09eh,08ch,09eh,0deh,0ddh,0f5h	; 15c5
; mensaje 68: "No es aquí."
	defb 0ddh,0b1h,090h,0dfh,09ah,08ch,0dfh,09eh,08eh,08ah,0e8h,0d1h,0ddh,0f5h	; 15d2
; mensaje 69: "Mi agradecimiento está sobre la mesa." / Y penetra en las profundidades.
	defb 0ddh,0b2h,096h,0dfh,09eh,098h,08dh,09eh,09bh,09ah,09ch,096h,092h,096h,09ah,091h	; 15e0
	defb 08bh,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,093h,09eh	; 15f0
	defb 0dfh,092h,09ah,08ch,09eh,0d1h,0ddh,0f2h,0a6h,0dfh,08fh,09ah,091h,09ah,08bh,08dh	; 1600
	defb 09eh,0dfh,09ah,091h,0dfh,093h,09eh,08ch,0dfh,08fh,08dh,090h,099h,08ah,091h,09bh	; 1610
	defb 096h,09bh,09eh,09bh,09ah,08ch,0d1h,0f5h	; 1620
; mensaje 70: Muy ofendido Elfito se las pira llorando.
	defb 0b2h,08ah,086h,0dfh,090h,099h,09ah,091h,09bh,096h,09bh,090h,0dfh,0bah,093h,099h	; 1628
	defb 096h,08bh,090h,0dfh,08ch,09ah,0dfh,093h,09eh,08ch,0dfh,08fh,096h,08dh,09eh,0dfh	; 1638
	defb 093h,093h,090h,08dh,09eh,091h,09bh,090h,0d1h,0f5h	; 1648
; mensaje 71: El sol hace brillar algo en una rama.
	defb 0dfh,0bah,093h,0dfh,08ch,090h,093h,0dfh,097h,09eh,09ch,09ah,0dfh,09dh,08dh,096h	; 1652
	defb 093h,093h,09eh,08dh,0dfh,09eh,093h,098h,090h,0dfh,09ah,091h,0dfh,08ah,091h,09eh	; 1662
	defb 0dfh,08dh,09eh,092h,09eh,0d1h,0f5h	; 1672
; mensaje 72: ¡Parece una llave!
	defb 0eeh,0afh,09eh,08dh,09ah,09ch,09ah,0dfh,08ah,091h,09eh,0dfh,093h,093h,09eh,089h	; 1679
	defb 09ah,0deh,0f5h	; 1689
; mensaje 73: Para entrar y sobrevivir en las profundidades necesitas más cosas.
	defb 0afh,09eh,08dh,09eh,0dfh,09ah,091h,08bh,08dh,09eh,08dh,0dfh,086h,0dfh,08ch,090h	; 168c
	defb 09dh,08dh,09ah,089h,096h,089h,096h,08dh,0dfh,09ah,091h,0dfh,093h,09eh,08ch,0dfh	; 169c
	defb 08fh,08dh,090h,099h,08ah,091h,09bh,096h,09bh,09eh,09bh,09ah,08ch,0dfh,091h,09ah	; 16ac
	defb 09ch,09ah,08ch,096h,08bh,09eh,08ch,0dfh,092h,0eah,08ch,0dfh,09ch,090h,08ch,09eh	; 16bc
	defb 08ch,0d1h,0f5h	; 16cc
; mensaje 74: "Mi nombre es Elfito."
	defb 0ddh,0b2h,096h,0dfh,091h,090h,092h,09dh,08dh,09ah,0dfh,09ah,08ch,0dfh,0bah,093h	; 16cf
	defb 099h,096h,08bh,090h,0d1h,0ddh,0f5h	; 16df
; mensaje 75: "En la Gran Caverna."
	defb 0ddh,0bah,091h,0dfh,093h,09eh,0dfh,0b8h,08dh,09eh,091h,0dfh,0bch,09eh,089h,09ah	; 16e6
	defb 08dh,091h,09eh,0d1h,0ddh,0f5h	; 16f6
; mensaje 76: "Cuando encuentre mi casa."
	defb 0ddh,0bch,08ah,09eh,091h,09bh,090h,0dfh,09ah,091h,09ch,08ah,09ah,091h,08bh,08dh	; 16fc
	defb 09ah,0dfh,092h,096h,0dfh,09ch,09eh,08ch,09eh,0d1h,0ddh,0f5h	; 170c
; mensaje 77: {14}AVENTURA ORIGINAL I{15}
	defb 0f1h,0beh,0a9h,0bah,0b1h,0abh,0aah,0adh,0beh,0dfh,0b0h,0adh,0b6h,0b8h,0b6h,0b1h	; 1718
	defb 0beh,0b3h,0dfh,0b6h,0f0h,0f5h	; 1728
; mensaje 78: {14}LA BUSQUEDA{15}
	defb 0f1h,0b3h,0beh,0dfh,0bdh,0aah,0ach,0aeh,0aah,0bah,0bbh,0beh,0f0h,0f5h	; 172e
; mensaje 79: Como los del circo. Parece tener muy mala uva. Para comunicarte, "háblale".
	defb 0bch,090h,092h,090h,0dfh,093h,090h,08ch,0dfh,09bh,09ah,093h,0dfh,09ch,096h,08dh	; 173c
	defb 09ch,090h,0d1h,0dfh,0afh,09eh,08dh,09ah,09ch,09ah,0dfh,08bh,09ah,091h,09ah,08dh	; 174c
	defb 0dfh,092h,08ah,086h,0dfh,092h,09eh,093h,09eh,0dfh,08ah,089h,09eh,0d1h,0dfh,0afh	; 175c
	defb 09eh,08dh,09eh,0dfh,09ch,090h,092h,08ah,091h,096h,09ch,09eh,08dh,08bh,09ah,0d3h	; 176c
	defb 0dfh,0ddh,097h,0eah,09dh,093h,09eh,093h,09ah,0ddh,0d1h,0f5h	; 177c
; mensaje 80: "Don Enano"
	defb 0ddh,0bbh,090h,091h,0dfh,0bah,091h,09eh,091h,090h,0ddh,0f5h	; 1788
; mensaje 81: "¡Quiero ser más alto!"
	defb 0ddh,0eeh,0aeh,08ah,096h,09ah,08dh,090h,0dfh,08ch,09ah,08dh,0dfh,092h,0eah,08ch	; 1794
	defb 0dfh,09eh,093h,08bh,090h,0deh,0ddh,0f5h	; 17a4
; mensaje 82: Cabreadísimo te ataca.
	defb 0bch,09eh,09dh,08dh,09ah,09eh,09bh,0e8h,08ch,096h,092h,090h,0dfh,08bh,09ah,0dfh	; 17ac
	defb 09eh,08bh,09eh,09ch,09eh,0d1h,0f5h	; 17bc
; mensaje 83: Luchais en el borde... 
	defb 0b3h,08ah,09ch,097h,09eh,096h,08ch,0dfh,09ah,091h,0dfh,09ah,093h,0dfh,09dh,090h	; 17c3
	defb 08dh,09bh,09ah,0d1h,0d1h,0d1h,0dfh,0f5h	; 17d3
; mensaje 84: ¡y los dos al abismo!
	defb 0eeh,086h,0dfh,093h,090h,08ch,0dfh,09bh,090h,08ch,0dfh,09eh,093h,0dfh,09eh,09dh	; 17db
	defb 096h,08ch,092h,090h,0deh,0f5h	; 17eb
; mensaje 85: Gráficos:
	defb 0b8h,08dh,0eah,099h,096h,09ch,090h,08ch,0c5h,0f5h	; 17f1
; mensaje 86: Programación:
	defb 0afh,08dh,090h,098h,08dh,09eh,092h,09eh,09ch,096h,0e7h,091h,0c5h,0f5h	; 17fb
; mensaje 87: Andrés  Samudio
	defb 0beh,091h,09bh,08dh,0e9h,08ch,0dfh,0dfh,0ach,09eh,092h,08ah,09bh,096h,090h,0f5h	; 1809
; mensaje 88: Dirección:
	defb 0bbh,096h,08dh,09ah,09ch,09ch,096h,0e7h,091h,0c5h,0f5h	; 1819
; mensaje 89: Manuel González
	defb 0b2h,09eh,091h,08ah,09ah,093h,0dfh,0b8h,090h,091h,085h,0eah,093h,09ah,085h,0f5h	; 1824
; mensaje 90: 
	defb 0f5h	; 1834
; mensaje 91: 
	defb 0f5h	; 1835
; mensaje 92: Carlos
	defb 0bch,09eh,08dh,093h,090h,08ch,0f5h	; 1836
; mensaje 93: Marqués
	defb 0b2h,09eh,08dh,08eh,08ah,0e9h,08ch,0f5h	; 183d
; mensaje 94: (c) 1989 Aventuras AD 
	defb 0d7h,09ch,0d6h,0dfh,0ceh,0c6h,0c7h,0c6h,0dfh,0beh,089h,09ah,091h,08bh,08ah,08dh	; 1845
	defb 09eh,08ch,0dfh,0beh,0bbh,0dfh,0f5h	; 1855
; mensaje 95: Esta parte del bosque es muy densa, los árboles te impiden orientarte bien y son todos muy parecidos. Vagas por entre la maleza buscando tu
; rumbo pero pronto te das cuenta de que estás algo despistadillo.
	defb 0bah,08ch,08bh,09eh,0dfh,08fh,09eh,08dh,08bh,09ah,0dfh,09bh,09ah,093h,0dfh,09dh	; 185c
	defb 090h,08ch,08eh,08ah,09ah,0dfh,09ah,08ch,0dfh,092h,08ah,086h,0dfh,09bh,09ah,091h	; 186c
	defb 08ch,09eh,0d3h,0dfh,093h,090h,08ch,0dfh,0eah,08dh,09dh,090h,093h,09ah,08ch,0dfh	; 187c
	defb 08bh,09ah,0dfh,096h,092h,08fh,096h,09bh,09ah,091h,0dfh,090h,08dh,096h,09ah,091h	; 188c
	defb 08bh,09eh,08dh,08bh,09ah,0dfh,09dh,096h,09ah,091h,0dfh,086h,0dfh,08ch,090h,091h	; 189c
	defb 0dfh,08bh,090h,09bh,090h,08ch,0dfh,092h,08ah,086h,0dfh,08fh,09eh,08dh,09ah,09ch	; 18ac
	defb 096h,09bh,090h,08ch,0d1h,0dfh,0a9h,09eh,098h,09eh,08ch,0dfh,08fh,090h,08dh,0dfh	; 18bc
	defb 09ah,091h,08bh,08dh,09ah,0dfh,093h,09eh,0dfh,092h,09eh,093h,09ah,085h,09eh,0dfh	; 18cc
	defb 09dh,08ah,08ch,09ch,09eh,091h,09bh,090h,0dfh,08bh,08ah,0dfh,08dh,08ah,092h,09dh	; 18dc
	defb 090h,0dfh,08fh,09ah,08dh,090h,0dfh,08fh,08dh,090h,091h,08bh,090h,0dfh,08bh,09ah	; 18ec
	defb 0dfh,09bh,09eh,08ch,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh,09bh,09ah,0dfh,08eh	; 18fc
	defb 08ah,09ah,0dfh,09ah,08ch,08bh,0eah,08ch,0dfh,09eh,093h,098h,090h,0dfh,09bh,09ah	; 190c
	defb 08ch,08fh,096h,08ch,08bh,09eh,09bh,096h,093h,093h,090h,0d1h,0f5h	; 191c
; mensaje 96: ¡Ya no tiene solución!
	defb 0eeh,0a6h,09eh,0dfh,091h,090h,0dfh,08bh,096h,09ah,091h,09ah,0dfh,08ch,090h,093h	; 1929
	defb 08ah,09ch,096h,0e7h,091h,0deh,0f5h	; 1939
; mensaje 97: "¿Qué dices?"
	defb 0ddh,0edh,0aeh,08ah,0e9h,0dfh,09bh,096h,09ch,09ah,08ch,0c0h,0ddh,0f5h	; 1940
; mensaje 98: 
	defb 0f5h	; 194e
; mensaje 99: /  /            ******** /  / VAS EN BUSCA DE LA GRAN CAVERNA /  /    ORIGEN DE LEYENDAS SOBRE /  /  FABULOSAS RIQUEZAS E INMENSOS /  /      
; PELIGROS /  /       ¿MITO O REALIDAD? /  /         ¿TIENE MAGIA? /  / LA RESPUESTA DEPENDE DE TU VALOR /  /             SUERTE /  /          
; ** / 
	defb 0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0d5h,0d5h,0d5h	; 194f
	defb 0d5h,0d5h,0d5h,0d5h,0d5h,0f2h,0f2h,0a9h,0beh,0ach,0dfh,0bah,0b1h,0dfh,0bdh,0aah	; 195f
	defb 0ach,0bch,0beh,0dfh,0bbh,0bah,0dfh,0b3h,0beh,0dfh,0b8h,0adh,0beh,0b1h,0dfh,0bch	; 196f
	defb 0beh,0a9h,0bah,0adh,0b1h,0beh,0f2h,0f2h,0dfh,0dfh,0dfh,0b0h,0adh,0b6h,0b8h,0bah	; 197f
	defb 0b1h,0dfh,0bbh,0bah,0dfh,0b3h,0bah,0a6h,0bah,0b1h,0bbh,0beh,0ach,0dfh,0ach,0b0h	; 198f
	defb 0bdh,0adh,0bah,0f2h,0f2h,0dfh,0b9h,0beh,0bdh,0aah,0b3h,0b0h,0ach,0beh,0ach,0dfh	; 199f
	defb 0adh,0b6h,0aeh,0aah,0bah,0a5h,0beh,0ach,0dfh,0bah,0dfh,0b6h,0b1h,0b2h,0bah,0b1h	; 19af
	defb 0ach,0b0h,0ach,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 19bf
	defb 0afh,0bah,0b3h,0b6h,0b8h,0adh,0b0h,0ach,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 19cf
	defb 0edh,0b2h,0b6h,0abh,0b0h,0dfh,0b0h,0dfh,0adh,0bah,0beh,0b3h,0b6h,0bbh,0beh,0bbh	; 19df
	defb 0c0h,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0edh,0abh,0b6h,0bah,0b1h	; 19ef
	defb 0bah,0dfh,0b2h,0beh,0b8h,0b6h,0beh,0c0h,0f2h,0f2h,0b3h,0beh,0dfh,0adh,0bah,0ach	; 19ff
	defb 0afh,0aah,0bah,0ach,0abh,0beh,0dfh,0bbh,0bah,0afh,0bah,0b1h,0bbh,0bah,0dfh,0bbh	; 1a0f
	defb 0bah,0dfh,0abh,0aah,0dfh,0a9h,0beh,0b3h,0b0h,0adh,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh	; 1a1f
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0ach,0aah,0bah,0adh,0abh,0bah,0f2h,0f2h	; 1a2f
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0d5h,0d5h	; 1a3f
	defb 0f2h,0f5h	; 1a4f
; mensaje 100: No tienes nada.
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,091h,09eh,09bh,09eh,0d1h,0f5h	; 1a51
; mensaje 101: No hay ninguna salida
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,096h,091h,098h,08ah,091h,09eh,0dfh,08ch	; 1a61
	defb 09eh,093h,096h,09bh,09eh,0f5h	; 1a71
; mensaje 102: Sur
	defb 0ach,08ah,08dh,0f5h	; 1a77
; mensaje 103: Este
	defb 0bah,08ch,08bh,09ah,0f5h	; 1a7b
; mensaje 104: Oeste
	defb 0b0h,09ah,08ch,08bh,09ah,0f5h	; 1a80
; mensaje 105: Noreste
	defb 0b1h,090h,08dh,09ah,08ch,08bh,09ah,0f5h	; 1a86
; mensaje 106: Noroeste
	defb 0b1h,090h,08dh,090h,09ah,08ch,08bh,09ah,0f5h	; 1a8e
; mensaje 107: Sureste
	defb 0ach,08ah,08dh,09ah,08ch,08bh,09ah,0f5h	; 1a97
; mensaje 108: Suroeste
	defb 0ach,08ah,08dh,090h,09ah,08ch,08bh,09ah,0f5h	; 1a9f
; mensaje 109: Subir
	defb 0ach,08ah,09dh,096h,08dh,0f5h	; 1aa8
; mensaje 110: Bajar
	defb 0bdh,09eh,095h,09eh,08dh,0f5h	; 1aae
; mensaje 111: Entrar
	defb 0bah,091h,08bh,08dh,09eh,08dh,0f5h	; 1ab4
; mensaje 112: Salir
	defb 0ach,09eh,093h,096h,08dh,0f5h	; 1abb
; mensaje 113: Norte
	defb 0b1h,090h,08dh,08bh,09ah,0f5h	; 1ac1
; mensaje 114: Las salidas posibles son 
	defb 0b3h,09eh,08ch,0dfh,08ch,09eh,093h,096h,09bh,09eh,08ch,0dfh,08fh,090h,08ch,096h	; 1ac7
	defb 09dh,093h,09ah,08ch,0dfh,08ch,090h,091h,0dfh,0f5h	; 1ad7
; mensaje 115: .
	defb 0d1h,0f5h	; 1ae1
; mensaje 116: , 
	defb 0d3h,0dfh,0f5h	; 1ae3
; mensaje 117: y 
	defb 0dfh,086h,0dfh,0f5h	; 1ae6
; mensaje 118: La única salida es 
	defb 0b3h,09eh,0dfh,0e6h,091h,096h,09ch,09eh,0dfh,08ch,09eh,093h,096h,09bh,09eh,0dfh	; 1aea
	defb 09ah,08ch,0dfh,0f5h	; 1afa
; mensaje 119: No llevas todos los objetos que necesitas, por lo tanto la magia de La Gran Caverna te impide el paso.
	defb 0b1h,090h,0dfh,093h,093h,09ah,089h,09eh,08ch,0dfh,08bh,090h,09bh,090h,08ch,0dfh	; 1afe
	defb 093h,090h,08ch,0dfh,090h,09dh,095h,09ah,08bh,090h,08ch,0dfh,08eh,08ah,09ah,0dfh	; 1b0e
	defb 091h,09ah,09ch,09ah,08ch,096h,08bh,09eh,08ch,0d3h,0dfh,08fh,090h,08dh,0dfh,093h	; 1b1e
	defb 090h,0dfh,08bh,09eh,091h,08bh,090h,0dfh,093h,09eh,0dfh,092h,09eh,098h,096h,09eh	; 1b2e
	defb 0dfh,09bh,09ah,0dfh,0b3h,09eh,0dfh,0b8h,08dh,09eh,091h,0dfh,0bch,09eh,089h,09ah	; 1b3e
	defb 08dh,091h,09eh,0dfh,08bh,09ah,0dfh,096h,092h,08fh,096h,09bh,09ah,0dfh,09ah,093h	; 1b4e
	defb 0dfh,08fh,09eh,08ch,090h,0d1h,0f5h	; 1b5e
; mensaje 120: Pues ya lo sabes.
	defb 0afh,08ah,09ah,08ch,0dfh,086h,09eh,0dfh,093h,090h,0dfh,08ch,09eh,09dh,09ah,08ch	; 1b65
	defb 0d1h,0f5h	; 1b75
; mensaje 121: Dicen que las aguas de éste rio tienen la mágica propiedad de hacer crecer semillas muy viejas.
	defb 0bbh,096h,09ch,09ah,091h,0dfh,08eh,08ah,09ah,0dfh,093h,09eh,08ch,0dfh,09eh,098h	; 1b77
	defb 08ah,09eh,08ch,0dfh,09bh,09ah,0dfh,0e9h,08ch,08bh,09ah,0dfh,08dh,096h,090h,0dfh	; 1b87
	defb 08bh,096h,09ah,091h,09ah,091h,0dfh,093h,09eh,0dfh,092h,0eah,098h,096h,09ch,09eh	; 1b97
	defb 0dfh,08fh,08dh,090h,08fh,096h,09ah,09bh,09eh,09bh,0dfh,09bh,09ah,0dfh,097h,09eh	; 1ba7
	defb 09ch,09ah,08dh,0dfh,09ch,08dh,09ah,09ch,09ah,08dh,0dfh,08ch,09ah,092h,096h,093h	; 1bb7
	defb 093h,09eh,08ch,0dfh,092h,08ah,086h,0dfh,089h,096h,09ah,095h,09eh,08ch,0d1h,0f5h	; 1bc7
; mensaje 122: La boca del pozo está muy oscura.
	defb 0b3h,09eh,0dfh,09dh,090h,09ch,09eh,0dfh,09bh,09ah,093h,0dfh,08fh,090h,085h,090h	; 1bd7
	defb 0dfh,09ah,08ch,08bh,0eah,0dfh,092h,08ah,086h,0dfh,090h,08ch,09ch,08ah,08dh,09eh	; 1be7
	defb 0d1h,0f5h	; 1bf7
; mensaje 123: La entrada es pequeña, pero lo suficiente para que pases por ella y penetres a un Mundo Mágico.
	defb 0b3h,09eh,0dfh,09ah,091h,08bh,08dh,09eh,09bh,09eh,0dfh,09ah,08ch,0dfh,08fh,09ah	; 1bf9
	defb 08eh,08ah,09ah,0e5h,09eh,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,093h,090h,0dfh,08ch	; 1c09
	defb 08ah,099h,096h,09ch,096h,09ah,091h,08bh,09ah,0dfh,08fh,09eh,08dh,09eh,0dfh,08eh	; 1c19
	defb 08ah,09ah,0dfh,08fh,09eh,08ch,09ah,08ch,0dfh,08fh,090h,08dh,0dfh,09ah,093h,093h	; 1c29
	defb 09eh,0dfh,086h,0dfh,08fh,09ah,091h,09ah,08bh,08dh,09ah,08ch,0dfh,09eh,0dfh,08ah	; 1c39
	defb 091h,0dfh,0b2h,08ah,091h,09bh,090h,0dfh,0b2h,0eah,098h,096h,09ch,090h,0d1h,0f5h	; 1c49
; mensaje 124: La tienes llena de agua fresca y fertilizante.
	defb 0b3h,09eh,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,093h,093h,09ah,091h,09eh,0dfh	; 1c59
	defb 09bh,09ah,0dfh,09eh,098h,08ah,09eh,0dfh,099h,08dh,09ah,08ch,09ch,09eh,0dfh,086h	; 1c69
	defb 0dfh,099h,09ah,08dh,08bh,096h,093h,096h,085h,09eh,091h,08bh,09ah,0d1h,0f5h	; 1c79
; mensaje 125: El enano está muy cabreado para finuras y con malos modales intenta deshacerse de tí.
	defb 0bah,093h,0dfh,09ah,091h,09eh,091h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,092h,08ah	; 1c88
	defb 086h,0dfh,09ch,09eh,09dh,08dh,09ah,09eh,09bh,090h,0dfh,08fh,09eh,08dh,09eh,0dfh	; 1c98
	defb 099h,096h,091h,08ah,08dh,09eh,08ch,0dfh,086h,0dfh,09ch,090h,091h,0dfh,092h,09eh	; 1ca8
	defb 093h,090h,08ch,0dfh,092h,090h,09bh,09eh,093h,09ah,08ch,0dfh,096h,091h,08bh,09ah	; 1cb8
	defb 091h,08bh,09eh,0dfh,09bh,09ah,08ch,097h,09eh,09ch,09ah,08dh,08ch,09ah,0dfh,09bh	; 1cc8
	defb 09ah,0dfh,08bh,0e8h,0d1h,0f5h	; 1cd8
; mensaje 126: Por su posición y solidez proporciona una fácil subida.
	defb 0afh,090h,08dh,0dfh,08ch,08ah,0dfh,08fh,090h,08ch,096h,09ch,096h,0e7h,091h,0dfh	; 1cde
	defb 086h,0dfh,08ch,090h,093h,096h,09bh,09ah,085h,0dfh,08fh,08dh,090h,08fh,090h,08dh	; 1cee
	defb 09ch,096h,090h,091h,09eh,0dfh,08ah,091h,09eh,0dfh,099h,0eah,09ch,096h,093h,0dfh	; 1cfe
	defb 08ch,08ah,09dh,096h,09bh,09eh,0d1h,0f5h	; 1d0e
; mensaje 127: La llave está demasiado lejos.
	defb 0b3h,09eh,0dfh,093h,093h,09eh,089h,09ah,0dfh,09ah,08ch,08bh,0eah,0dfh,09bh,09ah	; 1d16
	defb 092h,09eh,08ch,096h,09eh,09bh,090h,0dfh,093h,09ah,095h,090h,08ch,0d1h,0f5h	; 1d26
; mensaje 128: ¡El enano ha caido al volcán!
	defb 0eeh,0bah,093h,0dfh,09ah,091h,09eh,091h,090h,0dfh,097h,09eh,0dfh,09ch,09eh,096h	; 1d35
	defb 09bh,090h,0dfh,09eh,093h,0dfh,089h,090h,093h,09ch,0eah,091h,0deh,0f5h	; 1d45
; mensaje 129: Si en vez de escuchar tanto, teclearas más, oirías: "Clik, Clak, Clok".
	defb 0ach,096h,0dfh,09ah,091h,0dfh,089h,09ah,085h,0dfh,09bh,09ah,0dfh,09ah,08ch,09ch	; 1d53
	defb 08ah,09ch,097h,09eh,08dh,0dfh,08bh,09eh,091h,08bh,090h,0d3h,0dfh,08bh,09ah,09ch	; 1d63
	defb 093h,09ah,09eh,08dh,09eh,08ch,0dfh,092h,0eah,08ch,0d3h,0dfh,090h,096h,08dh,0e8h	; 1d73
	defb 09eh,08ch,0c5h,0dfh,0ddh,0bch,093h,096h,094h,0d3h,0dfh,0bch,093h,09eh,094h,0d3h	; 1d83
	defb 0dfh,0bch,093h,090h,094h,0ddh,0d1h,0f5h	; 1d93
; mensaje 130: Oyes el susurro del viento, el canto de los pájaros y el murmullo del agua.
	defb 0b0h,086h,09ah,08ch,0dfh,09ah,093h,0dfh,08ch,08ah,08ch,08ah,08dh,08dh,090h,0dfh	; 1d9b
	defb 09bh,09ah,093h,0dfh,089h,096h,09ah,091h,08bh,090h,0d3h,0dfh,09ah,093h,0dfh,09ch	; 1dab
	defb 09eh,091h,08bh,090h,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,08fh,0eah,095h,09eh	; 1dbb
	defb 08dh,090h,08ch,0dfh,086h,0dfh,09ah,093h,0dfh,092h,08ah,08dh,092h,08ah,093h,093h	; 1dcb
	defb 090h,0dfh,09bh,09ah,093h,0dfh,09eh,098h,08ah,09eh,0d1h,0f5h	; 1ddb
; mensaje 131: Es una sólida y bella construcción.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,08ch,0e7h,093h,096h,09bh,09eh,0dfh,086h,0dfh	; 1de7
	defb 09dh,09ah,093h,093h,09eh,0dfh,09ch,090h,091h,08ch,08bh,08dh,08ah,09ch,09ch,096h	; 1df7
	defb 0e7h,091h,0d1h,0f5h	; 1e07
; mensaje 132: No estás suficientemente cerca.
	defb 0b1h,090h,0dfh,09ah,08ch,08bh,0eah,08ch,0dfh,08ch,08ah,099h,096h,09ch,096h,09ah	; 1e0b
	defb 091h,08bh,09ah,092h,09ah,091h,08bh,09ah,0dfh,09ch,09ah,08dh,09ch,09eh,0d1h,0f5h	; 1e1b
; mensaje 133: Estas botas tienen un tacón muy alto, pero no son de tu número.
	defb 0bah,08ch,08bh,09eh,08ch,0dfh,09dh,090h,08bh,09eh,08ch,0dfh,08bh,096h,09ah,091h	; 1e2b
	defb 09ah,091h,0dfh,08ah,091h,0dfh,08bh,09eh,09ch,0e7h,091h,0dfh,092h,08ah,086h,0dfh	; 1e3b
	defb 09eh,093h,08bh,090h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,091h,090h,0dfh,08ch,090h	; 1e4b
	defb 091h,0dfh,09bh,09ah,0dfh,08bh,08ah,0dfh,091h,0e6h,092h,09ah,08dh,090h,0d1h,0f5h	; 1e5b
; mensaje 134: Elfito da saltos de alegría.
	defb 0bah,093h,099h,096h,08bh,090h,0dfh,09bh,09eh,0dfh,08ch,09eh,093h,08bh,090h,08ch	; 1e6b
	defb 0dfh,09bh,09ah,0dfh,09eh,093h,09ah,098h,08dh,0e8h,09eh,0d1h,0f5h	; 1e7b
; mensaje 135: Las botas son pequeñas para tus pies.
	defb 0b3h,09eh,08ch,0dfh,09dh,090h,08bh,09eh,08ch,0dfh,08ch,090h,091h,0dfh,08fh,09ah	; 1e88
	defb 08eh,08ah,09ah,0e5h,09eh,08ch,0dfh,08fh,09eh,08dh,09eh,0dfh,08bh,08ah,08ch,0dfh	; 1e98
	defb 08fh,096h,09ah,08ch,0d1h,0f5h	; 1ea8
; mensaje 136: No tiene pilas.
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,0dfh,08fh,096h,093h,09eh,08ch,0d1h,0f5h	; 1eae
; mensaje 137: Te dice "¡Hola tú!"
	defb 0abh,09ah,0dfh,09bh,096h,09ch,09ah,0dfh,0ddh,0eeh,0b7h,090h,093h,09eh,0dfh,08bh	; 1ebe
	defb 0e6h,0deh,0ddh,0f5h	; 1ece
; mensaje 138: La rama se mueve y se mueve.
	defb 0b3h,09eh,0dfh,08dh,09eh,092h,09eh,0dfh,08ch,09ah,0dfh,092h,08ah,09ah,089h,09ah	; 1ed2
	defb 0dfh,086h,0dfh,08ch,09ah,0dfh,092h,08ah,09ah,089h,09ah,0d1h,0f5h	; 1ee2
; mensaje 139: Tambien participaron: Eva Samitier, Juan Darder, Juanjo Muñoz y Tim Gilberts (some bugs).
	defb 0abh,09eh,092h,09dh,096h,09ah,091h,0dfh,08fh,09eh,08dh,08bh,096h,09ch,096h,08fh	; 1eef
	defb 09eh,08dh,090h,091h,0c5h,0dfh,0bah,089h,09eh,0dfh,0ach,09eh,092h,096h,08bh,096h	; 1eff
	defb 09ah,08dh,0d3h,0dfh,0b5h,08ah,09eh,091h,0dfh,0bbh,09eh,08dh,09bh,09ah,08dh,0d3h	; 1f0f
	defb 0dfh,0b5h,08ah,09eh,091h,095h,090h,0dfh,0b2h,08ah,0e5h,090h,085h,0dfh,086h,0dfh	; 1f1f
	defb 0abh,096h,092h,0dfh,0b8h,096h,093h,09dh,09ah,08dh,08bh,08ch,0dfh,0d7h,08ch,090h	; 1f2f
	defb 092h,09ah,0dfh,09dh,08ah,098h,08ch,0d6h,0d1h,0f5h	; 1f3f

; ===== LOS MENSAJES: donde esta cada texto =====
DATA_mensajes:
; donde empieza cada uno
	defw 00c89h,00c8ah,00cbeh,00cd4h,00d0bh,00d17h,00d4bh,00d76h	; 1f49
	defw 00da4h,00db0h,00dcbh,00de5h,00e00h,00e21h,00e44h,00e5bh	; 1f59
	defw 00e6bh,00e79h,00ea5h,00ea7h,00ecah,00ee5h,00f05h,00f23h	; 1f69
	defw 00f81h,00f97h,00faah,00fc9h,00fech,00ffah,01017h,0102eh	; 1f79
	defw 0103ch,0104bh,010beh,01106h,0112ch,0113fh,0117bh,0119dh	; 1f89
	defw 011c8h,011e1h,0120dh,01237h,01255h,01283h,012b7h,012cch	; 1f99
	defw 012e6h,01304h,01323h,01343h,01362h,01398h,013b5h,013f8h	; 1fa9
	defw 01410h,01428h,01455h,0147eh,01490h,014b9h,014efh,01530h	; 1fb9
	defw 01562h,01579h,015b7h,015c5h,015d2h,015e0h,01628h,01652h	; 1fc9
	defw 01679h,0168ch,016cfh,016e6h,016fch,01718h,0172eh,0173ch	; 1fd9
	defw 01788h,01794h,017ach,017c3h,017dbh,017f1h,017fbh,01809h	; 1fe9
	defw 01819h,01824h,01834h,01835h,01836h,0183dh,01845h,0185ch	; 1ff9
	defw 01929h,01940h,0194eh,0194fh,01a51h,01a61h,01a77h,01a7bh	; 2009
	defw 01a80h,01a86h,01a8eh,01a97h,01a9fh,01aa8h,01aaeh,01ab4h	; 2019
	defw 01abbh,01ac1h,01ac7h,01ae1h,01ae3h,01ae6h,01aeah,01afeh	; 2029
	defw 01b65h,01b77h,01bd7h,01bf9h,01c59h,01c88h,01cdeh,01d16h	; 2039
	defw 01d35h,01d53h,01d9bh,01de7h,01e0bh,01e2bh,01e6bh,01e88h	; 2049
	defw 01eaeh,01ebeh,01ed2h,01eefh	; 2059

; ===== LOS OBJETOS: los textos, con los bits al reves =====
DATA_nombres_de_objetos_0:
; objeto 0: Una linterna encendida{14}01{15}
	defb 0aah,091h,09eh,0dfh,093h,096h,091h,08bh,09ah,08dh,091h,09eh,0dfh,09ah,091h,09ch	; 2061
	defb 09ah,091h,09bh,096h,09bh,09eh,0f1h,080h,0cfh,0ceh,0f0h,0f5h	; 2071
; objeto 1: Una moneda{14}23{15}
	defb 0aah,091h,09eh,0dfh,092h,090h,091h,09ah,09bh,09eh,0f1h,080h,0cdh,0cch,0f0h,0f5h	; 207d
; objeto 2: Una linterna{14}01{15}
	defb 0aah,091h,09eh,0dfh,093h,096h,091h,08bh,09ah,08dh,091h,09eh,0f1h,080h,0cfh,0ceh	; 208d
	defb 0f0h,0f5h	; 209d
; objeto 3: Una tortilla{14}?/{15}
	defb 0aah,091h,09eh,0dfh,08bh,090h,08dh,08bh,096h,093h,093h,09eh,0f1h,080h,0c0h,0d0h	; 209f
	defb 0f0h,0f5h	; 20af
; objeto 4: Una botella{14}&'{15}
	defb 0aah,091h,09eh,0dfh,09dh,090h,08bh,09ah,093h,093h,09eh,0f1h,080h,0d9h,0d8h,0f0h	; 20b1
	defb 0f5h	; 20c1
; objeto 5: Una botella con agua{14}*+{15}
	defb 0aah,091h,09eh,0dfh,09dh,090h,08bh,09ah,093h,093h,09eh,0dfh,09ch,090h,091h,0dfh	; 20c2
	defb 09eh,098h,08ah,09eh,0f1h,080h,0d5h,0d4h,0f0h,0f5h	; 20d2
; objeto 6: Una llave{14},-{15}
	defb 0aah,091h,09eh,0dfh,093h,093h,09eh,089h,09ah,0f1h,080h,0d3h,0d2h,0f0h,0f5h	; 20dc
; objeto 7: Una pila eléctrica{14}45{15}
	defb 0aah,091h,09eh,0dfh,08fh,096h,093h,09eh,0dfh,09ah,093h,0e9h,09ch,08bh,08dh,096h	; 20eb
	defb 09ch,09eh,0f1h,080h,0cbh,0cah,0f0h,0f5h	; 20fb
; objeto 8: Una pareja de botas{14}67{15}
	defb 0aah,091h,09eh,0dfh,08fh,09eh,08dh,09ah,095h,09eh,0dfh,09bh,09ah,0dfh,09dh,090h	; 2103
	defb 08bh,09eh,08ch,0f1h,080h,0c9h,0c8h,0f0h,0f5h	; 2113

; ===== LOS OBJETOS: donde esta cada texto =====
DATA_nombres_de_objetos:
; donde empieza cada uno
	defw 02061h,0207dh,0208dh,0209fh,020b1h,020c2h,020dch,020ebh	; 211c
	defw 02103h	; 212c

; ===== LAS LOCALIDADES: los textos, con los bits al reves =====
DATA_localidades_0:
; localidad 0: 
	defb 0f5h	; 212e
; localidad 1: 
	defb 0f5h	; 212f
; localidad 2: 
	defb 0f5h	; 2130
; localidad 3: Estás justo en la frontera entre las tierras áridas del Norte y la zona húmeda y boscosa del Sur. Muy cerca hacia el Este hay una cabaña de
; ladrillos rodeada por un frondoso bosque. Un rio poco caudaloso fluye hacia el Sur.
	defb 0bah,07ah,095h,08ah,08ch,00ah,052h,093h,032h,099h,01ch,091h,08bh,09ah,041h,02ch	; 2131
	defb 08bh,027h,0dfh,093h,046h,08bh,096h,02fh,08dh,046h,0eah,08dh,03eh,08ch,07dh,059h	; 2141
	defb 0dfh,086h,04eh,085h,013h,032h,097h,0e6h,092h,09ah,09bh,09eh,035h,09dh,02dh,09ch	; 2151
	defb 02dh,09eh,07dh,0ach,012h,01ah,0b2h,08ah,022h,09ch,02fh,004h,051h,096h,076h,074h	; 2161
	defb 015h,086h,07eh,09ch,024h,09eh,0e5h,079h,093h,01eh,00dh,093h,040h,0dfh,01ch,018h	; 2171
	defb 01eh,09eh,063h,08ah,023h,099h,01ch,039h,08ch,02eh,07bh,09ah,01ah,0aah,023h,00dh	; 2181
	defb 02eh,08fh,090h,09ch,090h,044h,08ah,09bh,09eh,040h,02eh,099h,093h,08ah,086h,09ah	; 2191
	defb 051h,096h,076h,0ach,012h,0d1h,0f5h	; 21a1
; localidad 4: En campo abierto, rodeado por escasa vegetación. Un camino va hacia la cabaña y hacia el Este te llega una peste a azufre.
	defb 0bah,091h,044h,00eh,02eh,024h,096h,02fh,00ah,011h,01ch,018h,01eh,090h,063h,031h	; 21a8
	defb 09ch,02ah,032h,001h,098h,09ah,006h,00bh,0e7h,091h,01ah,0aah,091h,044h,092h,000h	; 21b8
	defb 02eh,089h,09eh,051h,096h,060h,09ch,024h,09eh,0e5h,032h,086h,051h,096h,076h,074h	; 21c8
	defb 03bh,016h,09ah,098h,09eh,07eh,08fh,031h,08bh,042h,0dfh,09eh,085h,08ah,099h,027h	; 21d8
	defb 0d1h,0f5h	; 21e8
; localidad 5: Esta es una zona muy árida donde solo crecen malezas espinosas. La fragancia azufrada ya empieza a molestar.
	defb 0bah,038h,0dfh,031h,07eh,085h,013h,032h,092h,08ah,022h,0eah,08dh,03eh,0dfh,09bh	; 21ea
	defb 013h,09bh,020h,08ch,090h,03dh,09ch,027h,09ch,02ch,017h,02bh,09ah,085h,046h,031h	; 21fa
	defb 08fh,000h,02dh,02ah,01ah,0b3h,032h,099h,030h,098h,09eh,091h,00bh,032h,09eh,085h	; 220a
	defb 08ah,099h,08dh,04ch,086h,032h,09ah,00eh,096h,09ah,085h,032h,032h,092h,009h,09ah	; 221a
	defb 038h,08dh,0d1h,0f5h	; 222a
; localidad 6: Estás en un terreno tapizado de lava vomitada por el activo volcán norteño. Hacia el Sur hay una colinita que se eleva suavemente.
	defb 0bah,07ah,02ch,053h,08bh,02fh,08dh,02ch,02eh,006h,08fh,096h,085h,01eh,062h,093h	; 222e
	defb 09eh,089h,032h,089h,090h,092h,01dh,01eh,09eh,063h,09ah,093h,0dfh,09eh,09ch,08bh	; 223e
	defb 096h,089h,02eh,077h,023h,091h,026h,08bh,09ah,0e5h,03fh,0b7h,09eh,00bh,076h,0ach	; 224e
	defb 012h,0dfh,015h,086h,07eh,09ch,009h,000h,01dh,09eh,07ch,08ch,020h,09ah,050h,0dfh	; 225e
	defb 08ch,08ah,09eh,001h,092h,02ch,08bh,007h,0f5h	; 226e
; localidad 7: En éste lugar el paisaje es alucinante, lleno de rocas erosionadas y partidas, mudos testigos de anteriores erupciones producidas por el
; furioso volcán del Norte.
	defb 0bah,023h,0e9h,08ch,03bh,093h,08ah,098h,025h,034h,0dfh,08fh,09eh,096h,08ch,09eh	; 2277
	defb 095h,020h,045h,02bh,08ah,00bh,091h,04dh,011h,016h,02ch,062h,01ch,09ch,046h,02fh	; 2287
	defb 02dh,096h,013h,01eh,046h,022h,08fh,036h,03eh,08ch,0d3h,017h,08ah,09bh,02dh,0dfh	; 2297
	defb 08bh,031h,08bh,096h,098h,02dh,056h,04dh,00dh,026h,045h,02fh,08ah,08fh,00bh,013h	; 22a7
	defb 045h,08fh,01ch,09bh,08ah,09ch,03eh,08ch,063h,09ah,093h,0dfh,099h,012h,096h,02dh	; 22b7
	defb 02eh,077h,091h,07dh,059h,0d1h,0f5h	; 22c7
; localidad 8: Desde la colina contemplas el fiero espectáculo de fuego, humo y cenizas producido por el volcán. Hacia el Oeste, a lo lejos, y rodeada de
; denso bosque, se ve una casita. Una senda parte hacia el Este, y al Sur queda el bosque, tras el cual ves una extraña torre en espiral
; rodeada de nubes.
	defb 0bbh,031h,09bh,05eh,09ch,009h,000h,032h,09ch,013h,08bh,09ah,00eh,093h,046h,09ah	; 22ce
	defb 093h,0dfh,099h,096h,02fh,02eh,031h,08fh,09ah,09ch,08bh,0eah,09ch,08ah,093h,062h	; 22de
	defb 099h,01bh,098h,090h,011h,097h,08ah,092h,090h,035h,09ch,02ch,096h,085h,046h,08fh	; 22ee
	defb 01ch,09bh,08ah,00bh,09bh,090h,063h,09ah,093h,0dfh,077h,091h,01ah,0b7h,09eh,00bh	; 22fe
	defb 076h,0b0h,031h,08bh,09ah,011h,032h,03dh,093h,09ah,095h,02dh,0d3h,035h,01ch,018h	; 230e
	defb 01eh,079h,09bh,02ch,08ch,02eh,07bh,09ah,0d3h,047h,001h,07eh,09ch,02ah,01dh,029h	; 231e
	defb 0dfh,0aah,091h,032h,08ch,02ch,09bh,032h,08fh,036h,09ah,051h,096h,076h,0bah,003h	; 232e
	defb 09ah,011h,086h,057h,0ach,012h,0dfh,08eh,01bh,09bh,076h,07bh,09ah,011h,08bh,08dh	; 233e
	defb 046h,09ah,093h,0dfh,09ch,08ah,02bh,0dfh,089h,031h,07eh,09ah,087h,08bh,030h,0e5h	; 234e
	defb 032h,08bh,026h,027h,052h,031h,08fh,096h,030h,093h,0dfh,01ch,018h,01eh,079h,091h	; 235e
	defb 08ah,09dh,031h,0d1h,0f5h	; 236e
; localidad 9: ¡Cuidado! Estás al borde del precipicio donde antaño se suicidaban los enanos celosos. Aquí terminan (aparte de las pasiones desenfrenadas)
; tanto la senda del Oeste como el camino del Norte.
	defb 0eeh,0bch,08ah,096h,04bh,0deh,0dfh,0bah,07ah,02bh,0dfh,09dh,026h,018h,07dh,08fh	; 2373
	defb 08dh,033h,08fh,028h,096h,02eh,09bh,013h,09bh,042h,091h,006h,0e5h,071h,08ch,08ah	; 2383
	defb 028h,03eh,09dh,09eh,023h,040h,0dfh,09ah,03ch,02dh,0dfh,09ch,09ah,040h,02dh,01ah	; 2393
	defb 0beh,00fh,0e8h,0dfh,08bh,02fh,092h,096h,03ch,0dfh,0d7h,09eh,08fh,036h,09ah,056h	; 23a3
	defb 061h,02ah,096h,013h,045h,09bh,031h,02ch,099h,08dh,02ch,01eh,02ah,0d6h,0dfh,006h	; 23b3
	defb 091h,08bh,067h,08ch,02ch,09bh,09eh,07dh,0b0h,031h,08bh,09ah,04fh,090h,034h,044h	; 23c3
	defb 092h,000h,090h,07dh,059h,0d1h,0f5h	; 23d3
; localidad 10: Estás en una habitación bastante guarra. Las paredes desconchadas y el suelo roto indican que hace tiempo fué abandonada. Ves la oscura boca
; de un pozo por la que baja una herrumbrosa escalera.
	defb 0bah,07ah,02ch,07eh,097h,024h,01dh,09eh,00bh,0e7h,023h,09dh,02ah,08bh,04dh,0dfh	; 23da
	defb 010h,025h,030h,01ah,0b3h,046h,08fh,09eh,027h,09bh,045h,09bh,031h,09ch,013h,09ch	; 23ea
	defb 097h,01eh,046h,086h,034h,065h,02eh,01ch,08bh,02eh,000h,09bh,028h,09eh,091h,07ch	; 23fa
	defb 015h,09ch,020h,08bh,096h,09ah,00eh,02eh,099h,08ah,0e9h,0dfh,024h,09eh,039h,091h	; 240a
	defb 01eh,029h,0dfh,0a9h,09ah,069h,02dh,09ch,08ah,041h,09dh,090h,09ch,079h,08ah,023h	; 241a
	defb 08fh,090h,085h,090h,063h,093h,09eh,07ch,09dh,09eh,095h,09eh,07eh,097h,02fh,08dh	; 242a
	defb 08ah,092h,09dh,08dh,02dh,032h,031h,09ch,02bh,09ah,030h,0d1h,0f5h	; 243a
; localidad 11: ¡Puaf! El fondo del pozo está casi seco (por suerte para tí, curiosón). Sólo quedan algunos charcos malolientes de agua estancada. La
; estrechez de las mohosas paredes y el enorme silencio que reina hacen que tengas por única compañía el latido desbocado de tu corazón.
	defb 0eeh,0afh,08ah,09eh,099h,0deh,0dfh,037h,099h,090h,039h,07dh,08fh,090h,085h,090h	; 2447
	defb 054h,0eah,044h,08ch,096h,0dfh,08ch,09ah,09ch,02eh,0d7h,08fh,026h,0dfh,08ch,064h	; 2457
	defb 0dfh,08fh,09eh,041h,08bh,0e8h,011h,09ch,012h,096h,02dh,0e7h,091h,0d6h,01ah,0ach	; 2467
	defb 0e7h,03dh,08eh,01bh,09bh,09eh,023h,02bh,010h,091h,02dh,0dfh,09ch,097h,025h,09ch	; 2477
	defb 02dh,017h,02bh,009h,043h,08bh,031h,056h,09eh,010h,09eh,054h,09eh,091h,09ch,01eh	; 2487
	defb 029h,0dfh,0b3h,09eh,054h,027h,09ch,097h,09ah,085h,056h,093h,046h,092h,090h,097h	; 2497
	defb 02dh,046h,08fh,09eh,027h,09bh,045h,086h,034h,0dfh,02ch,026h,092h,020h,08ch,096h	; 24a7
	defb 093h,02ch,00bh,090h,07ch,027h,000h,09eh,051h,02ch,07ch,08bh,02ch,098h,02ah,063h	; 24b7
	defb 0e6h,091h,028h,09eh,04fh,08fh,09eh,0e5h,0e8h,076h,093h,09eh,08bh,096h,09bh,02eh	; 24c7
	defb 09bh,031h,09dh,090h,09ch,01eh,062h,08bh,08ah,0dfh,09ch,090h,030h,085h,0e7h,091h	; 24d7
	defb 0d1h,0f5h	; 24e7
; localidad 12: El calor que se desprende de la burbujeante lava es asfixiante. Un enorme penacho de cenizas se desprende flotando perezosamente del ardiente
; magma, dejando una peste cosa mala. Imprudentemente estás haciendo el payaso en el peligroso borde del volcán
	defb 0bah,093h,044h,093h,026h,07ch,08ch,020h,09bh,031h,08fh,08dh,02ch,09bh,020h,09bh	; 24e9
	defb 05eh,09dh,012h,09dh,08ah,095h,09ah,04dh,0dfh,093h,09eh,089h,032h,045h,02ah,099h	; 24f9
	defb 096h,087h,096h,04dh,01ah,0aah,023h,02ch,026h,092h,020h,08fh,02ch,09eh,09ch,097h	; 2509
	defb 062h,09ch,02ch,096h,085h,02ah,047h,09bh,031h,08fh,08dh,02ch,09bh,020h,099h,093h	; 2519
	defb 090h,006h,039h,0dfh,08fh,02fh,09ah,085h,02dh,09eh,092h,02ch,08bh,09ah,07dh,025h	; 2529
	defb 09bh,096h,06ah,092h,09eh,098h,092h,09eh,011h,018h,095h,09eh,039h,07eh,08fh,031h	; 2539
	defb 03bh,09ch,02dh,032h,092h,02bh,029h,0dfh,0b6h,00eh,08dh,08ah,09bh,02ch,08bh,09ah	; 2549
	defb 092h,06ah,09ah,07ah,015h,09ch,043h,09bh,090h,034h,0dfh,08fh,09eh,086h,02ah,02eh	; 2559
	defb 09ah,078h,08fh,09ah,093h,096h,098h,08dh,02dh,02eh,09dh,026h,018h,07dh,077h,091h	; 2569
	defb 0f5h	; 2579
; localidad 13: 
	defb 0f5h	; 257a
; localidad 14: 
	defb 0f5h	; 257b
; localidad 15: 
	defb 0f5h	; 257c
; localidad 16: Te encuentras en lo profundo del bosque rodeado por densa vegetación y junto a un enorme árbol con desgajadas ramas que llegan al suelo.
	defb 0abh,020h,02ch,09ch,08ah,075h,08ch,052h,03dh,08fh,05bh,09bh,090h,07dh,07bh,020h	; 257d
	defb 01ch,018h,01eh,090h,063h,09bh,02ch,08ch,032h,001h,098h,09ah,006h,00bh,0e7h,091h	; 258d
	defb 035h,095h,08ah,049h,06fh,02ch,026h,092h,020h,06dh,06bh,09bh,031h,098h,09eh,095h	; 259d
	defb 01eh,046h,030h,092h,02ah,07ch,016h,09ah,098h,09eh,023h,02bh,065h,01fh,0f5h	; 25ad
; localidad 17: Ya estás sentado entre las ramas del enorme árbol. Tienes una espléndida vista de toda la región. Al Norte queda el fardón volcán. Rodeada de
; bosque está la casita. Hacia el Oeste un profundo valle se extiende de norte a sur. En la lejanía, al Sur se yergue la misteriosa espiral. Al
; Este sólo hay vacio y nubes.
	defb 0a6h,032h,09ah,07ah,08ch,02ch,08bh,01eh,02eh,02ch,08bh,027h,0dfh,093h,046h,030h	; 25bc
	defb 092h,02ah,07dh,02ch,026h,092h,020h,06dh,01ah,0abh,043h,031h,07eh,031h,08fh,093h	; 25cc
	defb 0e9h,091h,09bh,03eh,0dfh,089h,096h,003h,079h,00ah,09bh,060h,027h,098h,096h,0e7h	; 25dc
	defb 091h,058h,059h,0dfh,08eh,01bh,09bh,076h,099h,025h,09bh,0e7h,023h,077h,091h,01ah	; 25ec
	defb 0adh,090h,018h,01eh,079h,07bh,09ah,054h,0eah,04eh,09ch,02ah,01dh,029h,0dfh,0b7h	; 25fc
	defb 09eh,00bh,076h,0b0h,031h,08bh,09ah,053h,08fh,05bh,09bh,02eh,070h,047h,09ah,087h	; 260c
	defb 08bh,043h,018h,056h,091h,026h,08bh,042h,0dfh,08ch,012h,01ah,0bah,091h,04eh,093h	; 261c
	defb 09ah,095h,09eh,091h,0e8h,09eh,0d3h,057h,0ach,012h,047h,086h,02fh,010h,05eh,092h	; 262c
	defb 096h,003h,02fh,096h,02dh,032h,031h,08fh,096h,030h,093h,058h,074h,08ch,0e7h,03dh	; 263c
	defb 015h,022h,089h,09eh,00bh,090h,035h,091h,08ah,09dh,031h,0d1h,0f5h	; 264c
; localidad 18: En ésta zona los enanos hacían sus picnics (aunque las malas lenguas dicen que eran verdaderas orgías). Hay varias sillas junto a una mesa y
; un árbol con un curioso letrero.
	defb 0bah,023h,0e9h,038h,0dfh,085h,013h,032h,040h,0dfh,09ah,03ch,02dh,051h,0e8h,09eh	; 2659
	defb 023h,08ch,08ah,008h,08fh,028h,091h,028h,008h,0d7h,09eh,08ah,091h,00fh,020h,093h	; 2669
	defb 046h,092h,02bh,046h,093h,02ch,010h,046h,09bh,028h,02ch,07ch,09ah,030h,023h,089h	; 2679
	defb 02fh,09bh,01eh,02fh,046h,026h,098h,0e8h,02ah,0d6h,01ah,0b7h,09eh,022h,089h,025h	; 2689
	defb 096h,046h,08ch,096h,016h,046h,095h,08ah,049h,09eh,07eh,092h,031h,032h,086h,053h	; 2699
	defb 06dh,06bh,08ah,023h,09ch,012h,096h,02dh,02eh,093h,09ah,08bh,08dh,02fh,01fh,0f5h	; 26a9
; localidad 19: Este es un bosquecillo muy agradable al lado Este del valle. Oyes el murmullo de una corriente de agua cerca.
	defb 074h,031h,053h,07bh,033h,093h,03dh,092h,08ah,022h,09eh,098h,030h,09bh,024h,093h	; 26b9
	defb 09ah,057h,093h,01eh,02eh,0bah,003h,09ah,07dh,070h,01ah,0b0h,086h,05fh,017h,012h	; 26c9
	defb 092h,08ah,093h,03dh,018h,07eh,09ch,026h,00dh,06ah,09bh,042h,010h,032h,09ch,02fh	; 26d9
	defb 09ch,029h,0f5h	; 26e9
; localidad 20: Aquí el bosque es bastante cerrado, con árboles por todas partes. 
	defb 0beh,00fh,0e8h,034h,0dfh,07bh,020h,045h,09dh,02ah,08bh,04dh,0dfh,09ch,02fh,030h	; 26ec
	defb 09bh,090h,0d3h,06bh,06dh,031h,063h,00ah,09bh,046h,08fh,036h,031h,01ah,0f5h	; 26fc
; localidad 21: Estás al comienzo de una maravillosa rampa artificial fabricada en medio del bosque, no se sabe hace cuantos años ni por quien.
	defb 0bah,07ah,02bh,04fh,043h,085h,02eh,018h,07eh,092h,09eh,030h,089h,096h,093h,040h	; 270b
	defb 032h,030h,00eh,032h,036h,096h,099h,028h,096h,02bh,0dfh,099h,024h,08dh,028h,01eh	; 271b
	defb 09eh,052h,092h,09ah,09bh,096h,090h,07dh,07bh,09ah,011h,091h,071h,08ch,024h,09ah	; 272b
	defb 051h,020h,09ch,08ah,09eh,091h,08bh,02dh,0dfh,09eh,0e5h,02dh,0dfh,091h,096h,063h	; 273b
	defb 00fh,043h,0d1h,0f5h	; 274b
; localidad 22: Sigues en la rampa artificial construida en medio del bosque. Frente a ti ves la base de una extraña, pero bellísima estructura.
	defb 0ach,096h,010h,031h,052h,093h,032h,030h,00eh,032h,036h,096h,099h,028h,096h,02bh	; 274f
	defb 0dfh,09ch,013h,003h,08dh,08ah,03eh,052h,092h,09ah,09bh,096h,090h,07dh,07bh,09ah	; 275f
	defb 01ah,0b9h,08dh,06ah,032h,08bh,096h,0dfh,001h,069h,09dh,02ah,020h,018h,07eh,09ah	; 276f
	defb 087h,08bh,030h,0e5h,09eh,011h,08fh,02fh,02eh,09dh,09ah,016h,0e8h,08ch,096h,092h	; 277f
	defb 09eh,054h,08dh,08ah,09ch,08bh,08ah,030h,0d1h,0f5h	; 278f
; localidad 23: La rampa te conduce hasta un majestuoso claro. Ante tí se eleva la espiral, pulida, brillante y sobre todo impresionante. Detrás el suelo cae
; bruscamente.
	defb 0b3h,032h,030h,00eh,032h,03bh,09ch,013h,09bh,08ah,09ch,020h,097h,02ah,08bh,06fh	; 2799
	defb 092h,09eh,095h,031h,08bh,08ah,02dh,02eh,09ch,093h,025h,03fh,0beh,091h,03bh,08bh	; 27a9
	defb 0e8h,047h,09ah,093h,09ah,089h,060h,031h,08fh,096h,030h,093h,011h,08fh,08ah,093h	; 27b9
	defb 03eh,011h,09dh,00dh,016h,04dh,035h,08ch,090h,09dh,027h,0dfh,00ah,09bh,02eh,096h	; 27c9
	defb 00eh,08dh,031h,096h,013h,04dh,048h,08bh,08dh,0eah,08ch,034h,065h,090h,044h,020h	; 27d9
	defb 09dh,08dh,08ah,08ch,004h,092h,02ch,08bh,007h,0f5h	; 27e9
; localidad 24: Estás al comienzo del valle, al lado de un alegre arroyuelo que juguetea sobre el lecho rocoso en su camino hacia el Sur. Hay bosque a ambos
; lados.
	defb 0bah,07ah,02bh,04fh,043h,085h,090h,07dh,070h,0d3h,057h,093h,01eh,062h,08ah,023h	; 27f3
	defb 02bh,09ah,098h,08dh,042h,08dh,01ch,086h,01bh,093h,090h,07ch,095h,08ah,098h,01bh	; 2803
	defb 08bh,09ah,032h,08ch,090h,09dh,027h,034h,0dfh,093h,09ah,09ch,097h,02eh,01ch,09ch	; 2813
	defb 02dh,090h,052h,08ch,08ah,044h,092h,000h,090h,051h,096h,076h,0ach,012h,01ah,0b7h	; 2823
	defb 09eh,022h,07bh,042h,0dfh,09eh,092h,09dh,02dh,0dfh,093h,01eh,02dh,0d1h,0f5h	; 2833
; localidad 25: El valle se hace mas estrecho y profundo. El arroyo es cada vez menos caudaloso, y ahora no tan alegre, porque poco a poco se va filtrando
; por las numerosas grietas del rocoso lecho.
	defb 037h,070h,0dfh,08ch,09ah,051h,020h,092h,02ah,054h,027h,09ch,097h,090h,035h,08fh	; 2842
	defb 05bh,09bh,03fh,037h,025h,01ch,086h,02eh,045h,09ch,04ch,001h,085h,017h,02ch,02dh	; 2852
	defb 044h,08ah,09bh,09eh,040h,090h,0d3h,035h,09eh,097h,090h,041h,091h,02eh,006h,023h	; 2862
	defb 02bh,09ah,098h,027h,011h,08fh,026h,00fh,020h,08fh,090h,09ch,02eh,032h,08fh,090h	; 2872
	defb 09ch,071h,089h,032h,099h,096h,093h,08bh,030h,039h,063h,093h,046h,091h,08ah,092h	; 2882
	defb 02fh,02dh,046h,098h,00dh,09ah,08bh,02ah,07dh,01ch,09ch,02dh,02eh,093h,09ah,09ch	; 2892
	defb 097h,01fh,0f5h	; 28a2
; localidad 26: 
	defb 0f5h	; 28a5
; localidad 27: 
	defb 0f5h	; 28a6
; localidad 28: El cañón se abre en lo que fué antes una cascada y hoy sólo un precipicio rocoso. Un enorme cortado parte el paisaje de este a oeste y desde
; tus 500 mts. de altura tienes una vista maravillosa de las tierras del Sur. Desde el Norte llega el viento a través de la garganta rocosa.
	defb 0bah,093h,044h,0e5h,0e7h,091h,047h,024h,027h,052h,093h,090h,07ch,099h,08ah,0e9h	; 28a7
	defb 0dfh,04dh,08ch,07eh,09ch,02ah,09ch,04ch,022h,097h,090h,022h,08ch,0e7h,093h,090h	; 28b7
	defb 053h,08fh,08dh,033h,08fh,028h,096h,02eh,01ch,09ch,02dh,03fh,0aah,023h,02ch,026h	; 28c7
	defb 092h,020h,09ch,026h,08bh,01eh,02eh,08fh,025h,03bh,09ah,093h,0dfh,08fh,09eh,096h	; 28d7
	defb 08ch,09eh,095h,09ah,056h,031h,08bh,042h,0dfh,090h,031h,03bh,022h,09bh,031h,09bh	; 28e7
	defb 020h,08bh,08ah,008h,0cah,0cfh,0cfh,017h,08bh,08ch,0d1h,056h,02bh,08bh,08ah,030h	; 28f7
	defb 068h,031h,07eh,089h,096h,038h,017h,09eh,030h,089h,096h,093h,040h,079h,093h,046h	; 2907
	defb 08bh,096h,02fh,030h,08ch,07dh,0ach,012h,048h,08ch,018h,034h,0dfh,059h,0dfh,016h	; 2917
	defb 09ah,098h,076h,089h,096h,09ah,049h,032h,08bh,030h,089h,0e9h,008h,09bh,05eh,098h	; 2927
	defb 025h,098h,09eh,091h,08bh,032h,01ch,09ch,02dh,029h,0f5h	; 2937
; localidad 29: 
	defb 0f5h	; 2942
; localidad 30: 
	defb 0f5h	; 2943
; localidad 31: 
	defb 0f5h	; 2944
; localidad 32: 
	defb 0f5h	; 2945
; localidad 33: 
	defb 0f5h	; 2946
; localidad 34: 
	defb 0f5h	; 2947
; localidad 35: 
	defb 0f5h	; 2948
; localidad 36: 
	defb 0f5h	; 2949
; localidad 37: 
	defb 0f5h	; 294a
; localidad 38: 
	defb 0f5h	; 294b
; localidad 39: 
	defb 0f5h	; 294c
; localidad 40: 
	defb 0f5h	; 294d
; localidad 41: 
	defb 0f5h	; 294e
; localidad 42: 
	defb 0f5h	; 294f
; localidad 43: 
	defb 0f5h	; 2950
; localidad 44: 
	defb 0f5h	; 2951
; localidad 45: 
	defb 0f5h	; 2952
; localidad 46: 
	defb 0f5h	; 2953
; localidad 47: 
	defb 0f5h	; 2954
; localidad 48: 
	defb 0f5h	; 2955

; ===== LAS LOCALIDADES: donde esta cada texto =====
DATA_localidades:
; donde empieza cada uno
	defw 0212eh,0212fh,02130h,02131h,021a8h,021eah,0222eh,02277h	; 2956
	defw 022ceh,02373h,023dah,02447h,024e9h,0257ah,0257bh,0257ch	; 2966
	defw 0257dh,025bch,02659h,026b9h,026ech,0270bh,0274fh,02799h	; 2976
	defw 027f3h,02842h,028a5h,028a6h,028a7h,02942h,02943h,02944h	; 2986
	defw 02945h,02946h,02947h,02948h,02949h,0294ah,0294bh,0294ch	; 2996
	defw 0294dh,0294eh,0294fh,02950h,02951h,02952h,02953h,02954h	; 29a6
	defw 02955h	; 29b6
; desde 0: nada
	defb 0ffh	; 29b8
; desde 1: nada
	defb 0ffh	; 29b9
; desde 2: nada
	defb 0ffh	; 29ba
; desde 3: N a 4, S a 24, E a 10, ENTRA a 10
	defb 00dh,004h,002h,018h,003h,00ah,00bh,00ah,0ffh	; 29bb
; desde 4: N a 4, S a 3, E a 5, O a 4
	defb 00dh,004h,002h,003h,003h,005h,004h,004h,0ffh	; 29c4
; desde 5: N a 5, E a 6, O a 4
	defb 00dh,005h,003h,006h,004h,004h,0ffh	; 29cd
; desde 6: N a 12, S a 8, E a 7, O a 5
	defb 00dh,00ch,002h,008h,003h,007h,004h,005h,0ffh	; 29d4
; desde 7: N a 12, S a 9, O a 6
	defb 00dh,00ch,002h,009h,004h,006h,0ffh	; 29dd
; desde 8: N a 6, S a 13, E a 9
	defb 00dh,006h,002h,00dh,003h,009h,0ffh	; 29e4
; desde 9: N a 7, O a 8, S a 0, E a 0, ABAJO a 0
	defb 00dh,007h,004h,008h,002h,000h,003h,000h,00ah,000h,0ffh	; 29eb
; desde 10: O a 3, SALGO a 3, ABAJO a 0
	defb 004h,003h,00ch,003h,00ah,000h,0ffh	; 29f6
; desde 11: ARRIB a 0
	defb 009h,000h,0ffh	; 29fd
; desde 12: S a 7, E a 12, N a 0, ABAJO a 0
	defb 002h,007h,003h,00ch,00dh,000h,00ah,000h,0ffh	; 2a00
; desde 13: S a 16, O a 14, N a 13, E a 13, NE a 13, NO a 13, SE a 13, SO a 15
	defb 002h,010h,004h,00eh,00dh,00dh,003h,00dh,005h,00dh,006h,00dh,007h,00dh,008h,00fh	; 2a09
	defb 0ffh	; 2a19
; desde 14: E a 13, N a 14, S a 14, O a 14
	defb 003h,00dh,00dh,00eh,002h,00eh,004h,00eh,0ffh	; 2a1a
; desde 15: N a 14, S a 18, SE a 16, O a 14, E a 15
	defb 00dh,00eh,002h,012h,007h,010h,004h,00eh,003h,00fh,0ffh	; 2a23
; desde 16: N a 15, ARRIB a 17, E a 14, O a 14, S a 14
	defb 00dh,00fh,009h,011h,003h,00eh,004h,00eh,002h,00eh,0ffh	; 2a2e
; desde 17: ABAJO a 16, N a 0, S a 0, E a 0, O a 0
	defb 00ah,010h,00dh,000h,002h,000h,003h,000h,004h,000h,0ffh	; 2a39
; desde 18: NO a 3, E a 19, O a 24
	defb 006h,003h,003h,013h,004h,018h,0ffh	; 2a44
; desde 19: S a 20, O a 18
	defb 002h,014h,004h,012h,0ffh	; 2a4b
; desde 20: N a 19, S a 21, O a 20
	defb 00dh,013h,002h,015h,004h,014h,0ffh	; 2a50
; desde 21: N a 20, S a 22
	defb 00dh,014h,002h,016h,0ffh	; 2a57
; desde 22: N a 21, S a 23
	defb 00dh,015h,002h,017h,0ffh	; 2a5c
; desde 23: N a 22, S a 0
	defb 00dh,016h,002h,000h,0ffh	; 2a61
; desde 24: N a 3, S a 25, E a 18, O a 20
	defb 00dh,003h,002h,019h,003h,012h,004h,014h,0ffh	; 2a66
; desde 25: N a 24, S a 26, E a 14, O a 13
	defb 00dh,018h,002h,01ah,003h,00eh,004h,00dh,0ffh	; 2a6f
; desde 26: N a 25, S a 28, E a 20, O a 20, ENTRA a 0
	defb 00dh,019h,002h,01ch,003h,014h,004h,014h,00bh,000h,0ffh	; 2a78
; desde 27: nada
	defb 0ffh	; 2a83
; desde 28: N a 26, E a 20, O a 20, S a 0
	defb 00dh,01ah,003h,014h,004h,014h,002h,000h,0ffh	; 2a84
; desde 29: nada
	defb 0ffh	; 2a8d
; desde 30: nada
	defb 0ffh	; 2a8e
; desde 31: nada
	defb 0ffh	; 2a8f
; desde 32: nada
	defb 0ffh	; 2a90
; desde 33: nada
	defb 0ffh	; 2a91
; desde 34: nada
	defb 0ffh	; 2a92
; desde 35: nada
	defb 0ffh	; 2a93
; desde 36: nada
	defb 0ffh	; 2a94
; desde 37: nada
	defb 0ffh	; 2a95
; desde 38: nada
	defb 0ffh	; 2a96
; desde 39: nada
	defb 0ffh	; 2a97
; desde 40: nada
	defb 0ffh	; 2a98
; desde 41: nada
	defb 0ffh	; 2a99
; desde 42: nada
	defb 0ffh	; 2a9a
; desde 43: nada
	defb 0ffh	; 2a9b
; desde 44: nada
	defb 0ffh	; 2a9c
; desde 45: nada
	defb 0ffh	; 2a9d
; desde 46: nada
	defb 0ffh	; 2a9e
; desde 47: nada
	defb 0ffh	; 2a9f
; desde 48: nada
	defb 0ffh	; 2aa0

; ===== LAS CONEXIONES: palabra y localidad =====
DATA_conexiones:
; donde empieza la de cada localidad
	defw 029b8h,029b9h,029bah,029bbh,029c4h,029cdh,029d4h,029ddh	; 2aa1
	defw 029e4h,029ebh,029f6h,029fdh,02a00h,02a09h,02a1ah,02a23h	; 2ab1
	defw 02a2eh,02a39h,02a44h,02a4bh,02a50h,02a57h,02a5ch,02a61h	; 2ac1
	defw 02a66h,02a6fh,02a78h,02a83h,02a84h,02a8dh,02a8eh,02a8fh	; 2ad1
	defw 02a90h,02a91h,02a92h,02a93h,02a94h,02a95h,02a96h,02a97h	; 2ae1
	defw 02a98h,02a99h,02a9ah,02a9bh,02a9ch,02a9dh,02a9eh,02a9fh	; 2af1
	defw 02aa0h	; 2b01

; ===== EL NOMBRE Y EL ADJETIVO DE CADA OBJETO =====
DATA_palabras_de_objetos:
	defb 032h,0ffh	; 2b03
	defb 033h,0ffh	; 2b05
	defb 032h,0ffh	; 2b07
	defb 034h,0ffh	; 2b09
	defb 035h,0ffh	; 2b0b
	defb 035h,0ffh	; 2b0d
	defb 036h,0ffh	; 2b0f
	defb 037h,0ffh	; 2b11
	defb 065h,0ffh	; 2b13

; ===== LO QUE PESA: bit 6, guarda cosas; bit 7, se puede poner =====
DATA_pesos:
	defb 00ch,00bh,00ch,00ah,01ch,01ch,00ah,008h,017h	; 2b15

; ===== DONDE EMPIEZA CADA OBJETO: 252 en ninguna parte, 253 puesto, 254 encima =====
DATA_donde_empiezan:
; 0 Una linterna encendida{14}01{15}: en ninguna parte
; 1 Una moneda{14}23{15}: en ninguna parte
; 2 Una linterna{14}01{15}: en ninguna parte
; 3 Una tortilla{14}?/{15}: en ninguna parte
; 4 Una botella{14}&'{15}: 28
; 5 Una botella con agua{14}*+{15}: en ninguna parte
; 6 Una llave{14},-{15}: en ninguna parte
; 7 Una pila eléctrica{14}45{15}: 8
; 8 Una pareja de botas{14}67{15}: 23
	defb 0fch,0fch,0fch,0fch,01ch,0fch,0fch,008h,017h,0ffh	; 2b1e
; 0, AD _: MESSAGE 139; DONE
	defb 026h,08bh,016h,0ffh	; 2b28
; 0, S _: AT 28; PROCESS 7
	defb 000h,01ch,04bh,007h,0ffh	; 2b2c
; 0, S _: AT 9; PROCESS 7
	defb 000h,009h,04bh,007h,0ffh	; 2b31
; 0, S _: AT 17; PROCESS 8
	defb 000h,011h,04bh,008h,0ffh	; 2b36
; 0, S _: AT 23; PROCESS 7
	defb 000h,017h,04bh,007h,0ffh	; 2b3b
; 0, E _: AT 9; PROCESS 7
	defb 000h,009h,04bh,007h,0ffh	; 2b40
; 0, E _: AT 17; PROCESS 8
	defb 000h,011h,04bh,008h,0ffh	; 2b45
; 0, O _: AT 17; PROCESS 8
	defb 000h,011h,04bh,008h,0ffh	; 2b4a
; 0, ARRIB _: AT 11; GOTO 10; CLEAR 0; DESC
	defb 000h,00bh,025h,00ah,030h,000h,013h,0ffh	; 2b4f
; 0, ABAJO _: AT 10; GOTO 11; SET 0; DESC
	defb 000h,00ah,025h,00bh,02fh,000h,013h,0ffh	; 2b57
; 0, ABAJO _: AT 12; PROCESS 6
	defb 000h,00ch,04bh,006h,0ffh	; 2b5f
; 0, ABAJO _: AT 28; PROCESS 7
	defb 000h,01ch,04bh,007h,0ffh	; 2b64
; 0, ABAJO _: AT 9; PROCESS 7
	defb 000h,009h,04bh,007h,0ffh	; 2b69
; 0, ENTRA _: AT 26; ZERO 14; MES 53; MES 55; SYSMESS 48; DONE
	defb 000h,01ah,00bh,00eh,04dh,035h,04dh,037h,036h,030h,016h,0ffh	; 2b6e
; 0, ENTRA _: AT 26; EQ 14,1; MES 53; MES 56; SYSMESS 48; DONE
	defb 000h,01ah,00dh,00eh,001h,04dh,035h,04dh,038h,036h,030h,016h,0ffh	; 2b7a
; 0, ENTRA _: AT 26; EQ 14,2; MES 53; SYSMESS 48; DONE
	defb 000h,01ah,00dh,00eh,002h,04dh,035h,036h,030h,016h,0ffh	; 2b87
; 0, ENTRA _: AT 26; EQ 1,5; NOTZERO 11; GOTO 30; DESC
	defb 000h,01ah,00dh,001h,005h,00ch,00bh,025h,01eh,013h,0ffh	; 2b92
; 0, ENTRA _: AT 26; MESSAGE 73; DONE
	defb 000h,01ah,026h,049h,016h,0ffh	; 2b9d
; 0, N _: AT 12; PROCESS 6
	defb 000h,00ch,04bh,006h,0ffh	; 2ba3
; 0, N _: AT 17; PROCESS 8
	defb 000h,011h,04bh,008h,0ffh	; 2ba8
; 0, ESCUC _: AT 19; MESSAGE 130; DONE
	defb 000h,013h,026h,082h,016h,0ffh	; 2bad
; 0, ESCUC _: MESSAGE 129; DONE
	defb 026h,081h,016h,0ffh	; 2bb3
; 0, AYUDA _: PROCESS 3; DONE
	defb 04bh,003h,016h,0ffh	; 2bb7
; 0, MATAR _: MESSAGE 28; NOTDONE
	defb 026h,01ch,067h,0ffh	; 2bbb
; 0, GRABA RAM: RAMSAVE; DESC
	defb 03eh,013h,0ffh	; 2bbf
; 0, GRABA _: SAVE; DESC
	defb 019h,013h,0ffh	; 2bc2
; 0, CARGA _: NOTEQ 34,99; LOAD
	defb 04fh,022h,063h,01ah,0ffh	; 2bc5
; 0, CARGA RAM: RAMLOAD 248
	defb 03fh,0f8h,0ffh	; 2bca
; 0, CARGA _: NOTEQ 34,99; DONE
	defb 04fh,022h,063h,016h,0ffh	; 2bcd
; 0, GRABA _: WINDOW 7; CLS; DESC
	defb 04eh,007h,01dh,013h,0ffh	; 2bd2
; 0, ABRIR ENANO: AT 12; LT 102,255; SET 102; MESSAGE 128; PAUSE 100; MESSAGE 25; LET 5,4; DONE
	defb 000h,00ch,00fh,066h,0ffh,02fh,066h,026h,080h,023h,064h,026h,019h,033h,005h,004h	; 2bd7
	defb 016h,0ffh	; 2be7
; 0, ABRIR PUERT: AT 26; EQ 14,2; LET 14,3; DESC
	defb 000h,01ah,00dh,00eh,002h,033h,00eh,003h,013h,0ffh	; 2be9
; 0, ABRIR PUERT: AT 3; OK
	defb 000h,003h,017h,0ffh	; 2bf3
; 0, ABRIR BARRO: AT 26; CARRIED 6; EQ 14,0; LET 14,1; DESC
	defb 000h,01ah,008h,006h,00dh,00eh,000h,033h,00eh,001h,013h,0ffh	; 2bf7
; 0, CERRA PUERT: AT 26; EQ 14,3; LET 14,2; DESC
	defb 000h,01ah,00dh,00eh,003h,033h,00eh,002h,013h,0ffh	; 2c03
; 0, CERRA BARRO: AT 26; EQ 14,1; LET 14,0; DESC
	defb 000h,01ah,00dh,00eh,001h,033h,00eh,000h,013h,0ffh	; 2c0d
; 0, ASUST ENANO: AT 12; LT 102,255; PROCESS 11; DONE
	defb 000h,00ch,00fh,066h,0ffh,04bh,00bh,016h,0ffh	; 2c17
; 0, AGARR TODO: DOALL 255
	defb 055h,0ffh,0ffh	; 2c20
; 0, AGARR MONED: AT 11; PRESENT 1; PRESENT 0; GET 1; SET 12; DONE
	defb 000h,00bh,004h,001h,004h,000h,028h,001h,02fh,00ch,016h,0ffh	; 2c23
; 0, AGARR MONED: AT 11; MES 1; PAUSE 100; MESSAGE 12; DONE
	defb 000h,00bh,04dh,001h,023h,064h,026h,00ch,016h,0ffh	; 2c2f
; 0, AGARR LLAVE: AT 17; EQ 103,1; MESSAGE 127; DONE
	defb 000h,011h,00dh,067h,001h,026h,07fh,016h,0ffh	; 2c39
; 0, AGARR ENANO: AT 12; LT 102,255; PROCESS 11; DONE
	defb 000h,00ch,00fh,066h,0ffh,04bh,00bh,016h,0ffh	; 2c42
; 0, AGARR BARRO: AT 26; EQ 14,1; LET 14,2; MESSAGE 58; DONE
	defb 000h,01ah,00dh,00eh,001h,033h,00eh,002h,026h,03ah,016h,0ffh	; 2c4b
; 0, AGARR _: AUTOG; DONE
	defb 01fh,016h,0ffh	; 2c57
; 0, DEJA TODO: AT 18; ZERO 1; MESSAGE 100; NEWLINE; DONE
	defb 000h,012h,00bh,001h,026h,064h,034h,016h,0ffh	; 2c5a
; 0, DEJA TODO: AT 18; GOTO 10; DROPALL; GOTO 18; MESSAGE 52; DONE
	defb 000h,012h,025h,00ah,01eh,025h,012h,026h,034h,016h,0ffh	; 2c63
; 0, DEJA TODO: DOALL 254
	defb 055h,0feh,0ffh	; 2c6e
; 0, DEJA _: AT 18; WHATO; LT 51,255; EQ 54,254; COPYFF 55,38; AUTOD; PAUSE 50; MESSAGE 52; GOTO 18; DONE
	defb 000h,012h,064h,00fh,033h,0ffh,00dh,036h,0feh,03bh,037h,026h,020h,023h,032h,026h	; 2c71
	defb 034h,025h,012h,016h,0ffh	; 2c81
; 0, DEJA _: AT 17; WHATO; LT 51,255; EQ 54,254; MESSAGE 24; PUTO 16; DONE
	defb 000h,011h,064h,00fh,033h,0ffh,00dh,036h,0feh,026h,018h,066h,010h,016h,0ffh	; 2c86
; 0, DEJA _: AUTOD; DONE
	defb 020h,016h,0ffh	; 2c95
; 0, SALTA _: AT 9; PROCESS 7
	defb 000h,009h,04bh,007h,0ffh	; 2c98
; 0, SALTA _: AT 12; PROCESS 6
	defb 000h,00ch,04bh,006h,0ffh	; 2c9d
; 0, SALTA _: AT 17; PROCESS 8
	defb 000h,011h,04bh,008h,0ffh	; 2ca2
; 0, SALTA _: AT 28; PROCESS 7
	defb 000h,01ch,04bh,007h,0ffh	; 2ca7
; 0, SALTA _: OK
	defb 017h,0ffh	; 2cac
; 0, ENCEN LáMPA: CARRIED 2; NOTZERO 11; AT 11; SWAP 2,0; CLEAR 0; DESC
	defb 008h,002h,00ch,00bh,000h,00bh,02dh,002h,000h,030h,000h,013h,0ffh	; 2cae
; 0, ENCEN LáMPA: CARRIED 2; NOTZERO 11; SWAP 2,0; OK
	defb 008h,002h,00ch,00bh,02dh,002h,000h,017h,0ffh	; 2cbb
; 0, ENCEN LáMPA: CARRIED 2; ZERO 11; MESSAGE 136; DONE
	defb 008h,002h,00bh,00bh,026h,088h,016h,0ffh	; 2cc4
; 0, APAGA LáMPA: CARRIED 0; AT 11; SWAP 0,2; SET 0; DESC
	defb 008h,000h,000h,00bh,02dh,000h,002h,02fh,000h,013h,0ffh	; 2ccc
; 0, APAGA LáMPA: CARRIED 0; SWAP 0,2; OK
	defb 008h,000h,02dh,000h,002h,017h,0ffh	; 2cd7
; 0, ESPER _: MESSAGE 36; DONE
	defb 026h,024h,016h,0ffh	; 2cde
; 0, LEE CARTE: PROCESS 4; DONE
	defb 04bh,004h,016h,0ffh	; 2ce2
; 0, EX _: PROCESS 4; DONE
	defb 04bh,004h,016h,0ffh	; 2ce6
; 0, VACIA BOTEL: CARRIED 5; SWAP 5,4; OK
	defb 008h,005h,02dh,005h,004h,017h,0ffh	; 2cea
; 0, LLENA BOTEL: AT 3; CARRIED 4; SWAP 4,5; OK
	defb 000h,003h,008h,004h,02dh,004h,005h,017h,0ffh	; 2cf1
; 0, LLENA BOTEL: AT 19; CARRIED 4; SWAP 4,5; OK
	defb 000h,013h,008h,004h,02dh,004h,005h,017h,0ffh	; 2cfa
; 0, LLENA BOTEL: AT 24; CARRIED 4; SWAP 4,5; OK
	defb 000h,018h,008h,004h,02dh,004h,005h,017h,0ffh	; 2d03
; 0, LLENA BOTEL: AT 25; CARRIED 4; SWAP 4,5; OK
	defb 000h,019h,008h,004h,02dh,004h,005h,017h,0ffh	; 2d0c
; 0, COMER TORTI: CARRIED 3; DESTROY 3; MESSAGE 4; LET 5,4; DONE
	defb 008h,003h,02bh,003h,026h,004h,033h,005h,004h,016h,0ffh	; 2d15
; 0, BEBER AGUA: CARRIED 5; SWAP 5,4; OK
	defb 008h,005h,02dh,005h,004h,017h,0ffh	; 2d20
; 0, AGITA áRBOL: AT 17; LT 103,2; LET 51,6; MESSAGE 24; PLACE 6,16; SET 103; DONE
	defb 000h,011h,00fh,067h,002h,033h,033h,006h,026h,018h,02eh,006h,010h,02fh,067h,016h	; 2d27
	defb 0ffh	; 2d37
; 0, AGITA áRBOL: AT 17; MESSAGE 138; DONE
	defb 000h,011h,026h,08ah,016h,0ffh	; 2d38
; 0, INSER BATER: CARRIED 7; CARRIED 2; DESTROY 7; SET 11; MESSAGE 2; DONE
	defb 008h,007h,008h,002h,02bh,007h,02fh,00bh,026h,002h,016h,0ffh	; 2d3e
; 0, QUITA BATER: CARRIED 2; NOTZERO 11; GT 1,4; SYSMESS 27; DONE
	defb 008h,002h,00ch,00bh,00eh,001h,004h,036h,01bh,016h,0ffh	; 2d4a
; 0, QUITA BATER: CARRIED 2; NOTZERO 11; CLEAR 11; CREATE 7; GET 7; OK
	defb 008h,002h,00ch,00bh,030h,00bh,02ch,007h,028h,007h,017h,0ffh	; 2d55
; 0, QUITA BATER: CARRIED 0; NOTZERO 11; GT 1,4; SYSMESS 27; DONE
	defb 008h,000h,00ch,00bh,00eh,001h,004h,036h,01bh,016h,0ffh	; 2d61
; 0, QUITA BATER: CARRIED 0; AT 11; SWAP 0,2; CREATE 7; GET 7; CLEAR 11; DESC
	defb 008h,000h,000h,00bh,02dh,000h,002h,02ch,007h,028h,007h,030h,00bh,013h,0ffh	; 2d6c
; 0, QUITA BATER: CARRIED 0; NOTZERO 11; SWAP 0,2; CREATE 7; GET 7; CLEAR 11; OK
	defb 008h,000h,00ch,00bh,02dh,000h,002h,02ch,007h,028h,007h,030h,00bh,017h,0ffh	; 2d7b
; 0, QUITA BARRO: AT 26; EQ 14,1; LET 14,2; MESSAGE 58; ANYKEY; DESC
	defb 000h,01ah,00dh,00eh,001h,033h,00eh,002h,026h,03ah,018h,013h,0ffh	; 2d8a
; 0, D _: DESC
	defb 013h,0ffh	; 2d97
; 0, SENTA SILLA: AT 18; MESSAGE 35; PAUSE 100; MESSAGE 36; DONE
	defb 000h,012h,026h,023h,023h,064h,026h,024h,016h,0ffh	; 2d99
; 0, ROMPE BOTEL: CARRIED 4; DESTROY 4; LET 5,4; OK
	defb 008h,004h,02bh,004h,033h,005h,004h,017h,0ffh	; 2da3
; 0, ROMPE BOTEL: CARRIED 5; DESTROY 5; LET 5,4; OK
	defb 008h,005h,02bh,005h,033h,005h,004h,017h,0ffh	; 2dac
; 0, SALTA _: AT 12; PROCESS 6
	defb 000h,00ch,04bh,006h,0ffh	; 2db5
; 0, SALTA _: AT 9; PROCESS 7
	defb 000h,009h,04bh,007h,0ffh	; 2dba
; 0, SALTA _: AT 28; PROCESS 7
	defb 000h,01ch,04bh,007h,0ffh	; 2dbf
; 0, SALTA _: AT 23; PROCESS 7
	defb 000h,017h,04bh,007h,0ffh	; 2dc4
; 0, CABRó _: NOTZERO 254; CLEAR 254; MESSAGE 46; PAUSE 200; PROCESS 5
	defb 00ch,0feh,030h,0feh,026h,02eh,023h,0c8h,04bh,005h,0ffh	; 2dc9
; 0, CABRó _: PROCESS 5
	defb 04bh,005h,0ffh	; 2dd4
; 0, CAPUL _: NOTZERO 254; CLEAR 254; MESSAGE 46; PAUSE 200; PROCESS 5
	defb 00ch,0feh,030h,0feh,026h,02eh,023h,0c8h,04bh,005h,0ffh	; 2dd7
; 0, CAPUL _: DROPALL; SET 254; MESSAGE 28; PAUSE 200; GOTO 3; DESC
	defb 01eh,02fh,0feh,026h,01ch,023h,0c8h,025h,003h,013h,0ffh	; 2de2
; 0, ABAND _: QUIT; TURNS; END
	defb 014h,01bh,015h,0ffh	; 2ded
; 0, ABAND _: OK
	defb 017h,0ffh	; 2df1
; 0, SALUD _: AT 12; LT 102,255; MESSAGE 125; DONE
	defb 000h,00ch,00fh,066h,0ffh,026h,07dh,016h,0ffh	; 2df3
; 0, DECIR ENANO: AT 12; LT 102,255; PROCESS 10; DONE
	defb 000h,00ch,00fh,066h,0ffh,04bh,00ah,016h,0ffh	; 2dfc
; 0, SALUD _: AT 20; GT 101,2; LT 101,5; MESSAGE 45; DONE
	defb 000h,014h,00eh,065h,002h,00fh,065h,005h,026h,02dh,016h,0ffh	; 2e05
; 0, SALUD _: EQ 101,4; MESSAGE 45; DONE
	defb 00dh,065h,004h,026h,02dh,016h,0ffh	; 2e11
; 0, DECIR ELFIT: AT 20; GT 101,2; LT 101,5; PROCESS 9; DONE
	defb 000h,014h,00eh,065h,002h,00fh,065h,005h,04bh,009h,016h,0ffh	; 2e18
; 0, DECIR _: EQ 101,4; PROCESS 9; DONE
	defb 00dh,065h,004h,04bh,009h,016h,0ffh	; 2e24
; 0, DECIR _: AT 20; EQ 101,3; PROCESS 9; DONE
	defb 000h,014h,00dh,065h,003h,04bh,009h,016h,0ffh	; 2e2b
; 0, DECIR _: AT 12; PROCESS 10; DONE
	defb 000h,00ch,04bh,00ah,016h,0ffh	; 2e34
; 0, ASUST _: EQ 101,4; LET 101,3; MESSAGE 70; DONE
	defb 00dh,065h,004h,033h,065h,003h,026h,046h,016h,0ffh	; 2e3a
; 0, ASUST _: OK
	defb 017h,0ffh	; 2e44
; 0, INSER BOTAS: CARRIED 8; MESSAGE 135; DONE
	defb 008h,008h,026h,087h,016h,0ffh	; 2e46
; 0, DAR BOTAS: AT 12; CARRIED 8; LT 102,255; DESTROY 8; SET 102; CREATE 2; MESSAGE 61; DONE
	defb 000h,00ch,008h,008h,00fh,066h,0ffh,02bh,008h,02fh,066h,02ch,002h,026h,03dh,016h	; 2e4c
	defb 0ffh	; 2e5c
; 0, SALID _: PROCESS 13; DONE
	defb 04bh,00dh,016h,0ffh	; 2e5d
; 0, _ I: NOTZERO 1; SYSMESS 9; LISTAT 254; DONE
	defb 00ch,001h,036h,009h,04ah,0feh,016h,0ffh	; 2e61
; 0, _ I: MESSAGE 100
	defb 026h,064h,0ffh	; 2e69
; 0, _ LLAVE: AT 26; EQ 33,255; ZERO 14; MESSAGE 120; DONE
	defb 000h,01ah,00dh,021h,0ffh,00bh,00eh,026h,078h,016h,0ffh	; 2e6c
; 0, _ ELFIT: AT 20; GT 101,2; LT 101,5; PROCESS 9; DONE
	defb 000h,014h,00eh,065h,002h,00fh,065h,005h,04bh,009h,016h,0ffh	; 2e77
; 0, _ ELFIT: EQ 101,4; PROCESS 9; DONE
	defb 00dh,065h,004h,04bh,009h,016h,0ffh	; 2e83
; 0, _ ELFIT: AT 20; EQ 101,3; PROCESS 9; DONE
	defb 000h,014h,00dh,065h,003h,04bh,009h,016h,0ffh	; 2e8a
; 0, _ _: LT 33,14; MOVE 38; DESC
	defb 00fh,021h,00eh,06ah,026h,013h,0ffh	; 2e93
; 0, _ _: LT 33,14; SYSMESS 7; EQ 33,13; SYSMESS 3
	defb 00fh,021h,00eh,036h,007h,00dh,021h,00dh,036h,003h,0ffh	; 2e9a
; 0, _ _: LT 33,9; SYSMESS 3
	defb 00fh,021h,009h,036h,003h,0ffh	; 2ea5
; 0, _ _: LT 33,14; COPYFF 33,200; PLUS 200,100; MES @200; SYSMESS 4; PROCESS 13
	defb 00fh,021h,00eh,03bh,021h,0c8h,031h,0c8h,064h,0cdh,0c8h,036h,004h,04bh,00dh,0ffh	; 2eab

; ----- proceso 0: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_0:
; AD _
	defb 074h,0ffh,028h,02bh	; 2ebb
; S _
	defb 002h,0ffh,02ch,02bh	; 2ebf
; S _
	defb 002h,0ffh,031h,02bh	; 2ec3
; S _
	defb 002h,0ffh,036h,02bh	; 2ec7
; S _
	defb 002h,0ffh,03bh,02bh	; 2ecb
; E _
	defb 003h,0ffh,040h,02bh	; 2ecf
; E _
	defb 003h,0ffh,045h,02bh	; 2ed3
; O _
	defb 004h,0ffh,04ah,02bh	; 2ed7
; ARRIB _
	defb 009h,0ffh,04fh,02bh	; 2edb
; ABAJO _
	defb 00ah,0ffh,057h,02bh	; 2edf
; ABAJO _
	defb 00ah,0ffh,05fh,02bh	; 2ee3
; ABAJO _
	defb 00ah,0ffh,064h,02bh	; 2ee7
; ABAJO _
	defb 00ah,0ffh,069h,02bh	; 2eeb
; ENTRA _
	defb 00bh,0ffh,06eh,02bh	; 2eef
; ENTRA _
	defb 00bh,0ffh,07ah,02bh	; 2ef3
; ENTRA _
	defb 00bh,0ffh,087h,02bh	; 2ef7
; ENTRA _
	defb 00bh,0ffh,092h,02bh	; 2efb
; ENTRA _
	defb 00bh,0ffh,09dh,02bh	; 2eff
; N _
	defb 00dh,0ffh,0a3h,02bh	; 2f03
; N _
	defb 00dh,0ffh,0a8h,02bh	; 2f07
; ESCUC _
	defb 071h,0ffh,0adh,02bh	; 2f0b
; ESCUC _
	defb 071h,0ffh,0b3h,02bh	; 2f0f
; AYUDA _
	defb 00fh,0ffh,0b7h,02bh	; 2f13
; MATAR _
	defb 010h,0ffh,0bbh,02bh	; 2f17
; GRABA RAM
	defb 01ah,063h,0bfh,02bh	; 2f1b
; GRABA _
	defb 01ah,0ffh,0c2h,02bh	; 2f1f
; CARGA _
	defb 01bh,0ffh,0c5h,02bh	; 2f23
; CARGA RAM
	defb 01bh,063h,0cah,02bh	; 2f27
; CARGA _
	defb 01bh,0ffh,0cdh,02bh	; 2f2b
; GRABA _
	defb 01ah,0ffh,0d2h,02bh	; 2f2f
; ABRIR ENANO
	defb 012h,044h,0d7h,02bh	; 2f33
; ABRIR PUERT
	defb 012h,059h,0e9h,02bh	; 2f37
; ABRIR PUERT
	defb 012h,059h,0f3h,02bh	; 2f3b
; ABRIR BARRO
	defb 012h,05ah,0f7h,02bh	; 2f3f
; CERRA PUERT
	defb 013h,059h,003h,02ch	; 2f43
; CERRA BARRO
	defb 013h,05ah,00dh,02ch	; 2f47
; ASUST ENANO
	defb 06ah,044h,017h,02ch	; 2f4b
; AGARR TODO
	defb 014h,016h,020h,02ch	; 2f4f
; AGARR MONED
	defb 014h,033h,023h,02ch	; 2f53
; AGARR MONED
	defb 014h,033h,02fh,02ch	; 2f57
; AGARR LLAVE
	defb 014h,036h,039h,02ch	; 2f5b
; AGARR ENANO
	defb 014h,044h,042h,02ch	; 2f5f
; AGARR BARRO
	defb 014h,05ah,04bh,02ch	; 2f63
; AGARR _
	defb 014h,0ffh,057h,02ch	; 2f67
; DEJA TODO
	defb 015h,016h,05ah,02ch	; 2f6b
; DEJA TODO
	defb 015h,016h,063h,02ch	; 2f6f
; DEJA TODO
	defb 015h,016h,06eh,02ch	; 2f73
; DEJA _
	defb 015h,0ffh,071h,02ch	; 2f77
; DEJA _
	defb 015h,0ffh,086h,02ch	; 2f7b
; DEJA _
	defb 015h,0ffh,095h,02ch	; 2f7f
; SALTA _
	defb 05eh,0ffh,098h,02ch	; 2f83
; SALTA _
	defb 05eh,0ffh,09dh,02ch	; 2f87
; SALTA _
	defb 05eh,0ffh,0a2h,02ch	; 2f8b
; SALTA _
	defb 05eh,0ffh,0a7h,02ch	; 2f8f
; SALTA _
	defb 05eh,0ffh,0ach,02ch	; 2f93
; ENCEN LáMPA
	defb 017h,032h,0aeh,02ch	; 2f97
; ENCEN LáMPA
	defb 017h,032h,0bbh,02ch	; 2f9b
; ENCEN LáMPA
	defb 017h,032h,0c4h,02ch	; 2f9f
; APAGA LáMPA
	defb 018h,032h,0cch,02ch	; 2fa3
; APAGA LáMPA
	defb 018h,032h,0d7h,02ch	; 2fa7
; ESPER _
	defb 019h,0ffh,0deh,02ch	; 2fab
; LEE CARTE
	defb 025h,05dh,0e2h,02ch	; 2faf
; EX _
	defb 01eh,0ffh,0e6h,02ch	; 2fb3
; VACIA BOTEL
	defb 021h,035h,0eah,02ch	; 2fb7
; LLENA BOTEL
	defb 022h,035h,0f1h,02ch	; 2fbb
; LLENA BOTEL
	defb 022h,035h,0fah,02ch	; 2fbf
; LLENA BOTEL
	defb 022h,035h,003h,02dh	; 2fc3
; LLENA BOTEL
	defb 022h,035h,00ch,02dh	; 2fc7
; COMER TORTI
	defb 026h,034h,015h,02dh	; 2fcb
; BEBER AGUA
	defb 028h,039h,020h,02dh	; 2fcf
; AGITA áRBOL
	defb 029h,03ah,027h,02dh	; 2fd3
; AGITA áRBOL
	defb 029h,03ah,038h,02dh	; 2fd7
; INSER BATER
	defb 02dh,037h,03eh,02dh	; 2fdb
; QUITA BATER
	defb 02eh,037h,04ah,02dh	; 2fdf
; QUITA BATER
	defb 02eh,037h,055h,02dh	; 2fe3
; QUITA BATER
	defb 02eh,037h,061h,02dh	; 2fe7
; QUITA BATER
	defb 02eh,037h,06ch,02dh	; 2feb
; QUITA BATER
	defb 02eh,037h,07bh,02dh	; 2fef
; QUITA BARRO
	defb 02eh,05ah,08ah,02dh	; 2ff3
; D _
	defb 02fh,0ffh,097h,02dh	; 2ff7
; SENTA SILLA
	defb 030h,053h,099h,02dh	; 2ffb
; ROMPE BOTEL
	defb 031h,035h,0a3h,02dh	; 2fff
; ROMPE BOTEL
	defb 031h,035h,0ach,02dh	; 3003
; SALTA _
	defb 05eh,0ffh,0b5h,02dh	; 3007
; SALTA _
	defb 05eh,0ffh,0bah,02dh	; 300b
; SALTA _
	defb 05eh,0ffh,0bfh,02dh	; 300f
; SALTA _
	defb 05eh,0ffh,0c4h,02dh	; 3013
; CABRó _
	defb 060h,0ffh,0c9h,02dh	; 3017
; CABRó _
	defb 060h,0ffh,0d4h,02dh	; 301b
; CAPUL _
	defb 05fh,0ffh,0d7h,02dh	; 301f
; CAPUL _
	defb 05fh,0ffh,0e2h,02dh	; 3023
; ABAND _
	defb 067h,0ffh,0edh,02dh	; 3027
; ABAND _
	defb 067h,0ffh,0f1h,02dh	; 302b
; SALUD _
	defb 070h,0ffh,0f3h,02dh	; 302f
; DECIR ENANO
	defb 069h,044h,0fch,02dh	; 3033
; SALUD _
	defb 070h,0ffh,005h,02eh	; 3037
; SALUD _
	defb 070h,0ffh,011h,02eh	; 303b
; DECIR ELFIT
	defb 069h,068h,018h,02eh	; 303f
; DECIR _
	defb 069h,0ffh,024h,02eh	; 3043
; DECIR _
	defb 069h,0ffh,02bh,02eh	; 3047
; DECIR _
	defb 069h,0ffh,034h,02eh	; 304b
; ASUST _
	defb 06ah,0ffh,03ah,02eh	; 304f
; ASUST _
	defb 06ah,0ffh,044h,02eh	; 3053
; INSER BOTAS
	defb 02dh,065h,046h,02eh	; 3057
; DAR BOTAS
	defb 06ch,065h,04ch,02eh	; 305b
; SALID _
	defb 06eh,0ffh,05dh,02eh	; 305f
; _ I
	defb 0ffh,00eh,061h,02eh	; 3063
; _ I
	defb 0ffh,00eh,069h,02eh	; 3067
; _ LLAVE
	defb 0ffh,036h,06ch,02eh	; 306b
; _ ELFIT
	defb 0ffh,068h,077h,02eh	; 306f
; _ ELFIT
	defb 0ffh,068h,083h,02eh	; 3073
; _ ELFIT
	defb 0ffh,068h,08ah,02eh	; 3077
; _ _
	defb 0ffh,0ffh,093h,02eh	; 307b
; _ _
	defb 0ffh,0ffh,09ah,02eh	; 307f
; _ _
	defb 0ffh,0ffh,0a5h,02eh	; 3083
; _ _
	defb 0ffh,0ffh,0abh,02eh	; 3087
; fin del proceso 0
	defb 000h,000h	; 308b
; 1, _ _: AT 0; NOTZERO 255; GOTO 2
	defb 000h,000h,00ch,0ffh,025h,002h,0ffh	; 308d
; 1, _ _: AT 0; PRINTAT 11,21; LT 29,128; PRINTAT 11,39
	defb 000h,000h,063h,00bh,015h,00fh,01dh,080h,063h,00bh,027h,0ffh	; 3094
; 1, _ _: AT 0; MES 18; ANYKEY; GOTO 1; DESC
	defb 000h,000h,04dh,012h,018h,025h,001h,013h,0ffh	; 30a0
; 1, _ _: ATGT 12; ATLT 16; MES 95
	defb 002h,00ch,003h,010h,04dh,05fh,0ffh	; 30a9
; 1, _ _: AT 1; WINDOW 5; WINAT 0,5; WINSIZE 25,36
	defb 000h,001h,04eh,005h,052h,000h,005h,06bh,019h,024h,0ffh	; 30b0
; 1, _ _: AT 1; WINDOW 0; PICTURE 44; WINDOW 5; PRINTAT 5,6; MES 77; PRINTAT 7,10; MES 78; PRINTAT 11,9; MES 86; PRINTAT 13,11; MES 85; PRINTAT 9,11;
; MES 88; PRINTAT 10,8; MES 87; PRINTAT 12,8; MES 89; PRINTAT 14,8; MES 92; PRINTAT 14,16; MES 93; PRINTAT 15,9; PRINTAT 17,5; MES 94; ANYKEY;
; WINDOW 7; CLS; WINDOW 5
	defb 000h,001h,04eh,000h,054h,02ch,04eh,005h,063h,005h,006h,04dh,04dh,063h,007h,00ah	; 30bb
	defb 04dh,04eh,063h,00bh,009h,04dh,056h,063h,00dh,00bh,04dh,055h,063h,009h,00bh,04dh	; 30cb
	defb 058h,063h,00ah,008h,04dh,057h,063h,00ch,008h,04dh,059h,063h,00eh,008h,04dh,05ch	; 30db
	defb 063h,00eh,010h,04dh,05dh,063h,00fh,009h,063h,011h,005h,04dh,05eh,018h,04eh,007h	; 30eb
	defb 01dh,04eh,005h,0ffh	; 30fb
; 1, _ _: AT 1; WINSIZE 25,40; CLS; MES 99; ANYKEY; WINDOW 1
	defb 000h,001h,06bh,019h,028h,01dh,04dh,063h,018h,04eh,001h,0ffh	; 30ff
; 1, _ _: AT 1; CLS; SET 255; GOTO 2
	defb 000h,001h,01dh,02fh,0ffh,025h,002h,0ffh	; 310b
; 1, _ _: AT 2; ABILITY 5,255; LET 53,64; WINAT 14,0
	defb 000h,002h,05dh,005h,0ffh,033h,035h,040h,052h,00eh,000h,0ffh	; 3113
; 1, _ _: AT 2; PROMPT 2; GOTO 3; DESC
	defb 000h,002h,056h,002h,025h,003h,013h,0ffh	; 311f
; 1, _ _: TIME 47,1
	defb 053h,02fh,001h,0ffh	; 3127
; 1, _ _: AT 17; LT 103,255; MES 71
	defb 000h,011h,00fh,067h,0ffh,04dh,047h,0ffh	; 312b
; 1, _ _: AT 20; ZERO 101; LET 101,1
	defb 000h,014h,00bh,065h,033h,065h,001h,0ffh	; 3133
; 1, _ _: NOTAT 20; EQ 101,1; LET 101,2
	defb 001h,014h,00dh,065h,001h,033h,065h,002h,0ffh	; 313b
; 1, _ _: AT 20; EQ 101,2; MES 62
	defb 000h,014h,00dh,065h,002h,04dh,03eh,0ffh	; 3144
; 1, _ _: AT 20; EQ 101,3; MES 67
	defb 000h,014h,00dh,065h,003h,04dh,043h,0ffh	; 314c
; 1, _ _: AT 12; ZERO 102; LET 102,1
	defb 000h,00ch,00bh,066h,033h,066h,001h,0ffh	; 3154
; 1, _ _: NOTAT 12; EQ 102,1; LET 102,2
	defb 001h,00ch,00dh,066h,001h,033h,066h,002h,0ffh	; 315c
; 1, _ _: AT 12; EQ 102,2; LET 102,3
	defb 000h,00ch,00dh,066h,002h,033h,066h,003h,0ffh	; 3165
; 1, _ _: NOTAT 12; EQ 102,3; LET 102,4
	defb 001h,00ch,00dh,066h,003h,033h,066h,004h,0ffh	; 316e
; 1, _ _: AT 26; WINDOW 0; CLS; WINDOW 1; SYSMESS 23; EQ 101,4; LT 14,3; MESSAGE 134
	defb 000h,01ah,04eh,000h,01dh,04eh,001h,036h,017h,00dh,065h,004h,00fh,00eh,003h,026h	; 3177
	defb 086h,0ffh	; 3187
; 1, S _: AT 26; EQ 101,4; EQ 14,3; MESSAGE 134
	defb 000h,01ah,00dh,065h,004h,00dh,00eh,003h,026h,086h,0ffh	; 3189
; 1, _ _: AT 26; EQ 14,0; WINDOW 0; PICTURE 46; WINDOW 1; MES 53; MES 55; MES 54
	defb 000h,01ah,00dh,00eh,000h,04eh,000h,054h,02eh,04eh,001h,04dh,035h,04dh,037h,04dh	; 3194
	defb 036h,0ffh	; 31a4
; 1, _ _: AT 26; EQ 14,1; WINDOW 0; PICTURE 46; WINDOW 1; MES 53; MES 56; MES 54
	defb 000h,01ah,00dh,00eh,001h,04eh,000h,054h,02eh,04eh,001h,04dh,035h,04dh,038h,04dh	; 31a6
	defb 036h,0ffh	; 31b6
; 1, _ _: AT 26; EQ 14,2; WINDOW 0; PICTURE 47; WINDOW 1; MES 53; MES 54
	defb 000h,01ah,00dh,00eh,002h,04eh,000h,054h,02fh,04eh,001h,04dh,035h,04dh,036h,0ffh	; 31b8
; 1, _ _: AT 26; EQ 14,3; WINDOW 0; PICTURE 48; WINDOW 1; MES 57
	defb 000h,01ah,00dh,00eh,003h,04eh,000h,054h,030h,04eh,001h,04dh,039h,0ffh	; 31c8
; 1, _ _: AT 26; EQ 101,4; EQ 14,3; SET 101; MESSAGE 67; MES 98; MES 69; PLACE 3,18
	defb 000h,01ah,00dh,065h,004h,00dh,00eh,003h,02fh,065h,026h,043h,04dh,062h,04dh,045h	; 31d6
	defb 02eh,003h,012h,0ffh	; 31e6
; 1, _ _: EQ 101,4; PLUS 100,1; EQ 100,2; CLEAR 100
	defb 00dh,065h,004h,031h,064h,001h,00dh,064h,002h,030h,064h,0ffh	; 31ea
; 1, _ _: EQ 101,4; ZERO 100; NOTAT 26; NEWLINE; MES 98; MES 68
	defb 00dh,065h,004h,00bh,064h,001h,01ah,034h,04dh,062h,04dh,044h,0ffh	; 31f6
; 1, _ _: EQ 101,4; EQ 100,1; NOTAT 26; MES 67
	defb 00dh,065h,004h,00dh,064h,001h,001h,01ah,04dh,043h,0ffh	; 3203
; 1, _ _: AT 12; LT 102,255; MES 60
	defb 000h,00ch,00fh,066h,0ffh,04dh,03ch,0ffh	; 320e
; 1, _ _: AT 12; EQ 102,255; SYSMESS 48
	defb 000h,00ch,00dh,066h,0ffh,036h,030h,0ffh	; 3216
; 1, _ _: AT 30; WINDOW 7; CLS; PRINTAT 8,5
	defb 000h,01eh,04eh,007h,01dh,063h,008h,005h,0ffh	; 321e
; 1, _ _: AT 30; MESSAGE 47; PRINTAT 12,5
	defb 000h,01eh,026h,02fh,063h,00ch,005h,0ffh	; 3227
; 1, _ _: AT 30; CARRIED 2; CARRIED 5; MESSAGE 50
	defb 000h,01eh,008h,002h,008h,005h,026h,032h,0ffh	; 322f
; 1, _ _: AT 30; CARRIED 2; CARRIED 4; MESSAGE 49
	defb 000h,01eh,008h,002h,008h,004h,026h,031h,0ffh	; 3238
; 1, _ _: AT 30; CARRIED 0; CARRIED 5; MESSAGE 48
	defb 000h,01eh,008h,000h,008h,005h,026h,030h,0ffh	; 3241
; 1, _ _: AT 30; CARRIED 0; CARRIED 4; MESSAGE 51
	defb 000h,01eh,008h,000h,008h,004h,026h,033h,0ffh	; 324a
; 1, _ _: AT 30; PRINTAT 19,0; END
	defb 000h,01eh,063h,013h,000h,015h,0ffh	; 3253
; 1, _ _: NEWLINE; ZERO 0; ABSENT 0; LISTOBJ; ZERO 40; WINDOW 0; PICTURE 27; WINDOW 1
	defb 034h,00bh,000h,005h,000h,03ch,00bh,028h,04eh,000h,054h,01bh,04eh,001h,0ffh	; 325a
; 1, _ _: PRESENT 0; LISTOBJ; ZERO 40; WINDOW 0; PICTURE 27; WINDOW 1
	defb 004h,000h,03ch,00bh,028h,04eh,000h,054h,01bh,04eh,001h,0ffh	; 3269
; 1, _ _: AT 29; CLS; TURNS; END
	defb 000h,01dh,01dh,01bh,015h,0ffh	; 3275

; ----- proceso 1: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_1:
; _ _
	defb 0ffh,0ffh,08dh,030h	; 327b
; _ _
	defb 0ffh,0ffh,094h,030h	; 327f
; _ _
	defb 0ffh,0ffh,0a0h,030h	; 3283
; _ _
	defb 0ffh,0ffh,0a9h,030h	; 3287
; _ _
	defb 0ffh,0ffh,0b0h,030h	; 328b
; _ _
	defb 0ffh,0ffh,0bbh,030h	; 328f
; _ _
	defb 0ffh,0ffh,0ffh,030h	; 3293
; _ _
	defb 0ffh,0ffh,00bh,031h	; 3297
; _ _
	defb 0ffh,0ffh,013h,031h	; 329b
; _ _
	defb 0ffh,0ffh,01fh,031h	; 329f
; _ _
	defb 0ffh,0ffh,027h,031h	; 32a3
; _ _
	defb 0ffh,0ffh,02bh,031h	; 32a7
; _ _
	defb 0ffh,0ffh,033h,031h	; 32ab
; _ _
	defb 0ffh,0ffh,03bh,031h	; 32af
; _ _
	defb 0ffh,0ffh,044h,031h	; 32b3
; _ _
	defb 0ffh,0ffh,04ch,031h	; 32b7
; _ _
	defb 0ffh,0ffh,054h,031h	; 32bb
; _ _
	defb 0ffh,0ffh,05ch,031h	; 32bf
; _ _
	defb 0ffh,0ffh,065h,031h	; 32c3
; _ _
	defb 0ffh,0ffh,06eh,031h	; 32c7
; _ _
	defb 0ffh,0ffh,077h,031h	; 32cb
; S _
	defb 002h,0ffh,089h,031h	; 32cf
; _ _
	defb 0ffh,0ffh,094h,031h	; 32d3
; _ _
	defb 0ffh,0ffh,0a6h,031h	; 32d7
; _ _
	defb 0ffh,0ffh,0b8h,031h	; 32db
; _ _
	defb 0ffh,0ffh,0c8h,031h	; 32df
; _ _
	defb 0ffh,0ffh,0d6h,031h	; 32e3
; _ _
	defb 0ffh,0ffh,0eah,031h	; 32e7
; _ _
	defb 0ffh,0ffh,0f6h,031h	; 32eb
; _ _
	defb 0ffh,0ffh,003h,032h	; 32ef
; _ _
	defb 0ffh,0ffh,00eh,032h	; 32f3
; _ _
	defb 0ffh,0ffh,016h,032h	; 32f7
; _ _
	defb 0ffh,0ffh,01eh,032h	; 32fb
; _ _
	defb 0ffh,0ffh,027h,032h	; 32ff
; _ _
	defb 0ffh,0ffh,02fh,032h	; 3303
; _ _
	defb 0ffh,0ffh,038h,032h	; 3307
; _ _
	defb 0ffh,0ffh,041h,032h	; 330b
; _ _
	defb 0ffh,0ffh,04ah,032h	; 330f
; _ _
	defb 0ffh,0ffh,053h,032h	; 3313
; _ _
	defb 0ffh,0ffh,05ah,032h	; 3317
; _ _
	defb 0ffh,0ffh,069h,032h	; 331b
; _ _
	defb 0ffh,0ffh,075h,032h	; 331f
; fin del proceso 1
	defb 000h,000h	; 3323
; 2, _ _: EQ 5,1; MESSAGE 5; LET 5,4; DONE
	defb 00dh,005h,001h,026h,005h,033h,005h,004h,016h,0ffh	; 3325
; 2, _ _: AT 12; EQ 102,4; PAUSE 100; MESSAGE 3; PAUSE 150; MESSAGE 65; SET 102; LET 5,4; DONE
	defb 000h,00ch,00dh,066h,004h,023h,064h,026h,003h,023h,096h,026h,041h,02fh,066h,033h	; 332f
	defb 005h,004h,016h,0ffh	; 333f

; ----- proceso 2: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_2:
; _ _
	defb 0ffh,0ffh,025h,033h	; 3343
; _ _
	defb 0ffh,0ffh,02fh,033h	; 3347
; fin del proceso 2
	defb 000h,000h	; 334b
; 3, AYUDA _: NOTZERO 5; MESSAGE 96; DONE
	defb 00ch,005h,026h,060h,016h,0ffh	; 334d
; 3, AYUDA _: AT 11; ABSENT 0; MESSAGE 8; DONE
	defb 000h,00bh,005h,000h,026h,008h,016h,0ffh	; 3353
; 3, AYUDA _: ATGT 12; ATLT 16; MESSAGE 9; DONE
	defb 002h,00ch,003h,010h,026h,009h,016h,0ffh	; 335b
; 3, AYUDA _: AT 26; EQ 14,0; MESSAGE 10; DONE
	defb 000h,01ah,00dh,00eh,000h,026h,00ah,016h,0ffh	; 3363
; 3, AYUDA _: AT 26; EQ 14,3; MESSAGE 119; DONE
	defb 000h,01ah,00dh,00eh,003h,026h,077h,016h,0ffh	; 336c
; 3, AYUDA _: AT 23; MESSAGE 36; DONE
	defb 000h,017h,026h,024h,016h,0ffh	; 3375
; 3, AYUDA _: AT 20; NOTCARR 0; MESSAGE 8; DONE
	defb 000h,014h,009h,000h,026h,008h,016h,0ffh	; 337b
; 3, _ _: CHANCE 10; MESSAGE 36
	defb 00ah,00ah,026h,024h,0ffh	; 3383
; 3, _ _: MESSAGE 11
	defb 026h,00bh,0ffh	; 3388

; ----- proceso 3: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_3:
; AYUDA _
	defb 00fh,0ffh,04dh,033h	; 338b
; AYUDA _
	defb 00fh,0ffh,053h,033h	; 338f
; AYUDA _
	defb 00fh,0ffh,05bh,033h	; 3393
; AYUDA _
	defb 00fh,0ffh,063h,033h	; 3397
; AYUDA _
	defb 00fh,0ffh,06ch,033h	; 339b
; AYUDA _
	defb 00fh,0ffh,075h,033h	; 339f
; AYUDA _
	defb 00fh,0ffh,07bh,033h	; 33a3
; _ _
	defb 0ffh,0ffh,083h,033h	; 33a7
; _ _
	defb 0ffh,0ffh,088h,033h	; 33ab
; fin del proceso 3
	defb 000h,000h	; 33af
; 4, EX ESTRU: AT 22; MESSAGE 132; DONE
	defb 000h,016h,026h,084h,016h,0ffh	; 33b1
; 4, EX CAMIN: AT 21; MESSAGE 131; DONE
	defb 000h,015h,026h,083h,016h,0ffh	; 33b7
; 4, EX LáMPA: CARRIED 2; MESSAGE 16; DONE
	defb 008h,002h,026h,010h,016h,0ffh	; 33bd
; 4, EX LáMPA: CARRIED 0; MESSAGE 15; DONE
	defb 008h,000h,026h,00fh,016h,0ffh	; 33c3
; 4, EX MONED: CARRIED 1; MESSAGE 17; DONE
	defb 008h,001h,026h,011h,016h,0ffh	; 33c9
; 4, EX TORTI: CARRIED 3; MESSAGE 19; DONE
	defb 008h,003h,026h,013h,016h,0ffh	; 33cf
; 4, EX BOTAS: CARRIED 8; MESSAGE 133; DONE
	defb 008h,008h,026h,085h,016h,0ffh	; 33d5
; 4, EX BOTEL: CARRIED 4; MESSAGE 20; DONE
	defb 008h,004h,026h,014h,016h,0ffh	; 33db
; 4, EX BOTEL: CARRIED 5; MESSAGE 124; DONE
	defb 008h,005h,026h,07ch,016h,0ffh	; 33e1
; 4, EX LLAVE: CARRIED 6; MESSAGE 21; DONE
	defb 008h,006h,026h,015h,016h,0ffh	; 33e7
; 4, EX BATER: CARRIED 7; MESSAGE 22; DONE
	defb 008h,007h,026h,016h,016h,0ffh	; 33ed
; 4, EX CABAÑ: AT 3; MESSAGE 23; DONE
	defb 000h,003h,026h,017h,016h,0ffh	; 33f3
; 4, EX CABAÑ: AT 26; MESSAGE 123; DONE
	defb 000h,01ah,026h,07bh,016h,0ffh	; 33f9
; 4, EX BOCA: AT 10; MESSAGE 122; DONE
	defb 000h,00ah,026h,07ah,016h,0ffh	; 33ff
; 4, EX AGUA: AT 11; PRESENT 0; MES 6; PAUSE 150; MESSAGE 12; DONE
	defb 000h,00bh,004h,000h,04dh,006h,023h,096h,026h,00ch,016h,0ffh	; 3405
; 4, EX AGUA: AT 11; PRESENT 0; ZERO 12; MES 6; PAUSE 150; MESSAGE 7; CREATE 1; SET 12; DONE
	defb 000h,00bh,004h,000h,00bh,00ch,04dh,006h,023h,096h,026h,007h,02ch,001h,02fh,00ch	; 3411
	defb 016h,0ffh	; 3421
; 4, EX AGUA: AT 3; MESSAGE 121; DONE
	defb 000h,003h,026h,079h,016h,0ffh	; 3423
; 4, EX AGUA: AT 24; MESSAGE 121; DONE
	defb 000h,018h,026h,079h,016h,0ffh	; 3429
; 4, EX AGUA: AT 25; MESSAGE 121; DONE
	defb 000h,019h,026h,079h,016h,0ffh	; 342f
; 4, EX áRBOL: AT 3; MESSAGE 26; DONE
	defb 000h,003h,026h,01ah,016h,0ffh	; 3435
; 4, EX áRBOL: AT 6; MESSAGE 26; DONE
	defb 000h,006h,026h,01ah,016h,0ffh	; 343b
; 4, EX áRBOL: AT 8; MESSAGE 26; DONE
	defb 000h,008h,026h,01ah,016h,0ffh	; 3441
; 4, EX áRBOL: AT 17; LT 103,2; MESSAGE 72; LET 103,1; DONE
	defb 000h,011h,00fh,067h,002h,026h,048h,033h,067h,001h,016h,0ffh	; 3447
; 4, EX áRBOL: AT 16; MESSAGE 126; DONE
	defb 000h,010h,026h,07eh,016h,0ffh	; 3453
; 4, EX áRBOL: ATGT 12; ATLT 24; MESSAGE 26; DONE
	defb 002h,00ch,003h,018h,026h,01ah,016h,0ffh	; 3459
; 4, EX VOLCA: ATGT 5; ATLT 10; MESSAGE 27; DONE
	defb 002h,005h,003h,00ah,026h,01bh,016h,0ffh	; 3461
; 4, EX LAVA: AT 6; MESSAGE 28; DONE
	defb 000h,006h,026h,01ch,016h,0ffh	; 3469
; 4, EX PRECI: AT 9; MESSAGE 28; DONE
	defb 000h,009h,026h,01ch,016h,0ffh	; 346f
; 4, EX ENANO: AT 12; LT 102,255; MESSAGE 79; DONE
	defb 000h,00ch,00fh,066h,0ffh,026h,04fh,016h,0ffh	; 3475
; 4, EX HABIT: AT 10; DESC
	defb 000h,00ah,013h,0ffh	; 347e
; 4, EX VENTA: AT 10; MESSAGE 30; DONE
	defb 000h,00ah,026h,01eh,016h,0ffh	; 3482
; 4, EX ESCAL: AT 10; MESSAGE 31; DONE
	defb 000h,00ah,026h,01fh,016h,0ffh	; 3488
; 4, EX ESCAL: AT 11; PRESENT 0; MESSAGE 32; DONE
	defb 000h,00bh,004h,000h,026h,020h,016h,0ffh	; 348e
; 4, EX CHARC: AT 11; PRESENT 0; ZERO 12; MES 6; PAUSE 100; MESSAGE 7; CREATE 1; DONE
	defb 000h,00bh,004h,000h,00bh,00ch,04dh,006h,023h,064h,026h,007h,02ch,001h,016h,0ffh	; 3496
; 4, EX CHARC: AT 11; PRESENT 0; MES 6; PAUSE 100; MESSAGE 12; DONE
	defb 000h,00bh,004h,000h,04dh,006h,023h,064h,026h,00ch,016h,0ffh	; 34a6
; 4, EX ESPIR: AT 23; MESSAGE 33; DONE
	defb 000h,017h,026h,021h,016h,0ffh	; 34b2
; 4, EX MESA: AT 18; MESSAGE 34; DONE
	defb 000h,012h,026h,022h,016h,0ffh	; 34b8
; 4, EX SILLA: AT 18; MESSAGE 34; DONE
	defb 000h,012h,026h,022h,016h,0ffh	; 34be
; 4, EX GRIET: AT 25; MESSAGE 37; DONE
	defb 000h,019h,026h,025h,016h,0ffh	; 34c4
; 4, EX PUERT: AT 26; LT 14,2; MESSAGE 38; DONE
	defb 000h,01ah,00fh,00eh,002h,026h,026h,016h,0ffh	; 34ca
; 4, EX BARRO: AT 26; LT 14,2; MESSAGE 38; DONE
	defb 000h,01ah,00fh,00eh,002h,026h,026h,016h,0ffh	; 34d3
; 4, EX CASCA: AT 28; MESSAGE 39; DONE
	defb 000h,01ch,026h,027h,016h,0ffh	; 34dc
; 4, _ CARTE: AT 18; MESSAGE 13; DONE
	defb 000h,012h,026h,00dh,016h,0ffh	; 34e2
; 4, EX ELFIT: AT 20; CARRIED 0; EQ 101,2; MESSAGE 63; LET 101,3; DONE
	defb 000h,014h,008h,000h,00dh,065h,002h,026h,03fh,033h,065h,003h,016h,0ffh	; 34e8
; 4, EX ELFIT: AT 20; EQ 101,2; MESSAGE 64; DONE
	defb 000h,014h,00dh,065h,002h,026h,040h,016h,0ffh	; 34f6
; 4, EX BRILL: AT 17; LT 103,2; MESSAGE 72; LET 103,1; DONE
	defb 000h,011h,00fh,067h,002h,026h,048h,033h,067h,001h,016h,0ffh	; 34ff
; 4, EX _: MESSAGE 14; DONE
	defb 026h,00eh,016h,0ffh	; 350b

; ----- proceso 4: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_4:
; EX ESTRU
	defb 01eh,072h,0b1h,033h	; 350f
; EX CAMIN
	defb 01eh,042h,0b7h,033h	; 3513
; EX LáMPA
	defb 01eh,032h,0bdh,033h	; 3517
; EX LáMPA
	defb 01eh,032h,0c3h,033h	; 351b
; EX MONED
	defb 01eh,033h,0c9h,033h	; 351f
; EX TORTI
	defb 01eh,034h,0cfh,033h	; 3523
; EX BOTAS
	defb 01eh,065h,0d5h,033h	; 3527
; EX BOTEL
	defb 01eh,035h,0dbh,033h	; 352b
; EX BOTEL
	defb 01eh,035h,0e1h,033h	; 352f
; EX LLAVE
	defb 01eh,036h,0e7h,033h	; 3533
; EX BATER
	defb 01eh,037h,0edh,033h	; 3537
; EX CABAÑ
	defb 01eh,038h,0f3h,033h	; 353b
; EX CABAÑ
	defb 01eh,038h,0f9h,033h	; 353f
; EX BOCA
	defb 01eh,06fh,0ffh,033h	; 3543
; EX AGUA
	defb 01eh,039h,005h,034h	; 3547
; EX AGUA
	defb 01eh,039h,011h,034h	; 354b
; EX AGUA
	defb 01eh,039h,023h,034h	; 354f
; EX AGUA
	defb 01eh,039h,029h,034h	; 3553
; EX AGUA
	defb 01eh,039h,02fh,034h	; 3557
; EX áRBOL
	defb 01eh,03ah,035h,034h	; 355b
; EX áRBOL
	defb 01eh,03ah,03bh,034h	; 355f
; EX áRBOL
	defb 01eh,03ah,041h,034h	; 3563
; EX áRBOL
	defb 01eh,03ah,047h,034h	; 3567
; EX áRBOL
	defb 01eh,03ah,053h,034h	; 356b
; EX áRBOL
	defb 01eh,03ah,059h,034h	; 356f
; EX VOLCA
	defb 01eh,03eh,061h,034h	; 3573
; EX LAVA
	defb 01eh,03fh,069h,034h	; 3577
; EX PRECI
	defb 01eh,043h,06fh,034h	; 357b
; EX ENANO
	defb 01eh,044h,075h,034h	; 357f
; EX HABIT
	defb 01eh,045h,07eh,034h	; 3583
; EX VENTA
	defb 01eh,049h,082h,034h	; 3587
; EX ESCAL
	defb 01eh,04ah,088h,034h	; 358b
; EX ESCAL
	defb 01eh,04ah,08eh,034h	; 358f
; EX CHARC
	defb 01eh,04bh,096h,034h	; 3593
; EX CHARC
	defb 01eh,04bh,0a6h,034h	; 3597
; EX ESPIR
	defb 01eh,04eh,0b2h,034h	; 359b
; EX MESA
	defb 01eh,052h,0b8h,034h	; 359f
; EX SILLA
	defb 01eh,053h,0beh,034h	; 35a3
; EX GRIET
	defb 01eh,057h,0c4h,034h	; 35a7
; EX PUERT
	defb 01eh,059h,0cah,034h	; 35ab
; EX BARRO
	defb 01eh,05ah,0d3h,034h	; 35af
; EX CASCA
	defb 01eh,05ch,0dch,034h	; 35b3
; _ CARTE
	defb 0ffh,05dh,0e2h,034h	; 35b7
; EX ELFIT
	defb 01eh,068h,0e8h,034h	; 35bb
; EX ELFIT
	defb 01eh,068h,0f6h,034h	; 35bf
; EX BRILL
	defb 01eh,06bh,0ffh,034h	; 35c3
; EX _
	defb 01eh,0ffh,00bh,035h	; 35c7
; fin del proceso 4
	defb 000h,000h	; 35cb
; 5, _ _: PAUSE 150; PAUSE 150; GOTO 29; DESC
	defb 023h,096h,023h,096h,025h,01dh,013h,0ffh	; 35cd

; ----- proceso 5: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_5:
; _ _
	defb 0ffh,0ffh,0cdh,035h	; 35d5
; fin del proceso 5
	defb 000h,000h	; 35d9
; 6, _ _: MESSAGE 29; PAUSE 150; MESSAGE 43; PAUSE 150; MESSAGE 40; PROCESS 5
	defb 026h,01dh,023h,096h,026h,02bh,023h,096h,026h,028h,04bh,005h,0ffh	; 35db

; ----- proceso 6: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_6:
; _ _
	defb 0ffh,0ffh,0dbh,035h	; 35e8
; fin del proceso 6
	defb 000h,000h	; 35ec
; 7, _ _: MESSAGE 41; PAUSE 150; MESSAGE 42; PAUSE 150; MESSAGE 43; PROCESS 5
	defb 026h,029h,023h,096h,026h,02ah,023h,096h,026h,02bh,04bh,005h,0ffh	; 35ee

; ----- proceso 7: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_7:
; _ _
	defb 0ffh,0ffh,0eeh,035h	; 35fb
; fin del proceso 7
	defb 000h,000h	; 35ff
; 8, _ _: MESSAGE 41; PAUSE 150; MESSAGE 44; PAUSE 150; MESSAGE 43; PROCESS 5
	defb 026h,029h,023h,096h,026h,02ch,023h,096h,026h,02bh,04bh,005h,0ffh	; 3601

; ----- proceso 8: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_8:
; _ _
	defb 0ffh,0ffh,001h,036h	; 360e
; fin del proceso 8
	defb 000h,000h	; 3612
; 9, _ _: PARSE; NOTEQ 101,3; MESSAGE 97; DONE
	defb 049h,04fh,065h,003h,026h,061h,016h,0ffh	; 3614
; 9, _ _: EQ 101,3; ZERO 104; MESSAGE 67; SET 104; DONE
	defb 00dh,065h,003h,00bh,068h,026h,043h,02fh,068h,016h,0ffh	; 361c
; 9, AYUDA _: MESSAGE 76; DONE
	defb 026h,04ch,016h,0ffh	; 3627
; 9, CAPUL _: LET 33,96
	defb 033h,021h,060h,0ffh	; 362b
; 9, CABRó _: LET 101,3; NOTAT 20; MESSAGE 70; DONE
	defb 033h,065h,003h,001h,014h,026h,046h,016h,0ffh	; 362f
; 9, CABRó _: MESSAGE 59; DONE
	defb 026h,03bh,016h,0ffh	; 3638
; 9, _ ESTáS: MESSAGE 67; DONE
	defb 026h,043h,016h,0ffh	; 363c
; 9, _ CABAÑ: MESSAGE 75; DONE
	defb 026h,04bh,016h,0ffh	; 3640
; 9, _ SíGUE: LET 101,4; OK
	defb 033h,065h,004h,017h,0ffh	; 3644
; 9, _ LLAMA: MESSAGE 74; DONE
	defb 026h,04ah,016h,0ffh	; 3649
; 9, _ HOLA: MESSAGE 137; DONE
	defb 026h,089h,016h,0ffh	; 364d
; 9, _ _: MESSAGE 66; DONE
	defb 026h,042h,016h,0ffh	; 3651

; ----- proceso 9: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_9:
; _ _
	defb 0ffh,0ffh,014h,036h	; 3655
; _ _
	defb 0ffh,0ffh,01ch,036h	; 3659
; AYUDA _
	defb 00fh,0ffh,027h,036h	; 365d
; CAPUL _
	defb 05fh,0ffh,02bh,036h	; 3661
; CABRó _
	defb 060h,0ffh,02fh,036h	; 3665
; CABRó _
	defb 060h,0ffh,038h,036h	; 3669
; _ ESTáS
	defb 0ffh,012h,03ch,036h	; 366d
; _ CABAÑ
	defb 0ffh,038h,040h,036h	; 3671
; _ SíGUE
	defb 0ffh,06ah,044h,036h	; 3675
; _ LLAMA
	defb 0ffh,06dh,049h,036h	; 3679
; _ HOLA
	defb 0ffh,073h,04dh,036h	; 367d
; _ _
	defb 0ffh,0ffh,051h,036h	; 3681
; fin del proceso 9
	defb 000h,000h	; 3685
; 10, _ _: PARSE; MESSAGE 97; DONE
	defb 049h,026h,061h,016h,0ffh	; 3687
; 10, AYUDA _: MESSAGE 66; DONE
	defb 026h,042h,016h,0ffh	; 368c
; 10, CAPUL _: PROCESS 11; DONE
	defb 04bh,00bh,016h,0ffh	; 3690
; 10, CABRó _: PROCESS 11; DONE
	defb 04bh,00bh,016h,0ffh	; 3694
; 10, _ ESTáS: MESSAGE 81; DONE
	defb 026h,051h,016h,0ffh	; 3698
; 10, _ LLAMA: MESSAGE 80; DONE
	defb 026h,050h,016h,0ffh	; 369c
; 10, _ HOLA: MESSAGE 137; DONE
	defb 026h,089h,016h,0ffh	; 36a0
; 10, _ _: MESSAGE 59; DONE
	defb 026h,03bh,016h,0ffh	; 36a4

; ----- proceso 10: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_10:
; _ _
	defb 0ffh,0ffh,087h,036h	; 36a8
; AYUDA _
	defb 00fh,0ffh,08ch,036h	; 36ac
; CAPUL _
	defb 05fh,0ffh,090h,036h	; 36b0
; CABRó _
	defb 060h,0ffh,094h,036h	; 36b4
; _ ESTáS
	defb 0ffh,012h,098h,036h	; 36b8
; _ LLAMA
	defb 0ffh,06dh,09ch,036h	; 36bc
; _ HOLA
	defb 0ffh,073h,0a0h,036h	; 36c0
; _ _
	defb 0ffh,0ffh,0a4h,036h	; 36c4
; fin del proceso 10
	defb 000h,000h	; 36c8
; 11, _ _: SET 102; MESSAGE 82; PAUSE 100; MES 83; PAUSE 200; MESSAGE 84; PAUSE 200; PROCESS 6; OK
	defb 02fh,066h,026h,052h,023h,064h,04dh,053h,023h,0c8h,026h,054h,023h,0c8h,04bh,006h	; 36ca
	defb 017h,0ffh	; 36da

; ----- proceso 11: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_11:
; _ _
	defb 0ffh,0ffh,0cah,036h	; 36dc
; fin del proceso 11
	defb 000h,000h	; 36e0
DATA_proceso_12:
; fin del proceso 12
	defb 000h,000h	; 36e2
; 13, _ _: CLEAR 201; LET 200,101; PROCESS 16; PROCESS 14; GT 201,1; MES 117
	defb 030h,0c9h,033h,0c8h,065h,04bh,010h,04bh,00eh,00eh,0c9h,001h,04dh,075h,0ffh	; 36e4
; 13, _ _: EQ 201,1; MES 118
	defb 00dh,0c9h,001h,04dh,076h,0ffh	; 36f3
; 13, _ _: MES @200; MESSAGE 115
	defb 0cdh,0c8h,026h,073h,0ffh	; 36f9

; ----- proceso 13: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_13:
; _ _
	defb 0ffh,0ffh,0e4h,036h	; 36fe
; _ _
	defb 0ffh,0ffh,0f3h,036h	; 3702
; _ _
	defb 0ffh,0ffh,0f9h,036h	; 3706
; fin del proceso 13
	defb 000h,000h	; 370a
; 14, _ _: COPYFF 38,202; MOVE 202; PROCESS 15
	defb 03bh,026h,0cah,06ah,0cah,04bh,00fh,0ffh	; 370c
; 14, _ _: PLUS 33,1; LT 33,13; REDO
	defb 031h,021h,001h,00fh,021h,00dh,06ch,0ffh	; 3714

; ----- proceso 14: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_14:
; _ _
	defb 0ffh,0ffh,00ch,037h	; 371c
; _ _
	defb 0ffh,0ffh,014h,037h	; 3720
; fin del proceso 14
	defb 000h,000h	; 3724
; 15, _ _: EQ 201,1; MES 114
	defb 00dh,0c9h,001h,04dh,072h,0ffh	; 3726
; 15, _ _: GT 201,1; MES 116
	defb 00eh,0c9h,001h,04dh,074h,0ffh	; 372c
; 15, _ _: NOTZERO 201; MES @200
	defb 00ch,0c9h,0cdh,0c8h,0ffh	; 3732
; 15, _ _: COPYFF 33,200; PLUS 200,100; PLUS 201,1
	defb 03bh,021h,0c8h,031h,0c8h,064h,031h,0c9h,001h,0ffh	; 3737

; ----- proceso 15: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_15:
; _ _
	defb 0ffh,0ffh,026h,037h	; 3741
; _ _
	defb 0ffh,0ffh,02ch,037h	; 3745
; _ _
	defb 0ffh,0ffh,032h,037h	; 3749
; _ _
	defb 0ffh,0ffh,037h,037h	; 374d
; fin del proceso 15
	defb 000h,000h	; 3751
; 16, _ _: LET 33,13; COPYFF 38,202; MOVE 202; PROCESS 15
	defb 033h,021h,00dh,03bh,026h,0cah,06ah,0cah,04bh,00fh,0ffh	; 3753
; 16, _ _: LET 33,2
	defb 033h,021h,002h,0ffh	; 375e

; ----- proceso 16: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_16:
; _ _
	defb 0ffh,0ffh,053h,037h	; 3762
; _ _
	defb 0ffh,0ffh,05eh,037h	; 3766
; fin del proceso 16
	defb 000h,000h	; 376a

; ===== LOS PROCESOS =====
DATA_procesos:
; donde empieza cada uno. La tabla no acaba aqui: tiene 17, y lo que falta no se copia de la cinta (el proceso 16 esta en 0x3762)
	defw 02ebbh,0327bh,03343h,0338bh,0350fh,035d5h,035e8h,035fbh	; 376c
	defw 0360eh,03655h,036a8h,036dch,036e2h,036feh,0371ch,03741h	; 377c
	defb 062h	; 378c
