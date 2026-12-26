; ==========================================================================
; LA AVENTURA ORIGINAL - MSX (Dinamic) - la base de datos de la segunda parte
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
; cuantos hay: objetos 30, localidades 109, mensajes 163, mensajes del sistema 63 y procesos 21
	defb 01eh,06dh,0a3h,03fh,015h	; 0103
; donde esta: letras
	defw 007feh	; 0108
; donde esta: procesos
	defw 04f5dh	; 010a
; donde esta: textos de objetos
	defw 02a87h	; 010c
; donde esta: textos de localidades
	defw 03944h	; 010e
; donde esta: textos de mensajes
	defw 026b9h	; 0110
; donde esta: textos de sistema
	defw 00c73h	; 0112
; donde esta: conexiones
	defw 03bf7h	; 0114
; donde esta: vocabulario
	defw 00120h	; 0116
; donde esta: donde
	defw 03d2bh	; 0118
; donde esta: nombres
	defw 03cd1h	; 011a
; donde esta: pesos
	defw 03d0dh	; 011c
; donde esta: el final
	defw 04f87h	; 011e

; ===== EL VOCABULARIO: cinco letras (al reves de bits), numero y clase =====
DATA_vocabulario:
; ABAJO: verbo 10
	defb 0beh,0bdh,0beh,0b5h,0b0h,00ah,000h	; 0120
; ABAND: verbo 103
	defb 0beh,0bdh,0beh,0b1h,0bbh,067h,000h	; 0127
; ABRIR: verbo 18
	defb 0beh,0bdh,0adh,0b6h,0adh,012h,000h	; 012e
; ABRO: verbo 18
	defb 0beh,0bdh,0adh,0b0h,0dfh,012h,000h	; 0135
; ACEIT: verbo 45
	defb 0beh,0bch,0bah,0b6h,0abh,02dh,000h	; 013c
; AD: verbo 120
	defb 0beh,0bbh,0dfh,0dfh,0dfh,078h,000h	; 0143
; AGARR: verbo 20
	defb 0beh,0b8h,0beh,0adh,0adh,014h,000h	; 014a
; AGITA: verbo 81
	defb 0beh,0b8h,0b6h,0abh,0beh,051h,000h	; 0151
; AGITO: verbo 81
	defb 0beh,0b8h,0b6h,0abh,0b0h,051h,000h	; 0158
; AGUA: nombre 94
	defb 0beh,0b8h,0aah,0beh,0dfh,05eh,002h	; 015f
; ALFOM: nombre 65
	defb 0beh,0b3h,0b9h,0b0h,0b2h,041h,002h	; 0166
; ALMEJ: nombre 85
	defb 0beh,0b3h,0b2h,0bah,0b5h,055h,002h	; 016d
; ALMOH: nombre 58
	defb 0beh,0b3h,0b2h,0b0h,0b7h,03ah,002h	; 0174
; ALUMB: verbo 30
	defb 0beh,0b3h,0aah,0b2h,0bdh,01eh,000h	; 017b
; APAGA: verbo 24
	defb 0beh,0afh,0beh,0b8h,0beh,018h,000h	; 0182
; APAGO: verbo 24
	defb 0beh,0afh,0beh,0b8h,0b0h,018h,000h	; 0189
; APART: verbo 78
	defb 0beh,0afh,0beh,0adh,0abh,04eh,000h	; 0190
; ARRIB: verbo 9
	defb 0beh,0adh,0adh,0b6h,0bdh,009h,000h	; 0197
; ASOMO: verbo 39
	defb 0beh,0ach,0b0h,0b2h,0b0h,027h,000h	; 019e
; ASUST: verbo 87
	defb 0beh,0ach,0aah,0ach,0abh,057h,000h	; 01a5
; ATACA: verbo 87
	defb 0beh,0abh,0beh,0bch,0beh,057h,000h	; 01ac
; ATACO: verbo 87
	defb 0beh,0abh,0beh,0bch,0b0h,057h,000h	; 01b3
; ATRAP: verbo 20
	defb 0beh,0abh,0adh,0beh,0afh,014h,000h	; 01ba
; AYUDA: verbo 15
	defb 0beh,0a6h,0aah,0bbh,0beh,00fh,000h	; 01c1
; BAÑAR: verbo 101
	defb 0bdh,0beh,0e4h,0beh,0adh,065h,000h	; 01c8
; BAÑO: verbo 101
	defb 0bdh,0beh,0e4h,0b0h,0dfh,065h,000h	; 01cf
; BAJAR: verbo 10
	defb 0bdh,0beh,0b5h,0beh,0adh,00ah,000h	; 01d6
; BAJO: verbo 10
	defb 0bdh,0beh,0b5h,0b0h,0dfh,00ah,000h	; 01dd
; BARRA: nombre 62
	defb 0bdh,0beh,0adh,0adh,0beh,03eh,002h	; 01e4
; BARRO: nombre 56
	defb 0bdh,0beh,0adh,0adh,0b0h,038h,002h	; 01eb
; BATER: nombre 55
	defb 0bdh,0beh,0abh,0bah,0adh,037h,002h	; 01f2
; BATRA: verbo 41
	defb 0bdh,0beh,0abh,0adh,0beh,029h,000h	; 01f9
; BEBER: verbo 40
	defb 0bdh,0bah,0bdh,0bah,0adh,028h,000h	; 0200
; BEBO: verbo 40
	defb 0bdh,0bah,0bdh,0b0h,0dfh,028h,000h	; 0207
; BICHO: nombre 86
	defb 0bdh,0b6h,0bch,0b7h,0b0h,056h,002h	; 020e
; BOTEL: nombre 53
	defb 0bdh,0b0h,0abh,0bah,0b3h,035h,002h	; 0215
; BROTE: nombre 90
	defb 0bdh,0adh,0b0h,0abh,0bah,05ah,002h	; 021c
; BUSCA: verbo 114
	defb 0bdh,0aah,0ach,0bch,0beh,072h,000h	; 0223
; BUSCO: verbo 114
	defb 0bdh,0aah,0ach,0bch,0b0h,072h,000h	; 022a
; CABRO: verbo 96
	defb 0bch,0beh,0bdh,0adh,0b0h,060h,000h	; 0231
; CACA: nombre 119
	defb 0bch,0beh,0bch,0beh,0dfh,077h,002h	; 0238
; CADEN: nombre 69
	defb 0bch,0beh,0bbh,0bah,0b1h,045h,002h	; 023f
; CANTO: nombre 46
	defb 0bch,0beh,0b1h,0abh,0b0h,02eh,002h	; 0246
; CAPUL: verbo 95
	defb 0bch,0beh,0afh,0aah,0b3h,05fh,000h	; 024d
; CARGA: verbo 27
	defb 0bch,0beh,0adh,0b8h,0beh,01bh,000h	; 0254
; CARTE: nombre 77
	defb 0bch,0beh,0adh,0abh,0bah,04dh,002h	; 025b
; CAZAR: verbo 20
	defb 0bch,0beh,0a5h,0beh,0adh,014h,000h	; 0262
; CAZO: verbo 20
	defb 0bch,0beh,0a5h,0b0h,0dfh,014h,000h	; 0269
; CERRA: verbo 19
	defb 0bch,0bah,0adh,0adh,0beh,013h,000h	; 0270
; CHARC: nombre 45
	defb 0bch,0b7h,0beh,0adh,0bch,02dh,002h	; 0277
; CIERR: verbo 19
	defb 0bch,0b6h,0bah,0adh,0adh,013h,000h	; 027e
; COGE: verbo 20
	defb 0bch,0b0h,0b8h,0bah,0dfh,014h,000h	; 0285
; COGEL: verbo 108
	defb 0bch,0b0h,0b8h,0bah,0b3h,06ch,000h	; 028c
; COGER: verbo 20
	defb 0bch,0b0h,0b8h,0bah,0adh,014h,000h	; 0293
; COJER: verbo 109
	defb 0bch,0b0h,0b5h,0bah,0adh,06dh,000h	; 029a
; COJO: verbo 20
	defb 0bch,0b0h,0b5h,0b0h,0dfh,014h,000h	; 02a1
; COMER: verbo 38
	defb 0bch,0b0h,0b2h,0bah,0adh,026h,000h	; 02a8
; COMO: verbo 38
	defb 0bch,0b0h,0b2h,0b0h,0dfh,026h,000h	; 02af
; CRUZA: verbo 104
	defb 0bch,0adh,0aah,0a5h,0beh,068h,000h	; 02b6
; CRUZO: verbo 104
	defb 0bch,0adh,0aah,0a5h,0b0h,068h,000h	; 02bd
; CUADR: nombre 77
	defb 0bch,0aah,0beh,0bbh,0adh,04dh,002h	; 02c4
; CULO: verbo 96
	defb 0bch,0aah,0b3h,0b0h,0dfh,060h,000h	; 02cb
; D: verbo 47
	defb 0bbh,0dfh,0dfh,0dfh,0dfh,02fh,000h	; 02d2
; DAR: verbo 106
	defb 0bbh,0beh,0adh,0dfh,0dfh,06ah,000h	; 02d9
; DARLE: verbo 106
	defb 0bbh,0beh,0adh,0b3h,0bah,06ah,000h	; 02e0
; DECIR: verbo 32
	defb 0bbh,0bah,0bch,0b6h,0adh,020h,000h	; 02e7
; DEJA: verbo 21
	defb 0bbh,0bah,0b5h,0beh,0dfh,015h,000h	; 02ee
; DEJAR: verbo 21
	defb 0bbh,0bah,0b5h,0beh,0adh,015h,000h	; 02f5
; DEJO: verbo 21
	defb 0bbh,0bah,0b5h,0b0h,0dfh,015h,000h	; 02fc
; DESAT: verbo 21
	defb 0bbh,0bah,0ach,0beh,0abh,015h,000h	; 0303
; DESC: verbo 47
	defb 0bbh,0bah,0ach,0bch,0dfh,02fh,000h	; 030a
; DESCR: verbo 47
	defb 0bbh,0bah,0ach,0bch,0adh,02fh,000h	; 0311
; DESEN: verbo 21
	defb 0bbh,0bah,0ach,0bah,0b1h,015h,000h	; 0318
; DIAMA: nombre 61
	defb 0bbh,0b6h,0beh,0b2h,0beh,03dh,002h	; 031f
; DIGO: verbo 32
	defb 0bbh,0b6h,0b8h,0b0h,0dfh,020h,000h	; 0326
; DORMI: verbo 16
	defb 0bbh,0b0h,0adh,0b2h,0b6h,010h,000h	; 032d
; DOY: verbo 106
	defb 0bbh,0b0h,0a6h,0dfh,0dfh,06ah,000h	; 0334
; DRAGó: nombre 86
	defb 0bbh,0adh,0beh,0b8h,0e7h,056h,002h	; 033b
; DRAGO: nombre 86
	defb 0bbh,0adh,0beh,0b8h,0b0h,056h,002h	; 0342
; DUERM: verbo 16
	defb 0bbh,0aah,0bah,0adh,0b2h,010h,000h	; 0349
; E: nombre 3
	defb 0bah,0dfh,0dfh,0dfh,0dfh,003h,002h	; 0350
; ECHAR: verbo 33
	defb 0bah,0bch,0b7h,0beh,0adh,021h,000h	; 0357
; ECHO: verbo 33
	defb 0bah,0bch,0b7h,0b0h,0dfh,021h,000h	; 035e
; EMPUJ: verbo 17
	defb 0bah,0b2h,0afh,0aah,0b5h,011h,000h	; 0365
; ENCEN: verbo 23
	defb 0bah,0b1h,0bch,0bah,0b1h,017h,000h	; 036c
; ENCIE: verbo 23
	defb 0bah,0b1h,0bch,0b6h,0bah,017h,000h	; 0373
; ENTRA: verbo 11
	defb 0bah,0b1h,0abh,0adh,0beh,00bh,000h	; 037a
; ENTRO: verbo 11
	defb 0bah,0b1h,0abh,0adh,0b0h,00bh,000h	; 0381
; ESCUC: verbo 88
	defb 0bah,0ach,0bch,0aah,0bch,058h,000h	; 0388
; ESMER: nombre 71
	defb 0bah,0ach,0b2h,0bah,0adh,047h,002h	; 038f
; ESPEC: nombre 64
	defb 0bah,0ach,0afh,0bah,0bch,040h,002h	; 0396
; ESPEJ: nombre 120
	defb 0bah,0ach,0afh,0bah,0b5h,078h,002h	; 039d
; ESPER: verbo 16
	defb 0bah,0ach,0afh,0bah,0adh,010h,000h	; 03a4
; ESTE: nombre 3
	defb 0bah,0ach,0abh,0bah,0dfh,003h,002h	; 03ab
; EX: verbo 30
	defb 0bah,0a7h,0dfh,0dfh,0dfh,01eh,000h	; 03b2
; EXAM: verbo 30
	defb 0bah,0a7h,0beh,0b2h,0dfh,01eh,000h	; 03b9
; EXAMI: verbo 30
	defb 0bah,0a7h,0beh,0b2h,0b6h,01eh,000h	; 03c0
; FEE: verbo 92
	defb 0b9h,0bah,0bah,0dfh,0dfh,05ch,000h	; 03c7
; FIE: nombre 92
	defb 0b9h,0b6h,0bah,0dfh,0dfh,05ch,002h	; 03ce
; FIGUR: nombre 113
	defb 0b9h,0b6h,0b8h,0aah,0adh,071h,002h	; 03d5
; FIN: verbo 103
	defb 0b9h,0b6h,0b1h,0dfh,0dfh,067h,000h	; 03dc
; FISUR: nombre 115
	defb 0b9h,0b6h,0ach,0aah,0adh,073h,002h	; 03e3
; FOLLA: verbo 96
	defb 0b9h,0b0h,0b3h,0b3h,0beh,060h,000h	; 03ea
; GANCH: nombre 73
	defb 0b8h,0beh,0b1h,0bch,0b7h,049h,002h	; 03f1
; GARFI: nombre 73
	defb 0b8h,0beh,0adh,0b9h,0b6h,049h,002h	; 03f8
; GRABA: verbo 26
	defb 0b8h,0adh,0beh,0bdh,0beh,01ah,000h	; 03ff
; GRITA: verbo 32
	defb 0b8h,0adh,0b6h,0abh,0beh,020h,000h	; 0406
; GRITO: verbo 32
	defb 0b8h,0adh,0b6h,0abh,0b0h,020h,000h	; 040d
; GUáCH: verbo 44
	defb 0b8h,0aah,0eah,0bch,0b7h,02ch,000h	; 0414
; GUACH: verbo 44
	defb 0b8h,0aah,0beh,0bch,0b7h,02ch,000h	; 041b
; HABLA: verbo 32
	defb 0b7h,0beh,0bdh,0b3h,0beh,020h,000h	; 0422
; HABLO: verbo 32
	defb 0b7h,0beh,0bdh,0b3h,0b0h,020h,000h	; 0429
; HACHA: nombre 59
	defb 0b7h,0beh,0bch,0b7h,0beh,03bh,002h	; 0430
; HUESO: nombre 36
	defb 0b7h,0aah,0bah,0ach,0b0h,024h,002h	; 0437
; HUEVO: nombre 68
	defb 0b7h,0aah,0bah,0a9h,0b0h,044h,002h	; 043e
; I: nombre 14
	defb 0b6h,0dfh,0dfh,0dfh,0dfh,00eh,002h	; 0445
; IDIOT: verbo 95
	defb 0b6h,0bbh,0b6h,0b0h,0abh,05fh,000h	; 044c
; IMBEC: verbo 95
	defb 0b6h,0b2h,0bdh,0bah,0bch,05fh,000h	; 0453
; INTRO: verbo 100
	defb 0b6h,0b1h,0abh,0adh,0b0h,064h,000h	; 045a
; INVEN: nombre 14
	defb 0b6h,0b1h,0a9h,0bah,0b1h,00eh,002h	; 0461
; JARRó: nombre 72
	defb 0b5h,0beh,0adh,0adh,0e7h,048h,002h	; 0468
; JARRO: nombre 72
	defb 0b5h,0beh,0adh,0adh,0b0h,048h,002h	; 046f
; JAULA: nombre 56
	defb 0b5h,0beh,0aah,0b3h,0beh,038h,002h	; 0476
; JODE: verbo 96
	defb 0b5h,0b0h,0bbh,0bah,0dfh,060h,000h	; 047d
; JODER: verbo 96
	defb 0b5h,0b0h,0bbh,0bah,0adh,060h,000h	; 0484
; JOYA: nombre 63
	defb 0b5h,0b0h,0a6h,0beh,0dfh,03fh,002h	; 048b
; JUDIA: nombre 90
	defb 0b5h,0aah,0bbh,0b6h,0beh,05ah,002h	; 0492
; LáMPA: nombre 50
	defb 0b3h,0eah,0b2h,0afh,0beh,032h,002h	; 0499
; LAMPA: nombre 50
	defb 0b3h,0beh,0b2h,0afh,0beh,032h,002h	; 04a0
; LANZA: verbo 101
	defb 0b3h,0beh,0b1h,0a5h,0beh,065h,000h	; 04a7
; LANZO: verbo 101
	defb 0b3h,0beh,0b1h,0a5h,0b0h,065h,000h	; 04ae
; LEER: verbo 37
	defb 0b3h,0bah,0bah,0adh,0dfh,025h,000h	; 04b5
; LEERL: verbo 37
	defb 0b3h,0bah,0bah,0adh,0b3h,025h,000h	; 04bc
; LEO: verbo 37
	defb 0b3h,0bah,0b0h,0dfh,0dfh,025h,000h	; 04c3
; LINTE: nombre 50
	defb 0b3h,0b6h,0b1h,0abh,0bah,032h,002h	; 04ca
; LLAVE: nombre 54
	defb 0b3h,0b3h,0beh,0a9h,0bah,036h,002h	; 04d1
; LLENA: verbo 34
	defb 0b3h,0b3h,0bah,0b1h,0beh,022h,000h	; 04d8
; LLENO: verbo 34
	defb 0b3h,0b3h,0bah,0b1h,0b0h,022h,000h	; 04df
; LOAD: verbo 27
	defb 0b3h,0b0h,0beh,0bbh,0dfh,01bh,000h	; 04e6
; LUCHA: verbo 87
	defb 0b3h,0aah,0bch,0b7h,0beh,057h,000h	; 04ed
; LUCHO: verbo 87
	defb 0b3h,0aah,0bch,0b7h,0b0h,057h,000h	; 04f4
; MáGIC: nombre 83
	defb 0b2h,0eah,0b8h,0b6h,0bch,053h,002h	; 04fb
; MáQUI: nombre 118
	defb 0b2h,0eah,0aeh,0aah,0b6h,076h,002h	; 0502
; M: verbo 47
	defb 0b2h,0dfh,0dfh,0dfh,0dfh,02fh,000h	; 0509
; MAGIA: nombre 83
	defb 0b2h,0beh,0b8h,0b6h,0beh,053h,002h	; 0510
; MAGIC: nombre 83
	defb 0b2h,0beh,0b8h,0b6h,0bch,053h,002h	; 0517
; MAQUI: nombre 118
	defb 0b2h,0beh,0aeh,0aah,0b6h,076h,002h	; 051e
; MARIC: verbo 96
	defb 0b2h,0beh,0adh,0b6h,0bch,060h,000h	; 0525
; MATAR: verbo 87
	defb 0b2h,0beh,0abh,0beh,0adh,057h,000h	; 052c
; MATO: verbo 87
	defb 0b2h,0beh,0abh,0b0h,0dfh,057h,000h	; 0533
; METER: verbo 100
	defb 0b2h,0bah,0abh,0bah,0adh,064h,000h	; 053a
; METO: verbo 100
	defb 0b2h,0bah,0abh,0b0h,0dfh,064h,000h	; 0541
; MIERD: verbo 95
	defb 0b2h,0b6h,0bah,0adh,0bbh,05fh,000h	; 0548
; MIRAR: verbo 47
	defb 0b2h,0b6h,0adh,0beh,0adh,02fh,000h	; 054f
; MONED: nombre 51
	defb 0b2h,0b0h,0b1h,0bah,0bbh,033h,002h	; 0556
; MOVER: verbo 81
	defb 0b2h,0b0h,0a9h,0bah,0adh,051h,000h	; 055d
; MUEVO: verbo 81
	defb 0b2h,0aah,0bah,0a9h,0b0h,051h,000h	; 0564
; N: nombre 13
	defb 0b1h,0dfh,0dfh,0dfh,0dfh,00dh,002h	; 056b
; NADAR: verbo 101
	defb 0b1h,0beh,0bbh,0beh,0adh,065h,000h	; 0572
; NADO: verbo 101
	defb 0b1h,0beh,0bbh,0b0h,0dfh,065h,000h	; 0579
; NE: nombre 5
	defb 0b1h,0bah,0dfh,0dfh,0dfh,005h,002h	; 0580
; NIEBL: nombre 80
	defb 0b1h,0b6h,0bah,0bdh,0b3h,050h,002h	; 0587
; NO: nombre 6
	defb 0b1h,0b0h,0dfh,0dfh,0dfh,006h,002h	; 058e
; NORES: nombre 5
	defb 0b1h,0b0h,0adh,0bah,0ach,005h,002h	; 0595
; NOROE: nombre 6
	defb 0b1h,0b0h,0adh,0b0h,0bah,006h,002h	; 059c
; NORTE: nombre 13
	defb 0b1h,0b0h,0adh,0abh,0bah,00dh,002h	; 05a3
; NOTA: nombre 77
	defb 0b1h,0b0h,0abh,0beh,0dfh,04dh,002h	; 05aa
; O: nombre 4
	defb 0b0h,0dfh,0dfh,0dfh,0dfh,004h,002h	; 05b1
; OESTE: nombre 4
	defb 0b0h,0bah,0ach,0abh,0bah,004h,002h	; 05b8
; OIGO: verbo 88
	defb 0b0h,0b6h,0b8h,0b0h,0dfh,058h,000h	; 05bf
; OIR: verbo 88
	defb 0b0h,0b6h,0adh,0dfh,0dfh,058h,000h	; 05c6
; OSO: nombre 91
	defb 0b0h,0ach,0b0h,0dfh,0dfh,05bh,002h	; 05cd
; OSTRA: nombre 85
	defb 0b0h,0ach,0abh,0adh,0beh,055h,002h	; 05d4
; PáJAR: nombre 76
	defb 0afh,0eah,0b5h,0beh,0adh,04ch,002h	; 05db
; PAJAR: nombre 76
	defb 0afh,0beh,0b5h,0beh,0adh,04ch,002h	; 05e2
; PALPA: verbo 116
	defb 0afh,0beh,0b3h,0afh,0beh,074h,000h	; 05e9
; PALPO: verbo 116
	defb 0afh,0beh,0b3h,0afh,0b0h,074h,000h	; 05f0
; PARED: nombre 117
	defb 0afh,0beh,0adh,0bah,0bbh,075h,002h	; 05f7
; PASAR: verbo 104
	defb 0afh,0beh,0ach,0beh,0adh,068h,000h	; 05fe
; PASO: verbo 104
	defb 0afh,0beh,0ach,0b0h,0dfh,068h,000h	; 0605
; PEPIT: nombre 60
	defb 0afh,0bah,0afh,0b6h,0abh,03ch,002h	; 060c
; PEPOS: nombre 91
	defb 0afh,0bah,0afh,0b0h,0ach,05bh,002h	; 0613
; PERLA: nombre 67
	defb 0afh,0bah,0adh,0b3h,0beh,043h,002h	; 061a
; PIEDR: nombre 46
	defb 0afh,0b6h,0bah,0bbh,0adh,02eh,002h	; 0621
; PILA: nombre 55
	defb 0afh,0b6h,0b3h,0beh,0dfh,037h,002h	; 0628
; PILAR: nombre 117
	defb 0afh,0b6h,0b3h,0beh,0adh,075h,002h	; 062f
; PILAS: nombre 55
	defb 0afh,0b6h,0b3h,0beh,0ach,037h,002h	; 0636
; PIRáM: nombre 70
	defb 0afh,0b6h,0adh,0eah,0b2h,046h,002h	; 063d
; PIRAM: nombre 70
	defb 0afh,0b6h,0adh,0beh,0b2h,046h,002h	; 0644
; PLANT: nombre 90
	defb 0afh,0b3h,0beh,0b1h,0abh,05ah,002h	; 064b
; PLOVE: nombre 110
	defb 0afh,0b3h,0b0h,0a9h,0bah,06eh,002h	; 0652
; PLUGH: nombre 110
	defb 0afh,0b3h,0aah,0b8h,0b7h,06eh,002h	; 0659
; PONER: verbo 100
	defb 0afh,0b0h,0b1h,0bah,0adh,064h,000h	; 0660
; PONGO: verbo 100
	defb 0afh,0b0h,0b1h,0b8h,0b0h,064h,000h	; 0667
; PREGU: verbo 32
	defb 0afh,0adh,0bah,0b8h,0aah,020h,000h	; 066e
; PUENT: nombre 105
	defb 0afh,0aah,0bah,0b1h,0abh,069h,002h	; 0675
; PUERT: nombre 93
	defb 0afh,0aah,0bah,0adh,0abh,05dh,002h	; 067c
; PUTA: verbo 96
	defb 0afh,0aah,0abh,0beh,0dfh,060h,000h	; 0683
; RAM: nombre 99
	defb 0adh,0beh,0b2h,0dfh,0dfh,063h,002h	; 068a
; RECOL: nombre 82
	defb 0adh,0bah,0bch,0b0h,0b3h,052h,002h	; 0691
; REGAR: verbo 89
	defb 0adh,0bah,0b8h,0beh,0adh,059h,000h	; 0698
; REJA: nombre 56
	defb 0adh,0bah,0b5h,0beh,0dfh,038h,002h	; 069f
; RETIR: verbo 103
	defb 0adh,0bah,0abh,0b6h,0adh,067h,000h	; 06a6
; RIEGO: verbo 89
	defb 0adh,0b6h,0bah,0b8h,0b0h,059h,000h	; 06ad
; RINDO: verbo 103
	defb 0adh,0b6h,0b1h,0bbh,0b0h,067h,000h	; 06b4
; S: nombre 2
	defb 0ach,0dfh,0dfh,0dfh,0dfh,002h,002h	; 06bb
; SACAR: verbo 107
	defb 0ach,0beh,0bch,0beh,0adh,06bh,000h	; 06c2
; SACO: verbo 107
	defb 0ach,0beh,0bch,0b0h,0dfh,06bh,000h	; 06c9
; SALGO: verbo 12
	defb 0ach,0beh,0b3h,0b8h,0b0h,00ch,000h	; 06d0
; SALID: verbo 112
	defb 0ach,0beh,0b3h,0b6h,0bbh,070h,000h	; 06d7
; SALIR: verbo 12
	defb 0ach,0beh,0b3h,0b6h,0adh,00ch,000h	; 06de
; SALTA: verbo 102
	defb 0ach,0beh,0b3h,0abh,0beh,066h,000h	; 06e5
; SALTO: verbo 102
	defb 0ach,0beh,0b3h,0abh,0b0h,066h,000h	; 06ec
; SALUD: verbo 32
	defb 0ach,0beh,0b3h,0aah,0bbh,020h,000h	; 06f3
; SAVE: verbo 26
	defb 0ach,0beh,0a9h,0bah,0dfh,01ah,000h	; 06fa
; SE: nombre 7
	defb 0ach,0bah,0dfh,0dfh,0dfh,007h,002h	; 0701
; SEMIL: nombre 90
	defb 0ach,0bah,0b2h,0b6h,0b3h,05ah,002h	; 0708
; SERPI: nombre 111
	defb 0ach,0bah,0adh,0afh,0b6h,06fh,002h	; 070f
; SO: nombre 8
	defb 0ach,0b0h,0dfh,0dfh,0dfh,008h,002h	; 0716
; SOLTA: verbo 21
	defb 0ach,0b0h,0b3h,0abh,0beh,015h,000h	; 071d
; SOPLA: verbo 79
	defb 0ach,0b0h,0afh,0b3h,0beh,04fh,000h	; 0724
; SOPLO: verbo 79
	defb 0ach,0b0h,0afh,0b3h,0b0h,04fh,000h	; 072b
; SUBIR: verbo 9
	defb 0ach,0aah,0bdh,0b6h,0adh,009h,000h	; 0732
; SUBO: verbo 9
	defb 0ach,0aah,0bdh,0b0h,0dfh,009h,000h	; 0739
; SUELT: verbo 21
	defb 0ach,0aah,0bah,0b3h,0abh,015h,000h	; 0740
; SUR: nombre 2
	defb 0ach,0aah,0adh,0dfh,0dfh,002h,002h	; 0747
; SURES: nombre 7
	defb 0ach,0aah,0adh,0bah,0ach,007h,002h	; 074e
; SUROE: nombre 8
	defb 0ach,0aah,0adh,0b0h,0bah,008h,002h	; 0755
; TEXTO: nombre 77
	defb 0abh,0bah,0a7h,0abh,0b0h,04dh,002h	; 075c
; TIMAC: verbo 43
	defb 0abh,0b6h,0b2h,0beh,0bch,02bh,000h	; 0763
; TIRAR: verbo 101
	defb 0abh,0b6h,0adh,0beh,0adh,065h,000h	; 076a
; TIRO: verbo 101
	defb 0abh,0b6h,0adh,0b0h,0dfh,065h,000h	; 0771
; TITAN: nombre 62
	defb 0abh,0b6h,0abh,0beh,0b1h,03eh,002h	; 0778
; TOCAR: verbo 116
	defb 0abh,0b0h,0bch,0beh,0adh,074h,000h	; 077f
; TOCO: verbo 116
	defb 0abh,0b0h,0bch,0b0h,0dfh,074h,000h	; 0786
; TODO: nombre 22
	defb 0abh,0b0h,0bbh,0b0h,0dfh,016h,002h	; 078d
; TORTI: nombre 52
	defb 0abh,0b0h,0adh,0abh,0b6h,034h,002h	; 0794
; TREPA: verbo 9
	defb 0abh,0adh,0bah,0afh,0beh,009h,000h	; 079b
; TREPO: verbo 9
	defb 0abh,0adh,0bah,0afh,0b0h,009h,000h	; 07a2
; TRIDE: nombre 66
	defb 0abh,0adh,0b6h,0bbh,0bah,042h,002h	; 07a9
; TRONC: nombre 90
	defb 0abh,0adh,0b0h,0b1h,0bch,05ah,002h	; 07b0
; USAR: verbo 81
	defb 0aah,0ach,0beh,0adh,0dfh,051h,000h	; 07b7
; USARL: verbo 81
	defb 0aah,0ach,0beh,0adh,0b3h,051h,000h	; 07be
; USO: verbo 81
	defb 0aah,0ach,0b0h,0dfh,0dfh,051h,000h	; 07c5
; VACIA: verbo 33
	defb 0a9h,0beh,0bch,0b6h,0beh,021h,000h	; 07cc
; VACIO: verbo 33
	defb 0a9h,0beh,0bch,0b6h,0b0h,021h,000h	; 07d3
; VARIT: nombre 74
	defb 0a9h,0beh,0adh,0b6h,0abh,04ah,002h	; 07da
; VENTA: nombre 113
	defb 0a9h,0bah,0b1h,0abh,0beh,071h,002h	; 07e1
; WHALK: verbo 42
	defb 0a8h,0b7h,0beh,0b3h,0b4h,02ah,000h	; 07e8
; XYZZY: nombre 75
	defb 0a7h,0a6h,0a5h,0a5h,0a6h,04bh,002h	; 07ef
; Y: conjuncion 35
	defb 0a6h,0dfh,0dfh,0dfh,0dfh,023h,005h	; 07f6
; fin del vocabulario
	defb 000h	; 07fd

; ===== LOS 128 TROZOS DE TEXTO QUE SE REPITEN: el bit 7 marca la ultima letra =====
DATA_trozos:
; el primero esta vacio
	defb 0ffh	; 07fe
; 128: "*****"
	defb 02ah,02ah,02ah,02ah,0aah	; 07ff
; 129: " una "
	defb 020h,075h,06eh,061h,0a0h	; 0804
; 130: "     "
	defb 020h,020h,020h,020h,0a0h	; 0809
; 131: " del "
	defb 020h,064h,065h,06ch,0a0h	; 080e
; 132: "stás "
	defb 073h,074h,015h,073h,0a0h	; 0813
; 133: " de l"
	defb 020h,064h,065h,020h,0ech	; 0818
; 134: " que "
	defb 020h,071h,075h,065h,0a0h	; 081d
; 135: "n el "
	defb 06eh,020h,065h,06ch,0a0h	; 0822
; 136: " con "
	defb 020h,063h,06fh,06eh,0a0h	; 0827
; 137: "abita"
	defb 061h,062h,069h,074h,0e1h	; 082c
; 138: " por "
	defb 020h,070h,06fh,072h,0a0h	; 0831
; 139: "n la "
	defb 06eh,020h,06ch,061h,0a0h	; 0836
; 140: "ción "
	defb 063h,069h,018h,06eh,0a0h	; 083b
; 141: "suelo"
	defb 073h,075h,065h,06ch,0efh	; 0840
; 142: "ente "
	defb 065h,06eh,074h,065h,0a0h	; 0845
; 143: " pasa"
	defb 020h,070h,061h,073h,0e1h	; 084a
; 144: "s el "
	defb 073h,020h,065h,06ch,0a0h	; 084f
; 145: " oso "
	defb 020h,06fh,073h,06fh,0a0h	; 0854
; 146: "e un "
	defb 065h,020h,075h,06eh,0a0h	; 0859
; 147: "aguje"
	defb 061h,067h,075h,06ah,0e5h	; 085e
; 148: "iebla"
	defb 069h,065h,062h,06ch,0e1h	; 0863
; 149: "enorm"
	defb 065h,06eh,06fh,072h,0edh	; 0868
; 150: "a de "
	defb 061h,020h,064h,065h,0a0h	; 086d
; 151: " las "
	defb 020h,06ch,061h,073h,0a0h	; 0872
; 152: " está"
	defb 020h,065h,073h,074h,095h	; 0877
; 153: "o de "
	defb 06fh,020h,064h,065h,0a0h	; 087c
; 154: "lado "
	defb 06ch,061h,064h,06fh,0a0h	; 0881
; 155: " esta"
	defb 020h,065h,073h,074h,0e1h	; 0886
; 156: " para"
	defb 020h,070h,061h,072h,0e1h	; 088b
; 157: " gran"
	defb 020h,067h,072h,061h,0eeh	; 0890
; 158: "s un "
	defb 073h,020h,075h,06eh,0a0h	; 0895
; 159: "pared"
	defb 070h,061h,072h,065h,0e4h	; 089a
; 160: "entre"
	defb 065h,06eh,074h,072h,0e5h	; 089f
; 161: "ámara"
	defb 015h,06dh,061h,072h,0e1h	; 08a4
; 162: "uedes"
	defb 075h,065h,064h,065h,0f3h	; 08a9
; 163: " hay "
	defb 020h,068h,061h,079h,0a0h	; 08ae
; 164: " llev"
	defb 020h,06ch,06ch,065h,0f6h	; 08b3
; 165: " tien"
	defb 020h,074h,069h,065h,0eeh	; 08b8
; 166: "File "
	defb 046h,069h,06ch,065h,0a0h	; 08bd
; 167: "o la "
	defb 06fh,020h,06ch,061h,0a0h	; 08c2
; 168: "a la "
	defb 061h,020h,06ch,061h,0a0h	; 08c7
; 169: "te ha"
	defb 074h,065h,020h,068h,0e1h	; 08cc
; 170: "tus p"
	defb 074h,075h,073h,020h,0f0h	; 08d1
; 171: "erna "
	defb 065h,072h,06eh,061h,0a0h	; 08d6
; 172: "a luz"
	defb 061h,020h,06ch,075h,0fah	; 08db
; 173: "abism"
	defb 061h,062h,069h,073h,0edh	; 08e0
; 174: "s la "
	defb 073h,020h,06ch,061h,0a0h	; 08e5
; 175: "caden"
	defb 063h,061h,064h,065h,0eeh	; 08ea
; 176: " sale"
	defb 020h,073h,061h,06ch,0e5h	; 08ef
; 177: "jaula"
	defb 06ah,061h,075h,06ch,0e1h	; 08f4
; 178: "puert"
	defb 070h,075h,065h,072h,0f4h	; 08f9
; 179: "adas "
	defb 061h,064h,061h,073h,0a0h	; 08fe
; 180: " hach"
	defb 020h,068h,061h,063h,0e8h	; 0903
; 181: "este "
	defb 065h,073h,074h,065h,0a0h	; 0908
; 182: " incl"
	defb 020h,069h,06eh,063h,0ech	; 090d
; 183: "inado"
	defb 069h,06eh,061h,064h,0efh	; 0912
; 184: "UNA "
	defb 055h,04eh,041h,0a0h	; 0917
; 185: " se "
	defb 020h,073h,065h,0a0h	; 091b
; 186: " DE "
	defb 020h,044h,045h,0a0h	; 091f
; 187: "los "
	defb 06ch,06fh,073h,0a0h	; 0923
; 188: " al "
	defb 020h,061h,06ch,0a0h	; 0927
; 189: " el "
	defb 020h,065h,06ch,0a0h	; 092b
; 190: "ado "
	defb 061h,064h,06fh,0a0h	; 092f
; 191: " un "
	defb 020h,075h,06eh,0a0h	; 0933
; 192: " de "
	defb 020h,064h,065h,0a0h	; 0937
; 193: " no "
	defb 020h,06eh,06fh,0a0h	; 093b
; 194: "te e"
	defb 074h,065h,020h,0e5h	; 093f
; 195: "osos"
	defb 06fh,073h,06fh,0f3h	; 0943
; 196: " ver"
	defb 020h,076h,065h,0f2h	; 0947
; 197: "Has "
	defb 048h,061h,073h,0a0h	; 094b
; 198: "entr"
	defb 065h,06eh,074h,0f2h	; 094f
; 199: "as a"
	defb 061h,073h,020h,0e1h	; 0953
; 200: "Una "
	defb 055h,06eh,061h,0a0h	; 0957
; 201: "rida"
	defb 072h,069h,064h,0e1h	; 095b
; 202: "o a "
	defb 06fh,020h,061h,0a0h	; 095f
; 203: " tu "
	defb 020h,074h,075h,0a0h	; 0963
; 204: "as "
	defb 061h,073h,0a0h	; 0967
; 205: "El "
	defb 045h,06ch,0a0h	; 096a
; 206: "os "
	defb 06fh,073h,0a0h	; 096d
; 207: "LA "
	defb 04ch,041h,0a0h	; 0970
; 208: "ien"
	defb 069h,065h,0eeh	; 0973
; 209: " y "
	defb 020h,079h,0a0h	; 0976
; 210: "La "
	defb 04ch,061h,0a0h	; 0979
; 211: " de"
	defb 020h,064h,0e5h	; 097c
; 212: " co"
	defb 020h,063h,0efh	; 097f
; 213: "rec"
	defb 072h,065h,0e3h	; 0982
; 214: "as."
	defb 061h,073h,0aeh	; 0985
; 215: "ado"
	defb 061h,064h,0efh	; 0988
; 216: "ste"
	defb 073h,074h,0e5h	; 098b
; 217: " ca"
	defb 020h,063h,0e1h	; 098e
; 218: "o e"
	defb 06fh,020h,0e5h	; 0991
; 219: "ada"
	defb 061h,064h,0e1h	; 0994
; 220: "tra"
	defb 074h,072h,0e1h	; 0997
; 221: "a a"
	defb 061h,020h,0e1h	; 099a
; 222: "oso"
	defb 06fh,073h,0efh	; 099d
; 223: "UN "
	defb 055h,04eh,0a0h	; 09a0
; 224: "al "
	defb 061h,06ch,0a0h	; 09a3
; 225: "te "
	defb 074h,065h,0a0h	; 09a6
; 226: "que"
	defb 071h,075h,0e5h	; 09a9
; 227: "ta."
	defb 074h,061h,0aeh	; 09ac
; 228: "int"
	defb 069h,06eh,0f4h	; 09af
; 229: "es "
	defb 065h,073h,0a0h	; 09b2
; 230: "a "
	defb 061h,0a0h	; 09b5
; 231: "e "
	defb 065h,0a0h	; 09b7
; 232: "en"
	defb 065h,0eeh	; 09b9
; 233: "ar"
	defb 061h,0f2h	; 09bb
; 234: "er"
	defb 065h,0f2h	; 09bd
; 235: "o "
	defb 06fh,0a0h	; 09bf
; 236: "es"
	defb 065h,0f3h	; 09c1
; 237: "or"
	defb 06fh,0f2h	; 09c3
; 238: "an"
	defb 061h,0eeh	; 09c5
; 239: "al"
	defb 061h,0ech	; 09c7
; 240: "o."
	defb 06fh,0aeh	; 09c9
; 241: "ra"
	defb 072h,0e1h	; 09cb
; 242: "un"
	defb 075h,0eeh	; 09cd
; 243: "ro"
	defb 072h,0efh	; 09cf
; 244: "ll"
	defb 06ch,0ech	; 09d1
; 245: "in"
	defb 069h,0eeh	; 09d3
; 246: "ca"
	defb 063h,0e1h	; 09d5
; 247: "! "
	defb 021h,0a0h	; 09d7
; 248: "ci"
	defb 063h,0e9h	; 09d9
; 249: "re"
	defb 072h,0e5h	; 09db
; 250: "do"
	defb 064h,0efh	; 09dd
; 251: "ta"
	defb 074h,0e1h	; 09df
; 252: ". "
	defb 02eh,0a0h	; 09e1
; 253: "pa"
	defb 070h,0e1h	; 09e3
; 254: "n "
	defb 06eh,0a0h	; 09e5
; 255: "!!"
	defb 021h,0a1h	; 09e7

; ===== LOS MENSAJES DEL SISTEMA: los textos, con los bits al reves =====
DATA_mensajes_del_sistema_0:
; sistema 0: No se vé nada.
	defb 0b1h,090h,0dfh,08ch,09ah,0dfh,089h,0e9h,0dfh,091h,09eh,09bh,09eh,0d1h,0f5h	; 09e9
; sistema 1: Puedes ver 
	defb 0afh,08ah,09ah,09bh,09ah,08ch,0dfh,089h,09ah,08dh,0dfh,0f5h	; 09f8
; sistema 2: 
	defb 0f5h	; 0a04
; sistema 3: ir al 
	defb 096h,08dh,0dfh,09eh,093h,0dfh,0f5h	; 0a05
; sistema 4: . 
	defb 0d1h,0dfh,0f5h	; 0a0c
; sistema 5: Vicente Misas 
	defb 0a9h,096h,09ch,09ah,091h,08bh,09ah,0dfh,0b2h,096h,08ch,09eh,08ch,0dfh,0f5h	; 0a0f
; sistema 6: Lo siento, no entiendo. / 
	defb 0b3h,090h,0dfh,08ch,096h,09ah,091h,08bh,090h,0d3h,0dfh,091h,090h,0dfh,09ah,091h	; 0a1e
	defb 08bh,096h,09ah,091h,09bh,090h,0d1h,0f2h,0f5h	; 0a2e
; sistema 7: No puedes 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,0f5h	; 0a37
; sistema 8: No puedes hacerlo. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,097h,09eh,09ch,09ah,08dh,093h	; 0a42
	defb 090h,0d1h,0f2h,0f5h	; 0a52
; sistema 9: Tienes 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,0f5h	; 0a56
; sistema 10: Objeto: _
	defb 0b0h,09dh,095h,09ah,08bh,090h,0c5h,0dfh,0a0h,0f5h	; 0a5e
; sistema 11: No tienes nada.
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,091h,09eh,09bh,09eh,0d1h,0f5h	; 0a68
; sistema 12: ¡Je, Je! Ya estás cabreado. / ¿Estás seguro?
	defb 0eeh,0b5h,09ah,0d3h,0dfh,0b5h,09ah,0deh,0dfh,0a6h,09eh,0dfh,09ah,08ch,08bh,0eah	; 0a78
	defb 08ch,0dfh,09ch,09eh,09dh,08dh,09ah,09eh,09bh,090h,0d1h,0f2h,0edh,0bah,08ch,08bh	; 0a88
	defb 0eah,08ch,0dfh,08ch,09ah,098h,08ah,08dh,090h,0c0h,0f5h	; 0a98
; sistema 13: / ¿Hace otra partidita?
	defb 0f2h,0edh,0b7h,09eh,09ch,09ah,0dfh,090h,08bh,08dh,09eh,0dfh,08fh,09eh,08dh,08bh	; 0aa3
	defb 096h,09bh,096h,08bh,09eh,0c0h,0f5h	; 0ab3
; sistema 14: 
	defb 0f5h	; 0aba
; sistema 15: Vale. / 
	defb 0a9h,09eh,093h,09ah,0d1h,0f2h,0f5h	; 0abb
; sistema 16: 
	defb 0f5h	; 0ac2
; sistema 17: Has dado 
	defb 0b7h,09eh,08ch,0dfh,09bh,09eh,09bh,090h,0dfh,0f5h	; 0ac3
; sistema 18: orden
	defb 0dfh,090h,08dh,09bh,09ah,091h,0f5h	; 0acd
; sistema 19: es
	defb 09ah,08ch,0f5h	; 0ad4
; sistema 20: . / 
	defb 0d1h,0f2h,0f5h	; 0ad7
; sistema 21: 
	defb 0f5h	; 0ada
; sistema 22: 
	defb 0f5h	; 0adb
; sistema 23: 
	defb 0f5h	; 0adc
; sistema 24: 
	defb 0f5h	; 0add
; sistema 25: ¡Ya lo llevas! / 
	defb 0eeh,0a6h,09eh,0dfh,093h,090h,0dfh,093h,093h,09ah,089h,09eh,08ch,0deh,0f2h,0f5h	; 0ade
; sistema 26: ¡No lo encuentras! / 
	defb 0eeh,0b1h,090h,0dfh,093h,090h,0dfh,09ah,091h,09ch,08ah,09ah,091h,08bh,08dh,09eh	; 0aee
	defb 08ch,0deh,0f2h,0f5h	; 0afe
; sistema 27: Ya no puedes llevar más trastos. / 
	defb 0a6h,09eh,0dfh,091h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,093h,093h,09ah	; 0b02
	defb 089h,09eh,08dh,0dfh,092h,0eah,08ch,0dfh,08bh,08dh,09eh,08ch,08bh,090h,08ch,0d1h	; 0b12
	defb 0f2h,0f5h	; 0b22
; sistema 28: Pero... ¡Si no tienes eso! / 
	defb 0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,0eeh,0ach,096h,0dfh,091h,090h,0dfh,08bh	; 0b24
	defb 096h,09ah,091h,09ah,08ch,0dfh,09ah,08ch,090h,0deh,0f2h,0f5h	; 0b34
; sistema 29: 
	defb 0f5h	; 0b40
; sistema 30: S
	defb 0ach,0f5h	; 0b41
; sistema 31: N
	defb 0b1h,0f5h	; 0b43
; sistema 32: *Pulsa una tecla*
	defb 0d5h,0afh,08ah,093h,08ch,09eh,0dfh,08ah,091h,09eh,0dfh,08bh,09ah,09ch,093h,09eh	; 0b45
	defb 0d5h,0f5h	; 0b55
; sistema 33: / > 
	defb 0f2h,0c1h,0dfh,0f5h	; 0b57
; sistema 34: 
	defb 0f5h	; 0b5b
; sistema 35: / El tiempo pasa... ¡Y no vuelve! / 
	defb 0f2h,0bah,093h,0dfh,08bh,096h,09ah,092h,08fh,090h,0dfh,08fh,09eh,08ch,09eh,0d1h	; 0b5c
	defb 0d1h,0d1h,0dfh,0eeh,0a6h,0dfh,091h,090h,0dfh,089h,08ah,09ah,093h,089h,09ah,0deh	; 0b6c
	defb 0f2h,0f5h	; 0b7c
; sistema 36: Has cogido _. / 
	defb 0b7h,09eh,08ch,0dfh,09ch,090h,098h,096h,09bh,090h,0dfh,0a0h,0d1h,0f2h,0f5h	; 0b7e
; sistema 37: 
	defb 0f5h	; 0b8d
; sistema 38: 
	defb 0f5h	; 0b8e
; sistema 39: Has dejado _. / 
	defb 0b7h,09eh,08ch,0dfh,09bh,09ah,095h,09eh,09bh,090h,0dfh,0a0h,0d1h,0f2h,0f5h	; 0b8f
; sistema 40: 
	defb 0f5h	; 0b9e
; sistema 41: 
	defb 0f5h	; 0b9f
; sistema 42: 
	defb 0f5h	; 0ba0
; sistema 43: 
	defb 0f5h	; 0ba1
; sistema 44: 
	defb 0f5h	; 0ba2
; sistema 45: 
	defb 0f5h	; 0ba3
; sistema 46: , 
	defb 0d3h,0dfh,0f5h	; 0ba4
; sistema 47: y 
	defb 0dfh,086h,0dfh,0f5h	; 0ba7
; sistema 48: . / 
	defb 0d1h,0f2h,0f5h	; 0bab
; sistema 49: ¡Está en el suelo! / 
	defb 0eeh,0bah,08ch,08bh,0eah,0dfh,09ah,091h,0dfh,09ah,093h,0dfh,08ch,08ah,09ah,093h	; 0bae
	defb 090h,0deh,0f2h,0f5h	; 0bbe
; sistema 50: 
	defb 0f5h	; 0bc2
; sistema 51: 
	defb 0f5h	; 0bc3
; sistema 52: 
	defb 0f5h	; 0bc4
; sistema 53: 
	defb 0f5h	; 0bc5
; sistema 54: C
	defb 0bch,0f5h	; 0bc6
; sistema 55: D
	defb 0bbh,0f5h	; 0bc8
; sistema 56: Disco no preparado. Pulsa una tecla para repetir. / 
	defb 0bbh,096h,08ch,09ch,090h,0dfh,091h,090h,0dfh,08fh,08dh,09ah,08fh,09eh,08dh,09eh	; 0bca
	defb 09bh,090h,0d1h,0dfh,0afh,08ah,093h,08ch,09eh,0dfh,08ah,091h,09eh,0dfh,08bh,09ah	; 0bda
	defb 09ch,093h,09eh,0dfh,08fh,09eh,08dh,09eh,0dfh,08dh,09ah,08fh,09ah,08bh,096h,08dh	; 0bea
	defb 0d1h,0f2h,0f5h	; 0bfa
; sistema 57: Error de entrada/salida. / 
	defb 0bah,08dh,08dh,090h,08dh,0dfh,09bh,09ah,0dfh,09ah,091h,08bh,08dh,09eh,09bh,09eh	; 0bfd
	defb 0d0h,08ch,09eh,093h,096h,09bh,09eh,0d1h,0f2h,0f5h	; 0c0d
; sistema 58: Disco lleno. / 
	defb 0bbh,096h,08ch,09ch,090h,0dfh,093h,093h,09ah,091h,090h,0d1h,0f2h,0f5h	; 0c17
; sistema 59: Nombre erróneo. / 
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09ah,08dh,08dh,0e7h,091h,09ah,090h,0d1h,0f2h	; 0c25
	defb 0f5h	; 0c35
; sistema 60: Nombre del fichero:
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09bh,09ah,093h,0dfh,099h,096h,09ch,097h,09ah	; 0c36
	defb 08dh,090h,0c5h,0f5h	; 0c46
; sistema 61: Prepara la cinta. / 
	defb 0afh,08dh,09ah,08fh,09eh,08dh,09eh,0dfh,093h,09eh,0dfh,09ch,096h,091h,08bh,09eh	; 0c4a
	defb 0d1h,0f2h,0f5h	; 0c5a
; sistema 62: ¿Cinta o Disco? (C/D)
	defb 0edh,0bch,096h,091h,08bh,09eh,0dfh,090h,0dfh,0bbh,096h,08ch,09ch,090h,0c0h,0dfh	; 0c5d
	defb 0d7h,0bch,0d0h,0bbh,0d6h,0f5h	; 0c6d

; ===== LOS MENSAJES DEL SISTEMA: donde esta cada texto =====
DATA_mensajes_del_sistema:
; donde empieza cada uno
	defw 009e9h,009f8h,00a04h,00a05h,00a0ch,00a0fh,00a1eh,00a37h	; 0c73
	defw 00a42h,00a56h,00a5eh,00a68h,00a78h,00aa3h,00abah,00abbh	; 0c83
	defw 00ac2h,00ac3h,00acdh,00ad4h,00ad7h,00adah,00adbh,00adch	; 0c93
	defw 00addh,00adeh,00aeeh,00b02h,00b24h,00b40h,00b41h,00b43h	; 0ca3
	defw 00b45h,00b57h,00b5bh,00b5ch,00b7eh,00b8dh,00b8eh,00b8fh	; 0cb3
	defw 00b9eh,00b9fh,00ba0h,00ba1h,00ba2h,00ba3h,00ba4h,00ba7h	; 0cc3
	defw 00babh,00baeh,00bc2h,00bc3h,00bc4h,00bc5h,00bc6h,00bc8h	; 0cd3
	defw 00bcah,00bfdh,00c17h,00c25h,00c36h,00c4ah,00c5dh	; 0ce3

; ===== LOS MENSAJES: los textos, con los bits al reves =====
DATA_mensajes_0:
; mensaje 0: {14}AVENTURA ORIGINAL II{15}
	defb 0f1h,0beh,0a9h,0bah,0b1h,0abh,0aah,0adh,0beh,0dfh,0b0h,0adh,0b6h,0b8h,0b6h,0b1h	; 0cf1
	defb 0beh,0b3h,0dfh,0b6h,0b6h,0f0h,0f5h	; 0d01
; mensaje 1: Introduce la clave de acceso.
	defb 0b6h,091h,08bh,08dh,090h,09bh,08ah,09ch,09ah,0dfh,093h,09eh,0dfh,09ch,093h,09eh	; 0d08
	defb 089h,09ah,0dfh,09bh,09ah,0dfh,09eh,09ch,09ch,09ah,08ch,090h,0d1h,0f5h	; 0d18
; mensaje 2: Manuel González
	defb 0b2h,09eh,091h,08ah,09ah,093h,0dfh,0b8h,090h,091h,085h,0eah,093h,09ah,085h,0f5h	; 0d26
; mensaje 3: ¡¡Arggg!! ¡Te has ahogado!
	defb 0eeh,0eeh,0beh,08dh,098h,098h,098h,0deh,0deh,0dfh,0eeh,0abh,09ah,0dfh,097h,09eh	; 0d36
	defb 08ch,0dfh,09eh,097h,090h,098h,09eh,09bh,090h,0deh,0f5h	; 0d46
; mensaje 4: ¿Cómo la vas a apartar?
	defb 0edh,0bch,0e7h,092h,090h,0dfh,093h,09eh,0dfh,089h,09eh,08ch,0dfh,09eh,0dfh,09eh	; 0d51
	defb 08fh,09eh,08dh,08bh,09eh,08dh,0c0h,0f5h	; 0d61
; mensaje 5: ¡Aparta la niebla!
	defb 0eeh,0beh,08fh,09eh,08dh,08bh,09eh,0dfh,093h,09eh,0dfh,091h,096h,09ah,09dh,093h	; 0d69
	defb 09eh,0deh,0f5h	; 0d79
; mensaje 6: Andrés  Samudio
	defb 0beh,091h,09bh,08dh,0e9h,08ch,0dfh,0dfh,0ach,09eh,092h,08ah,09bh,096h,090h,0f5h	; 0d7c
; mensaje 7: Una enorme serpiente te observa.
	defb 0dfh,0aah,091h,09eh,0dfh,09ah,091h,090h,08dh,092h,09ah,0dfh,08ch,09ah,08dh,08fh	; 0d8c
	defb 096h,09ah,091h,08bh,09ah,0dfh,08bh,09ah,0dfh,090h,09dh,08ch,09ah,08dh,089h,09eh	; 0d9c
	defb 0d1h,0f5h	; 0dac
; mensaje 8: El reptil te marca sus colmillos en el cuello, y se marcha.
	defb 0bah,093h,0dfh,08dh,09ah,08fh,08bh,096h,093h,0dfh,08bh,09ah,0dfh,092h,09eh,08dh	; 0dae
	defb 09ch,09eh,0dfh,08ch,08ah,08ch,0dfh,09ch,090h,093h,092h,096h,093h,093h,090h,08ch	; 0dbe
	defb 0dfh,09ah,091h,0dfh,09ah,093h,0dfh,09ch,08ah,09ah,093h,093h,090h,0d3h,0dfh,086h	; 0dce
	defb 0dfh,08ch,09ah,0dfh,092h,09eh,08dh,09ch,097h,09eh,0d1h,0f5h	; 0dde
; mensaje 9: El veneno te ha matado.
	defb 0bah,093h,0dfh,089h,09ah,091h,09ah,091h,090h,0dfh,08bh,09ah,0dfh,097h,09eh,0dfh	; 0dea
	defb 092h,09eh,08bh,09eh,09bh,090h,0d1h,0f5h	; 0dfa
; mensaje 10: Y al ver a la serpiente la ataca en los ojos y la hace huir despavorida.
	defb 0a6h,0dfh,09eh,093h,0dfh,089h,09ah,08dh,0dfh,09eh,0dfh,093h,09eh,0dfh,08ch,09ah	; 0e02
	defb 08dh,08fh,096h,09ah,091h,08bh,09ah,0dfh,093h,09eh,0dfh,09eh,08bh,09eh,09ch,09eh	; 0e12
	defb 0dfh,09ah,091h,0dfh,093h,090h,08ch,0dfh,090h,095h,090h,08ch,0dfh,086h,0dfh,093h	; 0e22
	defb 09eh,0dfh,097h,09eh,09ch,09ah,0dfh,097h,08ah,096h,08dh,0dfh,09bh,09ah,08ch,08fh	; 0e32
	defb 09eh,089h,090h,08dh,096h,09bh,09eh,0d1h,0f5h	; 0e42
; mensaje 11: El pajarito se escapa, cantando alegremente.
	defb 0bah,093h,0dfh,08fh,09eh,095h,09eh,08dh,096h,08bh,090h,0dfh,08ch,09ah,0dfh,09ah	; 0e4b
	defb 08ch,09ch,09eh,08fh,09eh,0d3h,0dfh,09ch,09eh,091h,08bh,09eh,091h,09bh,090h,0dfh	; 0e5b
	defb 09eh,093h,09ah,098h,08dh,09ah,092h,09ah,091h,08bh,09ah,0d1h,0f5h	; 0e6b
; mensaje 12: El eco susurra: {14}RECOLECTOR{15}
	defb 0bah,093h,0dfh,09ah,09ch,090h,0dfh,08ch,08ah,08ch,08ah,08dh,08dh,09eh,0c5h,0dfh	; 0e78
	defb 0f1h,0adh,0bah,0bch,0b0h,0b3h,0bah,0bch,0abh,0b0h,0adh,0f0h,0f5h	; 0e88
; mensaje 13: Por suerte aún quedan unas pocas semillas sanas.
	defb 0afh,090h,08dh,0dfh,08ch,08ah,09ah,08dh,08bh,09ah,0dfh,09eh,0e6h,091h,0dfh,08eh	; 0e95
	defb 08ah,09ah,09bh,09eh,091h,0dfh,08ah,091h,09eh,08ch,0dfh,08fh,090h,09ch,09eh,08ch	; 0ea5
	defb 0dfh,08ch,09ah,092h,096h,093h,093h,09eh,08ch,0dfh,08ch,09eh,091h,09eh,08ch,0d1h	; 0eb5
	defb 0f5h	; 0ec5
; mensaje 14: Nadie te hace caso. 
	defb 0b1h,09eh,09bh,096h,09ah,0dfh,08bh,09ah,0dfh,097h,09eh,09ch,09ah,0dfh,09ch,09eh	; 0ec6
	defb 08ch,090h,0d1h,0dfh,0f5h	; 0ed6
; mensaje 15: Poco a poco las valvas del molusco se abren y con asombro descubres que...¡es una ostra! Dentro hay una preciosa perla que por tu imprudencia
; cae y rueda por el pasillo.
	defb 0afh,090h,09ch,090h,0dfh,09eh,0dfh,08fh,090h,09ch,090h,0dfh,093h,09eh,08ch,0dfh	; 0edb
	defb 089h,09eh,093h,089h,09eh,08ch,0dfh,09bh,09ah,093h,0dfh,092h,090h,093h,08ah,08ch	; 0eeb
	defb 09ch,090h,0dfh,08ch,09ah,0dfh,09eh,09dh,08dh,09ah,091h,0dfh,086h,0dfh,09ch,090h	; 0efb
	defb 091h,0dfh,09eh,08ch,090h,092h,09dh,08dh,090h,0dfh,09bh,09ah,08ch,09ch,08ah,09dh	; 0f0b
	defb 08dh,09ah,08ch,0dfh,08eh,08ah,09ah,0d1h,0d1h,0d1h,0eeh,09ah,08ch,0dfh,08ah,091h	; 0f1b
	defb 09eh,0dfh,090h,08ch,08bh,08dh,09eh,0deh,0dfh,0bbh,09ah,091h,08bh,08dh,090h,0dfh	; 0f2b
	defb 097h,09eh,086h,0dfh,08ah,091h,09eh,0dfh,08fh,08dh,09ah,09ch,096h,090h,08ch,09eh	; 0f3b
	defb 0dfh,08fh,09ah,08dh,093h,09eh,0dfh,08eh,08ah,09ah,0dfh,08fh,090h,08dh,0dfh,08bh	; 0f4b
	defb 08ah,0dfh,096h,092h,08fh,08dh,08ah,09bh,09ah,091h,09ch,096h,09eh,0dfh,09ch,09eh	; 0f5b
	defb 09ah,0dfh,086h,0dfh,08dh,08ah,09ah,09bh,09eh,0dfh,08fh,090h,08dh,0dfh,09ah,093h	; 0f6b
	defb 0dfh,08fh,09eh,08ch,096h,093h,093h,090h,0d1h,0f5h	; 0f7b
; mensaje 16: Se cerró para siempre.
	defb 0ach,09ah,0dfh,09ch,09ah,08dh,08dh,0e7h,0dfh,08fh,09eh,08dh,09eh,0dfh,08ch,096h	; 0f85
	defb 09ah,092h,08fh,08dh,09ah,0d1h,0f5h	; 0f95
; mensaje 17: ¡Es demasiado fuerte para tí, forastero!
	defb 0eeh,0bah,08ch,0dfh,09bh,09ah,092h,09eh,08ch,096h,09eh,09bh,090h,0dfh,099h,08ah	; 0f9c
	defb 09ah,08dh,08bh,09ah,0dfh,08fh,09eh,08dh,09eh,0dfh,08bh,0e8h,0d3h,0dfh,099h,090h	; 0fac
	defb 08dh,09eh,08ch,08bh,09ah,08dh,090h,0deh,0f5h	; 0fbc
; mensaje 18: Estás en una fétida madriguera llena de caca de dragón por todos lados. El olor es insoportable, pero del Norte llega una suave brisa húmeda.
	defb 0bah,08ch,08bh,0eah,08ch,0dfh,09ah,091h,0dfh,08ah,091h,09eh,0dfh,099h,0e9h,08bh	; 0fc5
	defb 096h,09bh,09eh,0dfh,092h,09eh,09bh,08dh,096h,098h,08ah,09ah,08dh,09eh,0dfh,093h	; 0fd5
	defb 093h,09ah,091h,09eh,0dfh,09bh,09ah,0dfh,09ch,09eh,09ch,09eh,0dfh,09bh,09ah,0dfh	; 0fe5
	defb 09bh,08dh,09eh,098h,0e7h,091h,0dfh,08fh,090h,08dh,0dfh,08bh,090h,09bh,090h,08ch	; 0ff5
	defb 0dfh,093h,09eh,09bh,090h,08ch,0d1h,0dfh,0bah,093h,0dfh,090h,093h,090h,08dh,0dfh	; 1005
	defb 09ah,08ch,0dfh,096h,091h,08ch,090h,08fh,090h,08dh,08bh,09eh,09dh,093h,09ah,0d3h	; 1015
	defb 0dfh,08fh,09ah,08dh,090h,0dfh,09bh,09ah,093h,0dfh,0b1h,090h,08dh,08bh,09ah,0dfh	; 1025
	defb 093h,093h,09ah,098h,09eh,0dfh,08ah,091h,09eh,0dfh,08ch,08ah,09eh,089h,09ah,0dfh	; 1035
	defb 09dh,08dh,096h,08ch,09eh,0dfh,097h,0e6h,092h,09ah,09bh,09eh,0d1h,0f5h	; 1045
; mensaje 19: Frente a tí tienes al bissho más grande que hayas visto jamás.
	defb 0dfh,0b9h,08dh,09ah,091h,08bh,09ah,0dfh,09eh,0dfh,08bh,0e8h,0dfh,08bh,096h,09ah	; 1053
	defb 091h,09ah,08ch,0dfh,09eh,093h,0dfh,09dh,096h,08ch,08ch,097h,090h,0dfh,092h,0eah	; 1063
	defb 08ch,0dfh,098h,08dh,09eh,091h,09bh,09ah,0dfh,08eh,08ah,09ah,0dfh,097h,09eh,086h	; 1073
	defb 09eh,08ch,0dfh,089h,096h,08ch,08bh,090h,0dfh,095h,09eh,092h,0eah,08ch,0d1h,0f5h	; 1083
; mensaje 20: ¡Qué rico! Exclama relamiendose, otro aventurero para cenar.
	defb 0eeh,0aeh,08ah,0e9h,0dfh,08dh,096h,09ch,090h,0deh,0dfh,0bah,087h,09ch,093h,09eh	; 1093
	defb 092h,09eh,0dfh,08dh,09ah,093h,09eh,092h,096h,09ah,091h,09bh,090h,08ch,09ah,0d3h	; 10a3
	defb 0dfh,090h,08bh,08dh,090h,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh,09ah,08dh,090h	; 10b3
	defb 0dfh,08fh,09eh,08dh,09eh,0dfh,09ch,09ah,091h,09eh,08dh,0d1h,0f5h	; 10c3
; mensaje 21: Mirándote amenazante desde lo alto, ruge : ¡Serás un buen bocata!
	defb 0b2h,096h,08dh,0eah,091h,09bh,090h,08bh,09ah,0dfh,09eh,092h,09ah,091h,09eh,085h	; 10d0
	defb 09eh,091h,08bh,09ah,0dfh,09bh,09ah,08ch,09bh,09ah,0dfh,093h,090h,0dfh,09eh,093h	; 10e0
	defb 08bh,090h,0d3h,0dfh,08dh,08ah,098h,09ah,0dfh,0c5h,0dfh,0eeh,0ach,09ah,08dh,0eah	; 10f0
	defb 08ch,0dfh,08ah,091h,0dfh,09dh,08ah,09ah,091h,0dfh,09dh,090h,09ch,09eh,08bh,09eh	; 1100
	defb 0deh,0f5h	; 1110
; mensaje 22: Chorreando espesa baba avanza bamboleante hacia tí.
	defb 0bch,097h,090h,08dh,08dh,09ah,09eh,091h,09bh,090h,0dfh,09ah,08ch,08fh,09ah,08ch	; 1112
	defb 09eh,0dfh,09dh,09eh,09dh,09eh,0dfh,09eh,089h,09eh,091h,085h,09eh,0dfh,09dh,09eh	; 1122
	defb 092h,09dh,090h,093h,09ah,09eh,091h,08bh,09ah,0dfh,097h,09eh,09ch,096h,09eh,0dfh	; 1132
	defb 08bh,0e8h,0d1h,0f5h	; 1142
; mensaje 23: Asustado por tu valentia, el cobardica vuelve llorando a su casa en el Hobbit.
	defb 0beh,08ch,08ah,08ch,08bh,09eh,09bh,090h,0dfh,08fh,090h,08dh,0dfh,08bh,08ah,0dfh	; 1146
	defb 089h,09eh,093h,09ah,091h,08bh,096h,09eh,0d3h,0dfh,09ah,093h,0dfh,09ch,090h,09dh	; 1156
	defb 09eh,08dh,09bh,096h,09ch,09eh,0dfh,089h,08ah,09ah,093h,089h,09ah,0dfh,093h,093h	; 1166
	defb 090h,08dh,09eh,091h,09bh,090h,0dfh,09eh,0dfh,08ch,08ah,0dfh,09ch,09eh,08ch,09eh	; 1176
	defb 0dfh,09ah,091h,0dfh,09ah,093h,0dfh,0b7h,090h,09dh,09dh,096h,08bh,0d1h,0f5h	; 1186
; mensaje 24: ¡Agua, agua!
	defb 0eeh,0beh,098h,08ah,09eh,0d3h,0dfh,09eh,098h,08ah,09eh,0deh,0f5h	; 1195
; mensaje 25: ¡Piensa un poco! Es fácil. 
	defb 0eeh,0afh,096h,09ah,091h,08ch,09eh,0dfh,08ah,091h,0dfh,08fh,090h,09ch,090h,0deh	; 11a2
	defb 0dfh,0bah,08ch,0dfh,099h,0eah,09ch,096h,093h,0d1h,0dfh,0f5h	; 11b2
; mensaje 26: En el suelo hay unas semillas de Judías.
	defb 0bah,091h,0dfh,09ah,093h,0dfh,08ch,08ah,09ah,093h,090h,0dfh,097h,09eh,086h,0dfh	; 11be
	defb 08ah,091h,09eh,08ch,0dfh,08ch,09ah,092h,096h,093h,093h,09eh,08ch,0dfh,09bh,09ah	; 11ce
	defb 0dfh,0b5h,08ah,09bh,0e8h,09eh,08ch,0d1h,0f5h	; 11de
; mensaje 27: Absorbiendo ávidamente el precioso líquido las semillas se hinchan, se abren y de ellas nace una tierna plantita de Judías.
	defb 0beh,09dh,08ch,090h,08dh,09dh,096h,09ah,091h,09bh,090h,0dfh,0eah,089h,096h,09bh	; 11e7
	defb 09eh,092h,09ah,091h,08bh,09ah,0dfh,09ah,093h,0dfh,08fh,08dh,09ah,09ch,096h,090h	; 11f7
	defb 08ch,090h,0dfh,093h,0e8h,08eh,08ah,096h,09bh,090h,0dfh,093h,09eh,08ch,0dfh,08ch	; 1207
	defb 09ah,092h,096h,093h,093h,09eh,08ch,0dfh,08ch,09ah,0dfh,097h,096h,091h,09ch,097h	; 1217
	defb 09eh,091h,0d3h,0dfh,08ch,09ah,0dfh,09eh,09dh,08dh,09ah,091h,0dfh,086h,0dfh,09bh	; 1227
	defb 09ah,0dfh,09ah,093h,093h,09eh,08ch,0dfh,091h,09eh,09ch,09ah,0dfh,08ah,091h,09eh	; 1237
	defb 0dfh,08bh,096h,09ah,08dh,091h,09eh,0dfh,08fh,093h,09eh,091h,08bh,096h,08bh,09eh	; 1247
	defb 0dfh,09bh,09ah,0dfh,0b5h,08ah,09bh,0e8h,09eh,08ch,0d1h,0f5h	; 1257
; mensaje 28: Al recibir más agua, el tronco se endurece y crece fuerte hacia lo alto hasta salir por el agujero superior.
	defb 0beh,093h,0dfh,08dh,09ah,09ch,096h,09dh,096h,08dh,0dfh,092h,0eah,08ch,0dfh,09eh	; 1263
	defb 098h,08ah,09eh,0d3h,0dfh,09ah,093h,0dfh,08bh,08dh,090h,091h,09ch,090h,0dfh,08ch	; 1273
	defb 09ah,0dfh,09ah,091h,09bh,08ah,08dh,09ah,09ch,09ah,0dfh,086h,0dfh,09ch,08dh,09ah	; 1283
	defb 09ch,09ah,0dfh,099h,08ah,09ah,08dh,08bh,09ah,0dfh,097h,09eh,09ch,096h,09eh,0dfh	; 1293
	defb 093h,090h,0dfh,09eh,093h,08bh,090h,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,08ch,09eh	; 12a3
	defb 093h,096h,08dh,0dfh,08fh,090h,08dh,0dfh,09ah,093h,0dfh,09eh,098h,08ah,095h,09ah	; 12b3
	defb 08dh,090h,0dfh,08ch,08ah,08fh,09ah,08dh,096h,090h,08dh,0d1h,0f5h	; 12c3
; mensaje 29: Las resecas semillas queman tu mano y caen de nuevo a tierra.
	defb 0b3h,09eh,08ch,0dfh,08dh,09ah,08ch,09ah,09ch,09eh,08ch,0dfh,08ch,09ah,092h,096h	; 12d0
	defb 093h,093h,09eh,08ch,0dfh,08eh,08ah,09ah,092h,09eh,091h,0dfh,08bh,08ah,0dfh,092h	; 12e0
	defb 09eh,091h,090h,0dfh,086h,0dfh,09ch,09eh,09ah,091h,0dfh,09bh,09ah,0dfh,091h,08ah	; 12f0
	defb 09ah,089h,090h,0dfh,09eh,0dfh,08bh,096h,09ah,08dh,08dh,09eh,0d1h,0f5h	; 1300
; mensaje 30: ¡Hala! con tus patazas has roto la tierna plantita.
	defb 0eeh,0b7h,09eh,093h,09eh,0deh,0dfh,09ch,090h,091h,0dfh,08bh,08ah,08ch,0dfh,08fh	; 130e
	defb 09eh,08bh,09eh,085h,09eh,08ch,0dfh,097h,09eh,08ch,0dfh,08dh,090h,08bh,090h,0dfh	; 131e
	defb 093h,09eh,0dfh,08bh,096h,09ah,08dh,091h,09eh,0dfh,08fh,093h,09eh,091h,08bh,096h	; 132e
	defb 08bh,09eh,0d1h,0f5h	; 133e
; mensaje 31: El aceite, como es lógico, las deja bien fritas.
	defb 0bah,093h,0dfh,09eh,09ch,09ah,096h,08bh,09ah,0d3h,0dfh,09ch,090h,092h,090h,0dfh	; 1342
	defb 09ah,08ch,0dfh,093h,0e7h,098h,096h,09ch,090h,0d3h,0dfh,093h,09eh,08ch,0dfh,09bh	; 1352
	defb 09ah,095h,09eh,0dfh,09dh,096h,09ah,091h,0dfh,099h,08dh,096h,08bh,09eh,08ch,0d1h	; 1362
	defb 0f5h	; 1372
; mensaje 32: / @ se ha roto en el suelo.
	defb 0f2h,0bfh,0dfh,08ch,09ah,0dfh,097h,09eh,0dfh,08dh,090h,08bh,090h,0dfh,09ah,091h	; 1373
	defb 0dfh,09ah,093h,0dfh,08ch,08ah,09ah,093h,090h,0d1h,0f5h	; 1383
; mensaje 33: ¡Algo te impide pasar!
	defb 0eeh,0beh,093h,098h,090h,0dfh,08bh,09ah,0dfh,096h,092h,08fh,096h,09bh,09ah,0dfh	; 138e
	defb 08fh,09eh,08ch,09eh,08dh,0deh,0f5h	; 139e
; mensaje 34: "En este lugar perdió el Rey Elfo una pepita de oro."
	defb 0ddh,0bah,091h,0dfh,09ah,08ch,08bh,09ah,0dfh,093h,08ah,098h,09eh,08dh,0dfh,08fh	; 13a5
	defb 09ah,08dh,09bh,096h,0e7h,0dfh,09ah,093h,0dfh,0adh,09ah,086h,0dfh,0bah,093h,099h	; 13b5
	defb 090h,0dfh,08ah,091h,09eh,0dfh,08fh,09ah,08fh,096h,08bh,09eh,0dfh,09bh,09ah,0dfh	; 13c5
	defb 090h,08dh,090h,0d1h,0ddh,0f5h	; 13d5
; mensaje 35: ¡Busca luz!
	defb 0eeh,0bdh,08ah,08ch,09ch,09eh,0dfh,093h,08ah,085h,0deh,0f5h	; 13db
; mensaje 36: ¡Te bloquea un fornido Troll que ruge: "un tesoro has de dar para poder pasar"!
	defb 0eeh,0abh,09ah,0dfh,09dh,093h,090h,08eh,08ah,09ah,09eh,0dfh,08ah,091h,0dfh,099h	; 13e7
	defb 090h,08dh,091h,096h,09bh,090h,0dfh,0abh,08dh,090h,093h,093h,0dfh,08eh,08ah,09ah	; 13f7
	defb 0dfh,08dh,08ah,098h,09ah,0c5h,0dfh,0ddh,08ah,091h,0dfh,08bh,09ah,08ch,090h,08dh	; 1407
	defb 090h,0dfh,097h,09eh,08ch,0dfh,09bh,09ah,0dfh,09bh,09eh,08dh,0dfh,08fh,09eh,08dh	; 1417
	defb 09eh,0dfh,08fh,090h,09bh,09ah,08dh,0dfh,08fh,09eh,08ch,09eh,08dh,0ddh,0deh,0f5h	; 1427
; mensaje 37: ¡No intentes engañarme! @ no es un tesoro. Y cabreado tira _ al abismo.
	defb 0eeh,0b1h,090h,0dfh,096h,091h,08bh,09ah,091h,08bh,09ah,08ch,0dfh,09ah,091h,098h	; 1437
	defb 09eh,0e5h,09eh,08dh,092h,09ah,0deh,0dfh,0bfh,0dfh,091h,090h,0dfh,09ah,08ch,0dfh	; 1447
	defb 08ah,091h,0dfh,08bh,09ah,08ch,090h,08dh,090h,0d1h,0dfh,0a6h,0dfh,09ch,09eh,09dh	; 1457
	defb 08dh,09ah,09eh,09bh,090h,0dfh,08bh,096h,08dh,09eh,0dfh,0a0h,0dfh,09eh,093h,0dfh	; 1467
	defb 09eh,09dh,096h,08ch,092h,090h,0d1h,0f5h	; 1477
; mensaje 38: ¡Si el peaje no quieres pagar, conmigo tendrás que luchar!
	defb 0eeh,0ach,096h,0dfh,09ah,093h,0dfh,08fh,09ah,09eh,095h,09ah,0dfh,091h,090h,0dfh	; 147f
	defb 08eh,08ah,096h,09ah,08dh,09ah,08ch,0dfh,08fh,09eh,098h,09eh,08dh,0d3h,0dfh,09ch	; 148f
	defb 090h,091h,092h,096h,098h,090h,0dfh,08bh,09ah,091h,09bh,08dh,0eah,08ch,0dfh,08eh	; 149f
	defb 08ah,09ah,0dfh,093h,08ah,09ch,097h,09eh,08dh,0deh,0f5h	; 14af
; mensaje 39: ¡Cojo _. Pasa aventurero cobardica!
	defb 0eeh,0bch,090h,095h,090h,0dfh,0a0h,0d1h,0dfh,0afh,09eh,08ch,09eh,0dfh,09eh,089h	; 14ba
	defb 09ah,091h,08bh,08ah,08dh,09ah,08dh,090h,0dfh,09ch,090h,09dh,09eh,08dh,09bh,096h	; 14ca
	defb 09ch,09eh,0deh,0f5h	; 14da
; mensaje 40: Al verse libre, Peposo escapa dejando a tus pies la cadena.
	defb 0beh,093h,0dfh,089h,09ah,08dh,08ch,09ah,0dfh,093h,096h,09dh,08dh,09ah,0d3h,0dfh	; 14de
	defb 0afh,09ah,08fh,090h,08ch,090h,0dfh,09ah,08ch,09ch,09eh,08fh,09eh,0dfh,09bh,09ah	; 14ee
	defb 095h,09eh,091h,09bh,090h,0dfh,09eh,0dfh,08bh,08ah,08ch,0dfh,08fh,096h,09ah,08ch	; 14fe
	defb 0dfh,093h,09eh,0dfh,09ch,09eh,09bh,09ah,091h,09eh,0d1h,0f5h	; 150e
; mensaje 41: Se yergue sobre sus patas traseras y agitando sus garras amenazadoramente, abre su enorme boca y deja escapar un cavernoso rugido. Al verlo
; suelto, el Troll Chulangas sale corriendo.
	defb 0dfh,0ach,09ah,0dfh,086h,09ah,08dh,098h,08ah,09ah,0dfh,08ch,090h,09dh,08dh,09ah	; 151a
	defb 0dfh,08ch,08ah,08ch,0dfh,08fh,09eh,08bh,09eh,08ch,0dfh,08bh,08dh,09eh,08ch,09ah	; 152a
	defb 08dh,09eh,08ch,0dfh,086h,0dfh,09eh,098h,096h,08bh,09eh,091h,09bh,090h,0dfh,08ch	; 153a
	defb 08ah,08ch,0dfh,098h,09eh,08dh,08dh,09eh,08ch,0dfh,09eh,092h,09ah,091h,09eh,085h	; 154a
	defb 09eh,09bh,090h,08dh,09eh,092h,09ah,091h,08bh,09ah,0d3h,0dfh,09eh,09dh,08dh,09ah	; 155a
	defb 0dfh,08ch,08ah,0dfh,09ah,091h,090h,08dh,092h,09ah,0dfh,09dh,090h,09ch,09eh,0dfh	; 156a
	defb 086h,0dfh,09bh,09ah,095h,09eh,0dfh,09ah,08ch,09ch,09eh,08fh,09eh,08dh,0dfh,08ah	; 157a
	defb 091h,0dfh,09ch,09eh,089h,09ah,08dh,091h,090h,08ch,090h,0dfh,08dh,08ah,098h,096h	; 158a
	defb 09bh,090h,0d1h,0dfh,0beh,093h,0dfh,089h,09ah,08dh,093h,090h,0dfh,08ch,08ah,09ah	; 159a
	defb 093h,08bh,090h,0d3h,0dfh,09ah,093h,0dfh,0abh,08dh,090h,093h,093h,0dfh,0bch,097h	; 15aa
	defb 08ah,093h,09eh,091h,098h,09eh,08ch,0dfh,08ch,09eh,093h,09ah,0dfh,09ch,090h,08dh	; 15ba
	defb 08dh,096h,09ah,091h,09bh,090h,0d1h,0f5h	; 15ca
; mensaje 42: Peposo se tranquiliza, come la tortilla y agradecido te lame la sucia cara. Tienes un fiel amigo.
	defb 0afh,09ah,08fh,090h,08ch,090h,0dfh,08ch,09ah,0dfh,08bh,08dh,09eh,091h,08eh,08ah	; 15d2
	defb 096h,093h,096h,085h,09eh,0d3h,0dfh,09ch,090h,092h,09ah,0dfh,093h,09eh,0dfh,08bh	; 15e2
	defb 090h,08dh,08bh,096h,093h,093h,09eh,0dfh,086h,0dfh,09eh,098h,08dh,09eh,09bh,09ah	; 15f2
	defb 09ch,096h,09bh,090h,0dfh,08bh,09ah,0dfh,093h,09eh,092h,09ah,0dfh,093h,09eh,0dfh	; 1602
	defb 08ch,08ah,09ch,096h,09eh,0dfh,09ch,09eh,08dh,09eh,0d1h,0dfh,0abh,096h,09ah,091h	; 1612
	defb 09ah,08ch,0dfh,08ah,091h,0dfh,099h,096h,09ah,093h,0dfh,09eh,092h,096h,098h,090h	; 1622
	defb 0d1h,0f5h	; 1632
; mensaje 43: Lo liberas de la pared y lo llevas de la cadena.
	defb 0b3h,090h,0dfh,093h,096h,09dh,09ah,08dh,09eh,08ch,0dfh,09bh,09ah,0dfh,093h,09eh	; 1634
	defb 0dfh,08fh,09eh,08dh,09ah,09bh,0dfh,086h,0dfh,093h,090h,0dfh,093h,093h,09ah,089h	; 1644
	defb 09eh,08ch,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,09ch,09eh,09bh,09ah,091h,09eh,0d1h	; 1654
	defb 0f5h	; 1664
; mensaje 44: Por el peso de Peposo, el puente se rompe y los dos al foso.
	defb 0afh,090h,08dh,0dfh,09ah,093h,0dfh,08fh,09ah,08ch,090h,0dfh,09bh,09ah,0dfh,0afh	; 1665
	defb 09ah,08fh,090h,08ch,090h,0d3h,0dfh,09ah,093h,0dfh,08fh,08ah,09ah,091h,08bh,09ah	; 1675
	defb 0dfh,08ch,09ah,0dfh,08dh,090h,092h,08fh,09ah,0dfh,086h,0dfh,093h,090h,08ch,0dfh	; 1685
	defb 09bh,090h,08ch,0dfh,09eh,093h,0dfh,099h,090h,08ch,090h,0d1h,0f5h	; 1695
; mensaje 45: El invencible Troll Chulangas te da una patada.
	defb 0bah,093h,0dfh,096h,091h,089h,09ah,091h,09ch,096h,09dh,093h,09ah,0dfh,0abh,08dh	; 16a2
	defb 090h,093h,093h,0dfh,0bch,097h,08ah,093h,09eh,091h,098h,09eh,08ch,0dfh,08bh,09ah	; 16b2
	defb 0dfh,09bh,09eh,0dfh,08ah,091h,09eh,0dfh,08fh,09eh,08bh,09eh,09bh,09eh,0d1h,0f5h	; 16c2
; mensaje 46: Se te ha caido. 
	defb 0ach,09ah,0dfh,08bh,09ah,0dfh,097h,09eh,0dfh,09ch,09eh,096h,09bh,090h,0d1h,0dfh	; 16d2
	defb 0f5h	; 16e2
; mensaje 47: El oso Peposo está encadenado.
	defb 0dfh,0bah,093h,0dfh,090h,08ch,090h,0dfh,0afh,09ah,08fh,090h,08ch,090h,0dfh,09ah	; 16e3
	defb 08ch,08bh,0eah,0dfh,09ah,091h,09ch,09eh,09bh,09ah,091h,09eh,09bh,090h,0d1h,0f5h	; 16f3
; mensaje 48: ------- {14}LOS TESOROS DE{15} ------- /  / ----- {14}LA CAVERNA ORIGINAL{15} ---- /  / ---------- {14}SON TUYOS{15} ---------
	defb 0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0dfh,0f1h,0b3h,0b0h,0ach,0dfh,0abh,0bah,0ach	; 1703
	defb 0b0h,0adh,0b0h,0ach,0dfh,0bbh,0bah,0f0h,0dfh,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h	; 1713
	defb 0f2h,0f2h,0d2h,0d2h,0d2h,0d2h,0d2h,0dfh,0f1h,0b3h,0beh,0dfh,0bch,0beh,0a9h,0bah	; 1723
	defb 0adh,0b1h,0beh,0dfh,0b0h,0adh,0b6h,0b8h,0b6h,0b1h,0beh,0b3h,0f0h,0dfh,0d2h,0d2h	; 1733
	defb 0d2h,0d2h,0f2h,0f2h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0dfh,0f1h	; 1743
	defb 0ach,0b0h,0b1h,0dfh,0abh,0aah,0a6h,0b0h,0ach,0f0h,0dfh,0d2h,0d2h,0d2h,0d2h,0d2h	; 1753
	defb 0d2h,0d2h,0d2h,0d2h,0f5h	; 1763
; mensaje 49: El huevo vibra afectado por el hechizo.
	defb 0bah,093h,0dfh,097h,08ah,09ah,089h,090h,0dfh,089h,096h,09dh,08dh,09eh,0dfh,09eh	; 1768
	defb 099h,09ah,09ch,08bh,09eh,09bh,090h,0dfh,08fh,090h,08dh,0dfh,09ah,093h,0dfh,097h	; 1778
	defb 09ah,09ch,097h,096h,085h,090h,0d1h,0f5h	; 1788
; mensaje 50: ¡El huevo aparece entre tus pies!
	defb 0eeh,0bah,093h,0dfh,097h,08ah,09ah,089h,090h,0dfh,09eh,08fh,09eh,08dh,09ah,09ch	; 1790
	defb 09ah,0dfh,09ah,091h,08bh,08dh,09ah,0dfh,08bh,08ah,08ch,0dfh,08fh,096h,09ah,08ch	; 17a0
	defb 0deh,0f5h	; 17b0
; mensaje 51: Tal como dijo Elfito, sin tesoros que le den fuerza vital, la caverna se colapsa. El cataclismo acaba con todo ser viviente.
	defb 0abh,09eh,093h,0dfh,09ch,090h,092h,090h,0dfh,09bh,096h,095h,090h,0dfh,0bah,093h	; 17b2
	defb 099h,096h,08bh,090h,0d3h,0dfh,08ch,096h,091h,0dfh,08bh,09ah,08ch,090h,08dh,090h	; 17c2
	defb 08ch,0dfh,08eh,08ah,09ah,0dfh,093h,09ah,0dfh,09bh,09ah,091h,0dfh,099h,08ah,09ah	; 17d2
	defb 08dh,085h,09eh,0dfh,089h,096h,08bh,09eh,093h,0d3h,0dfh,093h,09eh,0dfh,09ch,09eh	; 17e2
	defb 089h,09ah,08dh,091h,09eh,0dfh,08ch,09ah,0dfh,09ch,090h,093h,09eh,08fh,08ch,09eh	; 17f2
	defb 0d1h,0dfh,0bah,093h,0dfh,09ch,09eh,08bh,09eh,09ch,093h,096h,08ch,092h,090h,0dfh	; 1802
	defb 09eh,09ch,09eh,09dh,09eh,0dfh,09ch,090h,091h,0dfh,08bh,090h,09bh,090h,0dfh,08ch	; 1812
	defb 09ah,08dh,0dfh,089h,096h,089h,096h,09ah,091h,08bh,09ah,0d1h,0f5h	; 1822
; mensaje 52: ¡Un enorme oso tira con furia de su cadena para darte un abrazo de bienvenida!
	defb 0dfh,0eeh,0aah,091h,0dfh,09ah,091h,090h,08dh,092h,09ah,0dfh,090h,08ch,090h,0dfh	; 182f
	defb 08bh,096h,08dh,09eh,0dfh,09ch,090h,091h,0dfh,099h,08ah,08dh,096h,09eh,0dfh,09bh	; 183f
	defb 09ah,0dfh,08ch,08ah,0dfh,09ch,09eh,09bh,09ah,091h,09eh,0dfh,08fh,09eh,08dh,09eh	; 184f
	defb 0dfh,09bh,09eh,08dh,08bh,09ah,0dfh,08ah,091h,0dfh,09eh,09dh,08dh,09eh,085h,090h	; 185f
	defb 0dfh,09bh,09ah,0dfh,09dh,096h,09ah,091h,089h,09ah,091h,096h,09bh,09eh,0deh,0f5h	; 186f
; mensaje 53: Se ha comido _.
	defb 0ach,09ah,0dfh,097h,09eh,0dfh,09ch,090h,092h,096h,09bh,090h,0dfh,0a0h,0d1h,0f5h	; 187f
; mensaje 54: Recibes de lleno el ataque del enorme oso Peposo.
	defb 0adh,09ah,09ch,096h,09dh,09ah,08ch,0dfh,09bh,09ah,0dfh,093h,093h,09ah,091h,090h	; 188f
	defb 0dfh,09ah,093h,0dfh,09eh,08bh,09eh,08eh,08ah,09ah,0dfh,09bh,09ah,093h,0dfh,09ah	; 189f
	defb 091h,090h,08dh,092h,09ah,0dfh,090h,08ch,090h,0dfh,0afh,09ah,08fh,090h,08ch,090h	; 18af
	defb 0d1h,0f5h	; 18bf
; mensaje 55: No le encuentras nada de especial.
	defb 0b1h,090h,0dfh,093h,09ah,0dfh,09ah,091h,09ch,08ah,09ah,091h,08bh,08dh,09eh,08ch	; 18c1
	defb 0dfh,091h,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh,09ah,08ch,08fh,09ah,09ch,096h,09eh	; 18d1
	defb 093h,0d1h,0f5h	; 18e1
; mensaje 56: Necesitarás algo, ¿no?
	defb 0b1h,09ah,09ch,09ah,08ch,096h,08bh,09eh,08dh,0eah,08ch,0dfh,09eh,093h,098h,090h	; 18e4
	defb 0d3h,0dfh,0edh,091h,090h,0c0h,0f5h	; 18f4
; mensaje 57: La jaula tiene la reja abierta.
	defb 0b3h,09eh,0dfh,095h,09eh,08ah,093h,09eh,0dfh,08bh,096h,09ah,091h,09ah,0dfh,093h	; 18fb
	defb 09eh,0dfh,08dh,09ah,095h,09eh,0dfh,09eh,09dh,096h,09ah,08dh,08bh,09eh,0d1h,0f5h	; 190b
; mensaje 58: Aquí hay una puerta herrumbrosa.
	defb 0beh,08eh,08ah,0e8h,0dfh,097h,09eh,086h,0dfh,08ah,091h,09eh,0dfh,08fh,08ah,09ah	; 191b
	defb 08dh,08bh,09eh,0dfh,097h,09ah,08dh,08dh,08ah,092h,09dh,08dh,090h,08ch,09eh,0d1h	; 192b
	defb 0f5h	; 193b
; mensaje 59: Hay una puerta bien aceitada.
	defb 0b7h,09eh,086h,0dfh,08ah,091h,09eh,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,0dfh,09dh	; 193c
	defb 096h,09ah,091h,0dfh,09eh,09ch,09ah,096h,08bh,09eh,09bh,09eh,0d1h,0f5h	; 194c
; mensaje 60: La puerta está abierta.
	defb 0b3h,09eh,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh	; 195a
	defb 09dh,096h,09ah,08dh,08bh,09eh,0d1h,0f5h	; 196a
; mensaje 61: Gráficos:
	defb 0b8h,08dh,0eah,099h,096h,09ch,090h,08ch,0c5h,0f5h	; 1972
; mensaje 62: 
	defb 0f5h	; 197c
; mensaje 63: Tesoro: _
	defb 0abh,09ah,08ch,090h,08dh,090h,0c5h,0dfh,0a0h,0f5h	; 197d
; mensaje 64: No te equivoques. 
	defb 0b1h,090h,0dfh,08bh,09ah,0dfh,09ah,08eh,08ah,096h,089h,090h,08eh,08ah,09ah,08ch	; 1987
	defb 0d1h,0dfh,0f5h	; 1997
; mensaje 65: Estás en un
	defb 0bah,08ch,08bh,0eah,08ch,0dfh,09ah,091h,0dfh,08ah,091h,0f5h	; 199a
; mensaje 66: laberinto de
	defb 0dfh,093h,09eh,09dh,09ah,08dh,096h,091h,08bh,090h,0dfh,09bh,09ah,0f5h	; 19a6
; mensaje 67: habitaciones
	defb 0dfh,097h,09eh,09dh,096h,08bh,09eh,09ch,096h,090h,091h,09ah,08ch,0f5h	; 19b4
; mensaje 68: entrelazadas
	defb 0dfh,09ah,091h,08bh,08dh,09ah,093h,09eh,085h,09eh,09bh,09eh,08ch,0f5h	; 19c2
; mensaje 69: pequeñas
	defb 0dfh,08fh,09ah,08eh,08ah,09ah,0e5h,09eh,08ch,0f5h	; 19d0
; mensaje 70: pequeño
	defb 0dfh,08fh,09ah,08eh,08ah,09ah,0e5h,090h,0f5h	; 19da
; mensaje 71: entrelazado
	defb 0dfh,09ah,091h,08bh,08dh,09ah,093h,09eh,085h,09eh,09bh,090h,0f5h	; 19e3
; mensaje 72: Hay un agujero en el suelo
	defb 0b7h,09eh,086h,0dfh,08ah,091h,0dfh,09eh,098h,08ah,095h,09ah,08dh,090h,0dfh,09ah	; 19f0
	defb 091h,0dfh,09ah,093h,0dfh,08ch,08ah,09ah,093h,090h,0f5h	; 1a00
; mensaje 73: Estás en la guarida del pirata cleptómano
	defb 0bah,08ch,08bh,0eah,08ch,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,098h,08ah,09eh,08dh	; 1a0b
	defb 096h,09bh,09eh,0dfh,09bh,09ah,093h,0dfh,08fh,096h,08dh,09eh,08bh,09eh,0dfh,09ch	; 1a1b
	defb 093h,09ah,08fh,08bh,0e7h,092h,09eh,091h,090h,0f5h	; 1a2b
; mensaje 74: La linterna va mal. La luz parpadea.
	defb 0b3h,09eh,0dfh,093h,096h,091h,08bh,09ah,08dh,091h,09eh,0dfh,089h,09eh,0dfh,092h	; 1a35
	defb 09eh,093h,0d1h,0dfh,0b3h,09eh,0dfh,093h,08ah,085h,0dfh,08fh,09eh,08dh,08fh,09eh	; 1a45
	defb 09bh,09ah,09eh,0d1h,0f5h	; 1a55
; mensaje 75: ¡La linterna apenas da luz!
	defb 0eeh,0b3h,09eh,0dfh,093h,096h,091h,08bh,09ah,08dh,091h,09eh,0dfh,09eh,08fh,09ah	; 1a5a
	defb 091h,09eh,08ch,0dfh,09bh,09eh,0dfh,093h,08ah,085h,0deh,0f5h	; 1a6a
; mensaje 76: Tropiezas en la oscuridad y te desnucas.
	defb 0abh,08dh,090h,08fh,096h,09ah,085h,09eh,08ch,0dfh,09ah,091h,0dfh,093h,09eh,0dfh	; 1a76
	defb 090h,08ch,09ch,08ah,08dh,096h,09bh,09eh,09bh,0dfh,086h,0dfh,08bh,09ah,0dfh,09bh	; 1a86
	defb 09ah,08ch,091h,08ah,09ch,09eh,08ch,0d1h,0f5h	; 1a96
; mensaje 77: Carlos  Marqués
	defb 0bch,09eh,08dh,093h,090h,08ch,0dfh,0dfh,0b2h,09eh,08dh,08eh,08ah,0e9h,08ch,0f5h	; 1a9f
; mensaje 78: ovales
	defb 0dfh,090h,089h,09eh,093h,09ah,08ch,0f5h	; 1aaf
; mensaje 79: pasillos
	defb 0dfh,08fh,09eh,08ch,096h,093h,093h,090h,08ch,0f5h	; 1ab7
; mensaje 80: intercomunicados
	defb 0dfh,096h,091h,08bh,09ah,08dh,09ch,090h,092h,08ah,091h,096h,09ch,09eh,09bh,090h	; 1ac1
	defb 08ch,0f5h	; 1ad1
; mensaje 81: intercomunicado
	defb 0dfh,096h,091h,08bh,09ah,08dh,09ch,090h,092h,08ah,091h,096h,09ch,09eh,09bh,090h	; 1ad3
	defb 0f5h	; 1ae3
; mensaje 82: pasillo oval de un
	defb 0dfh,08fh,09eh,08ch,096h,093h,093h,090h,0dfh,090h,089h,09eh,093h,0dfh,09bh,09ah	; 1ae4
	defb 0dfh,08ah,091h,0f5h	; 1af4
; mensaje 83: (c) 1989 Aventuras AD
	defb 0d7h,09ch,0d6h,0dfh,0ceh,0c6h,0c7h,0c6h,0dfh,0beh,089h,09ah,091h,08bh,08ah,08dh	; 1af8
	defb 09eh,08ch,0dfh,0beh,0bbh,0f5h	; 1b08
; mensaje 84: ¡CHUMM! ¡PUM! ¡BROOM! ¡PIFSSSS! / ¡¡¡ Pilas recargadas !!!
	defb 0eeh,0bch,0b7h,0aah,0b2h,0b2h,0deh,0dfh,0eeh,0afh,0aah,0b2h,0deh,0dfh,0eeh,0bdh	; 1b0e
	defb 0adh,0b0h,0b0h,0b2h,0deh,0dfh,0eeh,0afh,0b6h,0b9h,0ach,0ach,0ach,0ach,0deh,0f2h	; 1b1e
	defb 0eeh,0eeh,0eeh,0dfh,0afh,096h,093h,09eh,08ch,0dfh,08dh,09ah,09ch,09eh,08dh,098h	; 1b2e
	defb 09eh,09bh,09eh,08ch,0dfh,0deh,0deh,0deh,0f5h	; 1b3e
; mensaje 85: ¡El enano Maluva sale de entre las sombras!
	defb 0eeh,0bah,093h,0dfh,09ah,091h,09eh,091h,090h,0dfh,0b2h,09eh,093h,08ah,089h,09eh	; 1b47
	defb 0dfh,08ch,09eh,093h,09ah,0dfh,09bh,09ah,0dfh,09ah,091h,08bh,08dh,09ah,0dfh,093h	; 1b57
	defb 09eh,08ch,0dfh,08ch,090h,092h,09dh,08dh,09eh,08ch,0deh,0f5h	; 1b67
; mensaje 86: Te arroja con furia su hacha... 
	defb 0abh,09ah,0dfh,09eh,08dh,08dh,090h,095h,09eh,0dfh,09ch,090h,091h,0dfh,099h,08ah	; 1b73
	defb 08dh,096h,09eh,0dfh,08ch,08ah,0dfh,097h,09eh,09ch,097h,09eh,0d1h,0d1h,0d1h,0dfh	; 1b83
	defb 0f5h	; 1b93
; mensaje 87: Con un gran insulto vuelve a las tinieblas.
	defb 0bch,090h,091h,0dfh,08ah,091h,0dfh,098h,08dh,09eh,091h,0dfh,096h,091h,08ch,08ah	; 1b94
	defb 093h,08bh,090h,0dfh,089h,08ah,09ah,093h,089h,09ah,0dfh,09eh,0dfh,093h,09eh,08ch	; 1ba4
	defb 0dfh,08bh,096h,091h,096h,09ah,09dh,093h,09eh,08ch,0d1h,0f5h	; 1bb4
; mensaje 88: ¡El enano se las sabe todas!
	defb 0eeh,0bah,093h,0dfh,09ah,091h,09eh,091h,090h,0dfh,08ch,09ah,0dfh,093h,09eh,08ch	; 1bc0
	defb 0dfh,08ch,09eh,09dh,09ah,0dfh,08bh,090h,09bh,09eh,08ch,0deh,0f5h	; 1bd0
; mensaje 89: Maluva te parte en dos la cabeza.
	defb 0b2h,09eh,093h,08ah,089h,09eh,0dfh,08bh,09ah,0dfh,08fh,09eh,08dh,08bh,09ah,0dfh	; 1bdd
	defb 09ah,091h,0dfh,09bh,090h,08ch,0dfh,093h,09eh,0dfh,09ch,09eh,09dh,09ah,085h,09eh	; 1bed
	defb 0d1h,0f5h	; 1bfd
; mensaje 90: ¡Has fallado! El hacha cae al suelo.
	defb 0eeh,0b7h,09eh,08ch,0dfh,099h,09eh,093h,093h,09eh,09bh,090h,0deh,0dfh,0bah,093h	; 1bff
	defb 0dfh,097h,09eh,09ch,097h,09eh,0dfh,09ch,09eh,09ah,0dfh,09eh,093h,0dfh,08ch,08ah	; 1c0f
	defb 09ah,093h,090h,0d1h,0f5h	; 1c1f
; mensaje 91: ¡Le has cortado la cabeza! ¡Maluva se desintegra junto con su hacha!
	defb 0eeh,0b3h,09ah,0dfh,097h,09eh,08ch,0dfh,09ch,090h,08dh,08bh,09eh,09bh,090h,0dfh	; 1c24
	defb 093h,09eh,0dfh,09ch,09eh,09dh,09ah,085h,09eh,0deh,0dfh,0eeh,0b2h,09eh,093h,08ah	; 1c34
	defb 089h,09eh,0dfh,08ch,09ah,0dfh,09bh,09ah,08ch,096h,091h,08bh,09ah,098h,08dh,09eh	; 1c44
	defb 0dfh,095h,08ah,091h,08bh,090h,0dfh,09ch,090h,091h,0dfh,08ch,08ah,0dfh,097h,09eh	; 1c54
	defb 09ch,097h,09eh,0deh,0f5h	; 1c64
; mensaje 92: Pone {14}XYZZY{15}.
	defb 0afh,090h,091h,09ah,0dfh,0f1h,0a7h,0a6h,0a5h,0a5h,0a6h,0f0h,0d1h,0f5h	; 1c69
; mensaje 93: {14}FELICIDADES{15} /  /    Aparece Elfito y te dice: /  /     "Al haber perdido todos /   sus tesoros La Gran Caverna /       no
; tiene razón para /     seguir existiendo y está /      a punto de derrumbarse, /     larguémonos cuanto antes" /  /         y se las pira...
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0f1h,0b9h,0bah,0b3h,0b6h,0bch	; 1c77
	defb 0b6h,0bbh,0beh,0bbh,0bah,0ach,0f0h,0f2h,0f2h,0dfh,0dfh,0dfh,0beh,08fh,09eh,08dh	; 1c87
	defb 09ah,09ch,09ah,0dfh,0bah,093h,099h,096h,08bh,090h,0dfh,086h,0dfh,08bh,09ah,0dfh	; 1c97
	defb 09bh,096h,09ch,09ah,0c5h,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0ddh,0beh,093h,0dfh,097h	; 1ca7
	defb 09eh,09dh,09ah,08dh,0dfh,08fh,09ah,08dh,09bh,096h,09bh,090h,0dfh,08bh,090h,09bh	; 1cb7
	defb 090h,08ch,0f2h,0dfh,0dfh,08ch,08ah,08ch,0dfh,08bh,09ah,08ch,090h,08dh,090h,08ch	; 1cc7
	defb 0dfh,0b3h,09eh,0dfh,0b8h,08dh,09eh,091h,0dfh,0bch,09eh,089h,09ah,08dh,091h,09eh	; 1cd7
	defb 0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,091h,090h,0dfh,08bh,096h,09ah,091h,09ah,0dfh	; 1ce7
	defb 08dh,09eh,085h,0e7h,091h,0dfh,08fh,09eh,08dh,09eh,0f2h,0dfh,0dfh,0dfh,0dfh,08ch	; 1cf7
	defb 09ah,098h,08ah,096h,08dh,0dfh,09ah,087h,096h,08ch,08bh,096h,09ah,091h,09bh,090h	; 1d07
	defb 0dfh,086h,0dfh,09ah,08ch,08bh,0eah,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,09eh,0dfh,08fh	; 1d17
	defb 08ah,091h,08bh,090h,0dfh,09bh,09ah,0dfh,09bh,09ah,08dh,08dh,08ah,092h,09dh,09eh	; 1d27
	defb 08dh,08ch,09ah,0d3h,0f2h,0dfh,0dfh,0dfh,0dfh,093h,09eh,08dh,098h,08ah,0e9h,092h	; 1d37
	defb 090h,091h,090h,08ch,0dfh,09ch,08ah,09eh,091h,08bh,090h,0dfh,09eh,091h,08bh,09ah	; 1d47
	defb 08ch,0ddh,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,086h,0dfh,08ch,09ah	; 1d57
	defb 0dfh,093h,09eh,08ch,0dfh,08fh,096h,08dh,09eh,0d1h,0d1h,0d1h,0f5h	; 1d67
; mensaje 94: Tienes al pájaro enjaulado.
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,09eh,093h,0dfh,08fh,0eah,095h,09eh,08dh,090h	; 1d74
	defb 0dfh,09ah,091h,095h,09eh,08ah,093h,09eh,09bh,090h,0d1h,0f5h	; 1d84
; mensaje 95: Un pajarillo revolotea por la estancia.
	defb 0dfh,0aah,091h,0dfh,08fh,09eh,095h,09eh,08dh,096h,093h,093h,090h,0dfh,08dh,09ah	; 1d90
	defb 089h,090h,093h,090h,08bh,09ah,09eh,0dfh,08fh,090h,08dh,0dfh,093h,09eh,0dfh,09ah	; 1da0
	defb 08ch,08bh,09eh,091h,09ch,096h,09eh,0d1h,0f5h	; 1db0
; mensaje 96: Vale gran mago. El pajarillo se transforma en dragón, y de un flamazo te incinera. 
	defb 0a9h,09eh,093h,09ah,0dfh,098h,08dh,09eh,091h,0dfh,092h,09eh,098h,090h,0d1h,0dfh	; 1db9
	defb 0bah,093h,0dfh,08fh,09eh,095h,09eh,08dh,096h,093h,093h,090h,0dfh,08ch,09ah,0dfh	; 1dc9
	defb 08bh,08dh,09eh,091h,08ch,099h,090h,08dh,092h,09eh,0dfh,09ah,091h,0dfh,09bh,08dh	; 1dd9
	defb 09eh,098h,0e7h,091h,0d3h,0dfh,086h,0dfh,09bh,09ah,0dfh,08ah,091h,0dfh,099h,093h	; 1de9
	defb 09eh,092h,09eh,085h,090h,0dfh,08bh,09ah,0dfh,096h,091h,09ch,096h,091h,09ah,08dh	; 1df9
	defb 09eh,0d1h,0dfh,0f5h	; 1e09
; mensaje 97: Aparece el Terrible Pirata. ¡Te quito _ y me voy a mi entrelazada guarida! 
	defb 0beh,08fh,09eh,08dh,09ah,09ch,09ah,0dfh,09ah,093h,0dfh,0abh,09ah,08dh,08dh,096h	; 1e0d
	defb 09dh,093h,09ah,0dfh,0afh,096h,08dh,09eh,08bh,09eh,0d1h,0dfh,0eeh,0abh,09ah,0dfh	; 1e1d
	defb 08eh,08ah,096h,08bh,090h,0dfh,0a0h,0dfh,086h,0dfh,092h,09ah,0dfh,089h,090h,086h	; 1e2d
	defb 0dfh,09eh,0dfh,092h,096h,0dfh,09ah,091h,08bh,08dh,09ah,093h,09eh,085h,09eh,09bh	; 1e3d
	defb 09eh,0dfh,098h,08ah,09eh,08dh,096h,09bh,09eh,0deh,0dfh,0f5h	; 1e4d
; mensaje 98: Nivel de energia: 
	defb 0b1h,096h,089h,09ah,093h,0dfh,09bh,09ah,0dfh,09ah,091h,09ah,08dh,098h,096h,09eh	; 1e59
	defb 0c5h,0dfh,0f5h	; 1e69
; mensaje 99: No se ve bien.
	defb 0b1h,090h,0dfh,08ch,09ah,0dfh,089h,09ah,0dfh,09dh,096h,09ah,091h,0d1h,0f5h	; 1e6c
; mensaje 100: Las letras están grabadas en la piedra.
	defb 0b3h,09eh,08ch,0dfh,093h,09ah,08bh,08dh,09eh,08ch,0dfh,09ah,08ch,08bh,0eah,091h	; 1e7b
	defb 0dfh,098h,08dh,09eh,09dh,09eh,09bh,09eh,08ch,0dfh,09ah,091h,0dfh,093h,09eh,0dfh	; 1e8b
	defb 08fh,096h,09ah,09bh,08dh,09eh,0d1h,0f5h	; 1e9b
; mensaje 101: ...tras un corto descansito sigues con lo tuyo.
	defb 0d1h,0d1h,0d1h,08bh,08dh,09eh,08ch,0dfh,08ah,091h,0dfh,09ch,090h,08dh,08bh,090h	; 1ea3
	defb 0dfh,09bh,09ah,08ch,09ch,09eh,091h,08ch,096h,08bh,090h,0dfh,08ch,096h,098h,08ah	; 1eb3
	defb 09ah,08ch,0dfh,09ch,090h,091h,0dfh,093h,090h,0dfh,08bh,08ah,086h,090h,0d1h,0f5h	; 1ec3
; mensaje 102: altísimo.
	defb 09eh,093h,08bh,0e8h,08ch,096h,092h,090h,0d1h,0f5h	; 1ed3
; mensaje 103: Intenta hacerte un mapa.
	defb 0b6h,091h,08bh,09ah,091h,08bh,09eh,0dfh,097h,09eh,09ch,09ah,08dh,08bh,09ah,0dfh	; 1edd
	defb 08ah,091h,0dfh,092h,09eh,08fh,09eh,0d1h,0f5h	; 1eed
; mensaje 104: El oso viene contigo.
	defb 0dfh,0bah,093h,0dfh,090h,08ch,090h,0dfh,089h,096h,09ah,091h,09ah,0dfh,09ch,090h	; 1ef6
	defb 091h,08bh,096h,098h,090h,0d1h,0f5h	; 1f06
; mensaje 105: No hace falta. 
	defb 0b1h,090h,0dfh,097h,09eh,09ch,09ah,0dfh,099h,09eh,093h,08bh,09eh,0d1h,0dfh,0f5h	; 1f0d
; mensaje 106: {14}EL ENCUENTRO{15}
	defb 0f1h,0bah,0b3h,0dfh,0bah,0b1h,0bch,0aah,0bah,0b1h,0abh,0adh,0b0h,0f0h,0f5h	; 1f1d
; mensaje 107: Programación:
	defb 0afh,08dh,090h,098h,08dh,09eh,092h,09eh,09ch,096h,0e7h,091h,0c5h,0f5h	; 1f2c
; mensaje 108: Pone "{14}OID{15}".
	defb 0afh,090h,091h,09ah,0dfh,0ddh,0f1h,0b0h,0b6h,0bbh,0f0h,0ddh,0d1h,0f5h	; 1f3a
; mensaje 109: ...¡y falla por poco!
	defb 0d1h,0d1h,0d1h,0eeh,086h,0dfh,099h,09eh,093h,093h,09eh,0dfh,08fh,090h,08dh,0dfh	; 1f48
	defb 08fh,090h,09ch,090h,0deh,0f5h	; 1f58
; mensaje 110: Utiliza la magia.
	defb 0aah,08bh,096h,093h,096h,085h,09eh,0dfh,093h,09eh,0dfh,092h,09eh,098h,096h,09eh	; 1f5e
	defb 0d1h,0f5h	; 1f6e
; mensaje 111: Caes por el precipicio y te estampas contra el suelo.
	defb 0bch,09eh,09ah,08ch,0dfh,08fh,090h,08dh,0dfh,09ah,093h,0dfh,08fh,08dh,09ah,09ch	; 1f70
	defb 096h,08fh,096h,09ch,096h,090h,0dfh,086h,0dfh,08bh,09ah,0dfh,09ah,08ch,08bh,09eh	; 1f80
	defb 092h,08fh,09eh,08ch,0dfh,09ch,090h,091h,08bh,08dh,09eh,0dfh,09ah,093h,0dfh,08ch	; 1f90
	defb 08ah,09ah,093h,090h,0d1h,0f5h	; 1fa0
; mensaje 112: ¡Boing! ¡Boong!
	defb 0eeh,0bdh,090h,096h,091h,098h,0deh,0dfh,0eeh,0bdh,090h,090h,091h,098h,0deh,0f5h	; 1fa6
; mensaje 113: No sel puñetelo.
	defb 0b1h,090h,0dfh,08ch,09ah,093h,0dfh,08fh,08ah,0e5h,09ah,08bh,09ah,093h,090h,0d1h	; 1fb6
	defb 0f5h	; 1fc6
; mensaje 114: Coger se escribe con `G'.
	defb 0bch,090h,098h,09ah,08dh,0dfh,08ch,09ah,0dfh,09ah,08ch,09ch,08dh,096h,09dh,09ah	; 1fc7
	defb 0dfh,09ch,090h,091h,0dfh,09fh,0b8h,0d8h,0d1h,0f5h	; 1fd7
; mensaje 115: La magia hace temblar la cueva.
	defb 0b3h,09eh,0dfh,092h,09eh,098h,096h,09eh,0dfh,097h,09eh,09ch,09ah,0dfh,08bh,09ah	; 1fe1
	defb 092h,09dh,093h,09eh,08dh,0dfh,093h,09eh,0dfh,09ch,08ah,09ah,089h,09eh,0d1h,0f5h	; 1ff1
; mensaje 116: La serpiente se está poniendo nerviosa.
	defb 0b3h,09eh,0dfh,08ch,09ah,08dh,08fh,096h,09ah,091h,08bh,09ah,0dfh,08ch,09ah,0dfh	; 2001
	defb 09ah,08ch,08bh,0eah,0dfh,08fh,090h,091h,096h,09ah,091h,09bh,090h,0dfh,091h,09ah	; 2011
	defb 08dh,089h,096h,090h,08ch,09eh,0d1h,0f5h	; 2021
; mensaje 117: No hay ninguna salida
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,096h,091h,098h,08ah,091h,09eh,0dfh,08ch	; 2029
	defb 09eh,093h,096h,09bh,09eh,0f5h	; 2039
; mensaje 118: Sur
	defb 0ach,08ah,08dh,0f5h	; 203f
; mensaje 119: Este
	defb 0bah,08ch,08bh,09ah,0f5h	; 2043
; mensaje 120: Oeste
	defb 0b0h,09ah,08ch,08bh,09ah,0f5h	; 2048
; mensaje 121: Noreste
	defb 0b1h,090h,08dh,09ah,08ch,08bh,09ah,0f5h	; 204e
; mensaje 122: Noroeste
	defb 0b1h,090h,08dh,090h,09ah,08ch,08bh,09ah,0f5h	; 2056
; mensaje 123: Sureste
	defb 0ach,08ah,08dh,09ah,08ch,08bh,09ah,0f5h	; 205f
; mensaje 124: Suroeste
	defb 0ach,08ah,08dh,090h,09ah,08ch,08bh,09ah,0f5h	; 2067
; mensaje 125: Subir
	defb 0ach,08ah,09dh,096h,08dh,0f5h	; 2070
; mensaje 126: Bajar
	defb 0bdh,09eh,095h,09eh,08dh,0f5h	; 2076
; mensaje 127: Entrar
	defb 0bah,091h,08bh,08dh,09eh,08dh,0f5h	; 207c
; mensaje 128: Salir
	defb 0ach,09eh,093h,096h,08dh,0f5h	; 2083
; mensaje 129: Norte
	defb 0b1h,090h,08dh,08bh,09ah,0f5h	; 2089
; mensaje 130: Las salidas posibles son 
	defb 0b3h,09eh,08ch,0dfh,08ch,09eh,093h,096h,09bh,09eh,08ch,0dfh,08fh,090h,08ch,096h	; 208f
	defb 09dh,093h,09ah,08ch,0dfh,08ch,090h,091h,0dfh,0f5h	; 209f
; mensaje 131: .
	defb 0d1h,0f5h	; 20a9
; mensaje 132: , 
	defb 0d3h,0dfh,0f5h	; 20ab
; mensaje 133: y 
	defb 0dfh,086h,0dfh,0f5h	; 20ae
; mensaje 134: La única salida es 
	defb 0b3h,09eh,0dfh,0e6h,091h,096h,09ch,09eh,0dfh,08ch,09eh,093h,096h,09bh,09eh,0dfh	; 20b2
	defb 09ah,08ch,0dfh,0f5h	; 20c2
; mensaje 135: ***{14}RECOLECTOR DE TESOROS{15}*** /  / 
	defb 0d5h,0d5h,0d5h,0f1h,0adh,0bah,0bch,0b0h,0b3h,0bah,0bch,0abh,0b0h,0adh,0dfh,0bbh	; 20c6
	defb 0bah,0dfh,0abh,0bah,0ach,0b0h,0adh,0b0h,0ach,0f0h,0d5h,0d5h,0d5h,0f2h,0f2h,0f5h	; 20d6
; mensaje 136: Animo, solo te faltan 
	defb 0beh,091h,096h,092h,090h,0d3h,0dfh,08ch,090h,093h,090h,0dfh,08bh,09ah,0dfh,099h	; 20e6
	defb 09eh,093h,08bh,09eh,091h,0dfh,0f5h	; 20f6
; mensaje 137: Si no has perdido el último tesoro vencerás a la Gran Caverna.
	defb 0ach,096h,0dfh,091h,090h,0dfh,097h,09eh,08ch,0dfh,08fh,09ah,08dh,09bh,096h,09bh	; 20fd
	defb 090h,0dfh,09ah,093h,0dfh,0e6h,093h,08bh,096h,092h,090h,0dfh,08bh,09ah,08ch,090h	; 210d
	defb 08dh,090h,0dfh,089h,09ah,091h,09ch,09ah,08dh,0eah,08ch,0dfh,09eh,0dfh,093h,09eh	; 211d
	defb 0dfh,0b8h,08dh,09eh,091h,0dfh,0bch,09eh,089h,09ah,08dh,091h,09eh,0d1h,0f5h	; 212d
; mensaje 138: La figura te imita.
	defb 0b3h,09eh,0dfh,099h,096h,098h,08ah,08dh,09eh,0dfh,08bh,09ah,0dfh,096h,092h,096h	; 213c
	defb 08bh,09eh,0d1h,0f5h	; 214c
; mensaje 139: El espejo, en éstos momentos, solo refleja la ventana vacía de la habitación situada al otro lado del abismo.
	defb 0bah,093h,0dfh,09ah,08ch,08fh,09ah,095h,090h,0d3h,0dfh,09ah,091h,0dfh,0e9h,08ch	; 2150
	defb 08bh,090h,08ch,0dfh,092h,090h,092h,09ah,091h,08bh,090h,08ch,0d3h,0dfh,08ch,090h	; 2160
	defb 093h,090h,0dfh,08dh,09ah,099h,093h,09ah,095h,09eh,0dfh,093h,09eh,0dfh,089h,09ah	; 2170
	defb 091h,08bh,09eh,091h,09eh,0dfh,089h,09eh,09ch,0e8h,09eh,0dfh,09bh,09ah,0dfh,093h	; 2180
	defb 09eh,0dfh,097h,09eh,09dh,096h,08bh,09eh,09ch,096h,0e7h,091h,0dfh,08ch,096h,08bh	; 2190
	defb 08ah,09eh,09bh,09eh,0dfh,09eh,093h,0dfh,090h,08bh,08dh,090h,0dfh,093h,09eh,09bh	; 21a0
	defb 090h,0dfh,09bh,09ah,093h,0dfh,09eh,09dh,096h,08ch,092h,090h,0d1h,0f5h	; 21b0
; mensaje 140: Dirección:
	defb 0bbh,096h,08dh,09ah,09ch,09ch,096h,0e7h,091h,0c5h,0f5h	; 21be
; mensaje 141: La jaula está vacía.
	defb 0b3h,09eh,0dfh,095h,09eh,08ah,093h,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,089h,09eh	; 21c9
	defb 09ch,0e8h,09eh,0d1h,0f5h	; 21d9
; mensaje 142: Está volando.
	defb 0bah,08ch,08bh,0eah,0dfh,089h,090h,093h,09eh,091h,09bh,090h,0d1h,0f5h	; 21de
; mensaje 143: La niebla te lo impide.
	defb 0b3h,09eh,0dfh,091h,096h,09ah,09dh,093h,09eh,0dfh,08bh,09ah,0dfh,093h,090h,0dfh	; 21ec
	defb 096h,092h,08fh,096h,09bh,09ah,0d1h,0f5h	; 21fc
; mensaje 144: Es una raja muy profunda.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,08dh,09eh,095h,09eh,0dfh,092h,08ah,086h,0dfh	; 2204
	defb 08fh,08dh,090h,099h,08ah,091h,09bh,09eh,0d1h,0f5h	; 2214
; mensaje 145: ¡Bien hecho! /  / Todos los habitantes del valle / han venido a admirar al nuevo: /  /        {14}MAESTRO AVENTURERO{15} /  /  A tus
; pies aparecen todos los /      tesoros conquistados. /  / El equipo A.D. /  te invita a participar en su / próxima aventura. /
; /  / 
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,0eeh,0bdh,096h,09ah,091h,0dfh,097h	; 221e
	defb 09ah,09ch,097h,090h,0deh,0f2h,0f2h,0abh,090h,09bh,090h,08ch,0dfh,093h,090h,08ch	; 222e
	defb 0dfh,097h,09eh,09dh,096h,08bh,09eh,091h,08bh,09ah,08ch,0dfh,09bh,09ah,093h,0dfh	; 223e
	defb 089h,09eh,093h,093h,09ah,0f2h,097h,09eh,091h,0dfh,089h,09ah,091h,096h,09bh,090h	; 224e
	defb 0dfh,09eh,0dfh,09eh,09bh,092h,096h,08dh,09eh,08dh,0dfh,09eh,093h,0dfh,091h,08ah	; 225e
	defb 09ah,089h,090h,0c5h,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0f1h,0b2h,0beh	; 226e
	defb 0bah,0ach,0abh,0adh,0b0h,0dfh,0beh,0a9h,0bah,0b1h,0abh,0aah,0adh,0bah,0adh,0b0h	; 227e
	defb 0f0h,0f2h,0f2h,0dfh,0beh,0dfh,08bh,08ah,08ch,0dfh,08fh,096h,09ah,08ch,0dfh,09eh	; 228e
	defb 08fh,09eh,08dh,09ah,09ch,09ah,091h,0dfh,08bh,090h,09bh,090h,08ch,0dfh,093h,090h	; 229e
	defb 08ch,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,08bh,09ah,08ch,090h,08dh,090h,08ch,0dfh,09ch	; 22ae
	defb 090h,091h,08eh,08ah,096h,08ch,08bh,09eh,09bh,090h,08ch,0d1h,0f2h,0f2h,080h,080h	; 22be
	defb 080h,080h,080h,080h,080h,080h,0bah,093h,0dfh,09ah,08eh,08ah,096h,08fh,090h,0dfh	; 22ce
	defb 0beh,0d1h,0bbh,0d1h,0f2h,0dfh,08bh,09ah,0dfh,096h,091h,089h,096h,08bh,09eh,0dfh	; 22de
	defb 09eh,0dfh,08fh,09eh,08dh,08bh,096h,09ch,096h,08fh,09eh,08dh,0dfh,09ah,091h,0dfh	; 22ee
	defb 08ch,08ah,0f2h,080h,080h,080h,080h,080h,080h,080h,08fh,08dh,0e7h,087h,096h,092h	; 22fe
	defb 09eh,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh,09eh,0d1h,0f2h,0f2h,0f2h,0f5h	; 230e
; mensaje 146: Mágicamente, dándote otra oportunidad de vivir, la puerta se abre...
	defb 0b2h,0eah,098h,096h,09ch,09eh,092h,09ah,091h,08bh,09ah,0d3h,0dfh,09bh,0eah,091h	; 231d
	defb 09bh,090h,08bh,09ah,0dfh,090h,08bh,08dh,09eh,0dfh,090h,08fh,090h,08dh,08bh,08ah	; 232d
	defb 091h,096h,09bh,09eh,09bh,0dfh,09bh,09ah,0dfh,089h,096h,089h,096h,08dh,0d3h,0dfh	; 233d
	defb 093h,09eh,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,0dfh,08ch,09ah,0dfh,09eh,09dh,08dh	; 234d
	defb 09ah,0d1h,0d1h,0d1h,0f5h	; 235d
; mensaje 147: Te encuentras en una pequeña cueva, rodeado de húmedas rocas. Los rayos del sol penetran a través de los barrotes de la cerrada reja. Hacia
; el Oeste sale un pasadizo bajo y oscuro que se pierde en el misterio.
	defb 0abh,09ah,0dfh,09ah,091h,09ch,08ah,09ah,091h,08bh,08dh,09eh,08ch,0dfh,09ah,091h	; 2362
	defb 0dfh,08ah,091h,09eh,0dfh,08fh,09ah,08eh,08ah,09ah,0e5h,09eh,0dfh,09ch,08ah,09ah	; 2372
	defb 089h,09eh,0d3h,0dfh,08dh,090h,09bh,09ah,09eh,09bh,090h,0dfh,09bh,09ah,0dfh,097h	; 2382
	defb 0e6h,092h,09ah,09bh,09eh,08ch,0dfh,08dh,090h,09ch,09eh,08ch,0d1h,0dfh,0b3h,090h	; 2392
	defb 08ch,0dfh,08dh,09eh,086h,090h,08ch,0dfh,09bh,09ah,093h,0dfh,08ch,090h,093h,0dfh	; 23a2
	defb 08fh,09ah,091h,09ah,08bh,08dh,09eh,091h,0dfh,09eh,0dfh,08bh,08dh,09eh,089h,0e9h	; 23b2
	defb 08ch,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,09dh,09eh,08dh,08dh,090h,08bh,09ah	; 23c2
	defb 08ch,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,09eh,0dfh	; 23d2
	defb 08dh,09ah,095h,09eh,0d1h,0dfh,0b7h,09eh,09ch,096h,09eh,0dfh,09ah,093h,0dfh,0b0h	; 23e2
	defb 09ah,08ch,08bh,09ah,0dfh,08ch,09eh,093h,09ah,0dfh,08ah,091h,0dfh,08fh,09eh,08ch	; 23f2
	defb 09eh,09bh,096h,085h,090h,0dfh,09dh,09eh,095h,090h,0dfh,086h,0dfh,090h,08ch,09ch	; 2402
	defb 08ah,08dh,090h,0dfh,08eh,08ah,09ah,0dfh,08ch,09ah,0dfh,08fh,096h,09ah,08dh,09bh	; 2412
	defb 09ah,0dfh,09ah,091h,0dfh,09ah,093h,0dfh,092h,096h,08ch,08bh,09ah,08dh,096h,090h	; 2422
	defb 0d1h,0f5h	; 2432
; mensaje 148: Te encuentras en la salida al exterior de la cueva. Vuelves a ver los rayos del sol.
	defb 0abh,09ah,0dfh,09ah,091h,09ch,08ah,09ah,091h,08bh,08dh,09eh,08ch,0dfh,09ah,091h	; 2434
	defb 0dfh,093h,09eh,0dfh,08ch,09eh,093h,096h,09bh,09eh,0dfh,09eh,093h,0dfh,09ah,087h	; 2444
	defb 08bh,09ah,08dh,096h,090h,08dh,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,09ch,08ah,09ah	; 2454
	defb 089h,09eh,0d1h,0dfh,0a9h,08ah,09ah,093h,089h,09ah,08ch,0dfh,09eh,0dfh,089h,09ah	; 2464
	defb 08dh,0dfh,093h,090h,08ch,0dfh,08dh,09eh,086h,090h,08ch,0dfh,09bh,09ah,093h,0dfh	; 2474
	defb 08ch,090h,093h,0d1h,0f5h	; 2484
; mensaje 149: Pone: "{14}GRACIAS POR HABER TRAIDO LUZ A ESTA TRISTE HABITACION{15}"
	defb 0afh,090h,091h,09ah,0c5h,0dfh,0ddh,0f1h,0b8h,0adh,0beh,0bch,0b6h,0beh,0ach,0dfh	; 2489
	defb 0afh,0b0h,0adh,0dfh,0b7h,0beh,0bdh,0bah,0adh,0dfh,0abh,0adh,0beh,0b6h,0bbh,0b0h	; 2499
	defb 0dfh,0b3h,0aah,0a5h,0dfh,0beh,0dfh,0bah,0ach,0abh,0beh,0dfh,0abh,0adh,0b6h,0ach	; 24a9
	defb 0abh,0bah,0dfh,0b7h,0beh,0bdh,0b6h,0abh,0beh,0bch,0b6h,0b0h,0b1h,0f0h,0ddh,0f5h	; 24b9
; mensaje 150: Con un click la puerta se cierra mágicamente...
	defb 0bch,090h,091h,0dfh,08ah,091h,0dfh,09ch,093h,096h,09ch,094h,0dfh,093h,09eh,0dfh	; 24c9
	defb 08fh,08ah,09ah,08dh,08bh,09eh,0dfh,08ch,09ah,0dfh,09ch,096h,09ah,08dh,08dh,09eh	; 24d9
	defb 0dfh,092h,0eah,098h,096h,09ch,09eh,092h,09ah,091h,08bh,09ah,0d1h,0d1h,0d1h,0f5h	; 24e9
; mensaje 151: @ es un tesoro.
	defb 0bfh,0dfh,09ah,08ch,0dfh,08ah,091h,0dfh,08bh,09ah,08ch,090h,08dh,090h,0d1h,0f5h	; 24f9
; mensaje 152: @ es un objeto.
	defb 0bfh,0dfh,09ah,08ch,0dfh,08ah,091h,0dfh,090h,09dh,095h,09ah,08bh,090h,0d1h,0f5h	; 2509
; mensaje 153: Es un puente colgante muy peligroso.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08fh,08ah,09ah,091h,08bh,09ah,0dfh,09ch,090h,093h	; 2519
	defb 098h,09eh,091h,08bh,09ah,0dfh,092h,08ah,086h,0dfh,08fh,09ah,093h,096h,098h,08dh	; 2529
	defb 090h,08ch,090h,0d1h,0f5h	; 2539
; mensaje 154: Es un puente mágico.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08fh,08ah,09ah,091h,08bh,09ah,0dfh,092h,0eah,098h	; 253e
	defb 096h,09ch,090h,0d1h,0f5h	; 254e
; mensaje 155: Es muy grande.
	defb 0bah,08ch,0dfh,092h,08ah,086h,0dfh,098h,08dh,09eh,091h,09bh,09ah,0d1h,0f5h	; 2553
; mensaje 156: Se la comería hasta un oso.
	defb 0ach,09ah,0dfh,093h,09eh,0dfh,09ch,090h,092h,09ah,08dh,0e8h,09eh,0dfh,097h,09eh	; 2562
	defb 08ch,08bh,09eh,0dfh,08ah,091h,0dfh,090h,08ch,090h,0d1h,0f5h	; 2572
; mensaje 157: Neptuno las abría fácilmente con sus tres dientes.
	defb 0b1h,09ah,08fh,08bh,08ah,091h,090h,0dfh,093h,09eh,08ch,0dfh,09eh,09dh,08dh,0e8h	; 257e
	defb 09eh,0dfh,099h,0eah,09ch,096h,093h,092h,09ah,091h,08bh,09ah,0dfh,09ch,090h,091h	; 258e
	defb 0dfh,08ch,08ah,08ch,0dfh,08bh,08dh,09ah,08ch,0dfh,09bh,096h,09ah,091h,08bh,09ah	; 259e
	defb 08ch,0d1h,0f5h	; 25ae
; mensaje 158: Es la llave del zoológico subterráneo de los Reyes Elfos.
	defb 0bah,08ch,0dfh,093h,09eh,0dfh,093h,093h,09eh,089h,09ah,0dfh,09bh,09ah,093h,0dfh	; 25b1
	defb 085h,090h,090h,093h,0e7h,098h,096h,09ch,090h,0dfh,08ch,08ah,09dh,08bh,09ah,08dh	; 25c1
	defb 08dh,0eah,091h,09ah,090h,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,0adh,09ah,086h	; 25d1
	defb 09ah,08ch,0dfh,0bah,093h,099h,090h,08ch,0d1h,0f5h	; 25e1
; mensaje 159: Debido a tu retorcida curiosidad te pringas todo, ¡Cochino!
	defb 0bbh,09ah,09dh,096h,09bh,090h,0dfh,09eh,0dfh,08bh,08ah,0dfh,08dh,09ah,08bh,090h	; 25eb
	defb 08dh,09ch,096h,09bh,09eh,0dfh,09ch,08ah,08dh,096h,090h,08ch,096h,09bh,09eh,09bh	; 25fb
	defb 0dfh,08bh,09ah,0dfh,08fh,08dh,096h,091h,098h,09eh,08ch,0dfh,08bh,090h,09bh,090h	; 260b
	defb 0d3h,0dfh,0eeh,0bch,090h,09ch,097h,096h,091h,090h,0deh,0f5h	; 261b
; mensaje 160: El precipicio queda al 
	defb 0dfh,0bah,093h,0dfh,08fh,08dh,09ah,09ch,096h,08fh,096h,09ch,096h,090h,0dfh,08eh	; 2627
	defb 08ah,09ah,09bh,09eh,0dfh,09eh,093h,0dfh,0f5h	; 2637
; mensaje 161: Usa otros sentidos o la magia.
	defb 0aah,08ch,09eh,0dfh,090h,08bh,08dh,090h,08ch,0dfh,08ch,09ah,091h,08bh,096h,09bh	; 2640
	defb 090h,08ch,0dfh,090h,0dfh,093h,09eh,0dfh,092h,09eh,098h,096h,09eh,0d1h,0f5h	; 2650
; mensaje 162: Tambien participaron: Eva Samitier, Juan Darder, Juanjo Muñoz y Tim Gilberts (some bugs).
	defb 0abh,09eh,092h,09dh,096h,09ah,091h,0dfh,08fh,09eh,08dh,08bh,096h,09ch,096h,08fh	; 265f
	defb 09eh,08dh,090h,091h,0c5h,0dfh,0bah,089h,09eh,0dfh,0ach,09eh,092h,096h,08bh,096h	; 266f
	defb 09ah,08dh,0d3h,0dfh,0b5h,08ah,09eh,091h,0dfh,0bbh,09eh,08dh,09bh,09ah,08dh,0d3h	; 267f
	defb 0dfh,0b5h,08ah,09eh,091h,095h,090h,0dfh,0b2h,08ah,0e5h,090h,085h,0dfh,086h,0dfh	; 268f
	defb 0abh,096h,092h,0dfh,0b8h,096h,093h,09dh,09ah,08dh,08bh,08ch,0dfh,0d7h,08ch,090h	; 269f
	defb 092h,09ah,0dfh,09dh,08ah,098h,08ch,0d6h,0d1h,0f5h	; 26af

; ===== LOS MENSAJES: donde esta cada texto =====
DATA_mensajes:
; donde empieza cada uno
	defw 00cf1h,00d08h,00d26h,00d36h,00d51h,00d69h,00d7ch,00d8ch	; 26b9
	defw 00daeh,00deah,00e02h,00e4bh,00e78h,00e95h,00ec6h,00edbh	; 26c9
	defw 00f85h,00f9ch,00fc5h,01053h,01093h,010d0h,01112h,01146h	; 26d9
	defw 01195h,011a2h,011beh,011e7h,01263h,012d0h,0130eh,01342h	; 26e9
	defw 01373h,0138eh,013a5h,013dbh,013e7h,01437h,0147fh,014bah	; 26f9
	defw 014deh,0151ah,015d2h,01634h,01665h,016a2h,016d2h,016e3h	; 2709
	defw 01703h,01768h,01790h,017b2h,0182fh,0187fh,0188fh,018c1h	; 2719
	defw 018e4h,018fbh,0191bh,0193ch,0195ah,01972h,0197ch,0197dh	; 2729
	defw 01987h,0199ah,019a6h,019b4h,019c2h,019d0h,019dah,019e3h	; 2739
	defw 019f0h,01a0bh,01a35h,01a5ah,01a76h,01a9fh,01aafh,01ab7h	; 2749
	defw 01ac1h,01ad3h,01ae4h,01af8h,01b0eh,01b47h,01b73h,01b94h	; 2759
	defw 01bc0h,01bddh,01bffh,01c24h,01c69h,01c77h,01d74h,01d90h	; 2769
	defw 01db9h,01e0dh,01e59h,01e6ch,01e7bh,01ea3h,01ed3h,01eddh	; 2779
	defw 01ef6h,01f0dh,01f1dh,01f2ch,01f3ah,01f48h,01f5eh,01f70h	; 2789
	defw 01fa6h,01fb6h,01fc7h,01fe1h,02001h,02029h,0203fh,02043h	; 2799
	defw 02048h,0204eh,02056h,0205fh,02067h,02070h,02076h,0207ch	; 27a9
	defw 02083h,02089h,0208fh,020a9h,020abh,020aeh,020b2h,020c6h	; 27b9
	defw 020e6h,020fdh,0213ch,02150h,021beh,021c9h,021deh,021ech	; 27c9
	defw 02204h,0221eh,0231dh,02362h,02434h,02489h,024c9h,024f9h	; 27d9
	defw 02509h,02519h,0253eh,02553h,02562h,0257eh,025b1h,025ebh	; 27e9
	defw 02627h,02640h,0265fh	; 27f9

; ===== LOS OBJETOS: los textos, con los bits al reves =====
DATA_nombres_de_objetos_0:
; objeto 0: Una linterna encendida{14}01{15}
	defb 0aah,091h,09eh,0dfh,093h,096h,091h,08bh,09ah,08dh,091h,09eh,0dfh,09ah,091h,09ch	; 27ff
	defb 09ah,091h,09bh,096h,09bh,09eh,0f1h,080h,0cfh,0ceh,0f0h,0f5h	; 280f
; objeto 1: Una moneda{14}23{15}
	defb 0aah,091h,09eh,0dfh,092h,090h,091h,09ah,09bh,09eh,0f1h,080h,0cdh,0cch,0f0h,0f5h	; 281b
; objeto 2: Una linterna apagada{14}01{15}
	defb 0aah,091h,09eh,0dfh,093h,096h,091h,08bh,09ah,08dh,091h,09eh,0dfh,09eh,08fh,09eh	; 282b
	defb 098h,09eh,09bh,09eh,0f1h,080h,0cfh,0ceh,0f0h,0f5h	; 283b
; objeto 3: Una tortilla{14}?/{15}
	defb 0aah,091h,09eh,0dfh,08bh,090h,08dh,08bh,096h,093h,093h,09eh,0f1h,080h,0c0h,0d0h	; 2845
	defb 0f0h,0f5h	; 2855
; objeto 4: Una botella{14}&'{15}
	defb 0aah,091h,09eh,0dfh,09dh,090h,08bh,09ah,093h,093h,09eh,0f1h,080h,0d9h,0d8h,0f0h	; 2857
	defb 0f5h	; 2867
; objeto 5: Una botella con agua{14}*+{15}
	defb 0aah,091h,09eh,0dfh,09dh,090h,08bh,09ah,093h,093h,09eh,0dfh,09ch,090h,091h,0dfh	; 2868
	defb 09eh,098h,08ah,09eh,0f1h,080h,0d5h,0d4h,0f0h,0f5h	; 2878
; objeto 6: Una llave{14},-{15}
	defb 0aah,091h,09eh,0dfh,093h,093h,09eh,089h,09ah,0f1h,080h,0d3h,0d2h,0f0h,0f5h	; 2882
; objeto 7: Una pila{14}45{15}
	defb 0aah,091h,09eh,0dfh,08fh,096h,093h,09eh,0f1h,080h,0cbh,0cah,0f0h,0f5h	; 2891
; objeto 8: Una jaula{14}ab{15}
	defb 0aah,091h,09eh,0dfh,095h,09eh,08ah,093h,09eh,0f1h,080h,09eh,09dh,0f0h,0f5h	; 289f
; objeto 9: Una varita mágica{14}ef{15}
	defb 0aah,091h,09eh,0dfh,089h,09eh,08dh,096h,08bh,09eh,0dfh,092h,0eah,098h,096h,09ch	; 28ae
	defb 09eh,0f1h,080h,09ah,099h,0f0h,0f5h	; 28be
; objeto 10: Una jaula con pájaro{14}=~{15}
	defb 0aah,091h,09eh,0dfh,095h,09eh,08ah,093h,09eh,0dfh,09ch,090h,091h,0dfh,08fh,0eah	; 28c5
	defb 095h,09eh,08dh,090h,0f1h,080h,0c2h,081h,0f0h,0f5h	; 28d5
; objeto 11: Una botella con aceite{14}*+{15}
	defb 0aah,091h,09eh,0dfh,09dh,090h,08bh,09ah,093h,093h,09eh,0dfh,09ch,090h,091h,0dfh	; 28df
	defb 09eh,09ch,09ah,096h,08bh,09ah,0f1h,080h,0d5h,0d4h,0f0h,0f5h	; 28ef
; objeto 12: Un hueso humano algo chamuscado{14}89{15}
	defb 0aah,091h,0dfh,097h,08ah,09ah,08ch,090h,0dfh,097h,08ah,092h,09eh,091h,090h,0dfh	; 28fb
	defb 09eh,093h,098h,090h,0dfh,09ch,097h,09eh,092h,08ah,08ch,09ch,09eh,09bh,090h,0f1h	; 290b
	defb 080h,0c7h,0c6h,0f0h,0f5h	; 291b
; objeto 13: Una almohada{14}#${15}
	defb 0aah,091h,09eh,0dfh,09eh,093h,092h,090h,097h,09eh,09bh,09eh,0f1h,080h,0dch,0dbh	; 2920
	defb 0f0h,0f5h	; 2930
; objeto 14: Un hacha{14}ut{15}
	defb 0aah,091h,0dfh,097h,09eh,09ch,097h,09eh,0f1h,080h,08ah,08bh,0f0h,0f5h	; 2932
; objeto 15: Un canto rodado{14}:{15}
	defb 0aah,091h,0dfh,09ch,09eh,091h,08bh,090h,0dfh,08dh,090h,09bh,09eh,09bh,090h,0f1h	; 2940
	defb 080h,0c5h,0f0h,0f5h	; 2950
; objeto 16: Una pepita de oro{14}>{15}
	defb 0aah,091h,09eh,0dfh,08fh,09ah,08fh,096h,08bh,09eh,0dfh,09bh,09ah,0dfh,090h,08dh	; 2954
	defb 090h,0f1h,080h,0c1h,0f0h,0f5h	; 2964
; objeto 17: Un diamante{14}ij{15}
	defb 0aah,091h,0dfh,09bh,096h,09eh,092h,09eh,091h,08bh,09ah,0f1h,080h,096h,095h,0f0h	; 296a
	defb 0f5h	; 297a
; objeto 18: Una barra de titanio{14}pq{15}
	defb 0aah,091h,09eh,0dfh,09dh,09eh,08dh,08dh,09eh,0dfh,09bh,09ah,0dfh,08bh,096h,08bh	; 297b
	defb 09eh,091h,096h,090h,0f1h,080h,08fh,08eh,0f0h,0f5h	; 298b
; objeto 19: Una joya{14}rs{15}
	defb 0aah,091h,09eh,0dfh,095h,090h,086h,09eh,0f1h,080h,08dh,08ch,0f0h,0f5h	; 2995
; objeto 20: Unas especias indias{14}%{15}
	defb 0aah,091h,09eh,08ch,0dfh,09ah,08ch,08fh,09ah,09ch,096h,09eh,08ch,0dfh,096h,091h	; 29a3
	defb 09bh,096h,09eh,08ch,0f1h,080h,0dah,0f0h,0f5h	; 29b3
; objeto 21: Una alfombra persa{14}gh{15}
	defb 0aah,091h,09eh,0dfh,09eh,093h,099h,090h,092h,09dh,08dh,09eh,0dfh,08fh,09ah,08dh	; 29bc
	defb 08ch,09eh,0f1h,080h,098h,097h,0f0h,0f5h	; 29cc
; objeto 22: Un tridente marino{14}vw{15}
	defb 0aah,091h,0dfh,08bh,08dh,096h,09bh,09ah,091h,08bh,09ah,0dfh,092h,09eh,08dh,096h	; 29d4
	defb 091h,090h,0f1h,080h,089h,088h,0f0h,0f5h	; 29e4
; objeto 23: Una gran perla{14}x{15}
	defb 0aah,091h,09eh,0dfh,098h,08dh,09eh,091h,0dfh,08fh,09ah,08dh,093h,09eh,0f1h,080h	; 29ec
	defb 087h,0f0h,0f5h	; 29fc
; objeto 24: Un huevo de oro{14}m{15}
	defb 0aah,091h,0dfh,097h,08ah,09ah,089h,090h,0dfh,09bh,09ah,0dfh,090h,08dh,090h,0f1h	; 29ff
	defb 080h,092h,0f0h,0f5h	; 2a0f
; objeto 25: Una cadena de plata{14}{}{15}
	defb 0aah,091h,09eh,0dfh,09ch,09eh,09bh,09ah,091h,09eh,0dfh,09bh,09ah,0dfh,08fh,093h	; 2a13
	defb 09eh,08bh,09eh,0f1h,080h,084h,082h,0f0h,0f5h	; 2a23
; objeto 26: Una pirámide de platino{14}cd{15}
	defb 0aah,091h,09eh,0dfh,08fh,096h,08dh,0eah,092h,096h,09bh,09ah,0dfh,09bh,09ah,0dfh	; 2a2c
	defb 08fh,093h,09eh,08bh,096h,091h,090h,0f1h,080h,09ch,09bh,0f0h,0f5h	; 2a3c
; objeto 27: Una esmeralda{14}kl{15}
	defb 0aah,091h,09eh,0dfh,09ah,08ch,092h,09ah,08dh,09eh,093h,09bh,09eh,0f1h,080h,094h	; 2a49
	defb 093h,0f0h,0f5h	; 2a59
; objeto 28: Un jarrón chino{14}yz{15}
	defb 0aah,091h,0dfh,095h,09eh,08dh,08dh,0e7h,091h,0dfh,09ch,097h,096h,091h,090h,0f1h	; 2a5c
	defb 080h,086h,085h,0f0h,0f5h	; 2a6c
; objeto 29: Un garfio de oro{14}no{15}
	defb 0aah,091h,0dfh,098h,09eh,08dh,099h,096h,090h,0dfh,09bh,09ah,0dfh,090h,08dh,090h	; 2a71
	defb 0f1h,080h,091h,090h,0f0h,0f5h	; 2a81

; ===== LOS OBJETOS: donde esta cada texto =====
DATA_nombres_de_objetos:
; donde empieza cada uno
	defw 027ffh,0281bh,0282bh,02845h,02857h,02868h,02882h,02891h	; 2a87
	defw 0289fh,028aeh,028c5h,028dfh,028fbh,02920h,02932h,02940h	; 2a97
	defw 02954h,0296ah,0297bh,02995h,029a3h,029bch,029d4h,029ech	; 2aa7
	defw 029ffh,02a13h,02a2ch,02a49h,02a5ch,02a71h	; 2ab7

; ===== LAS LOCALIDADES: los textos, con los bits al reves =====
DATA_localidades_0:
; localidad 0: 
	defb 0f5h	; 2ac3
; localidad 1: 
	defb 0f5h	; 2ac4
; localidad 2: 
	defb 0f5h	; 2ac5
; localidad 3: 
	defb 0f5h	; 2ac6
; localidad 4: Gateas trabajosamente sobre cantos rodados en un pasadizo muy bajo. El lugar es muy estrecho, con paredes poco trabajadas y llenas de
; humedad. Todo parece indicar que era una salida de emergencia. Una suave luminosidad te llega del Este.
	defb 0b8h,09eh,08bh,09ah,033h,023h,09dh,09eh,095h,090h,08ch,09eh,092h,071h,08ch,090h	; 2ac7
	defb 09dh,006h,026h,091h,08bh,031h,00ch,09bh,09eh,09bh,031h,017h,0dfh,00dh,070h,09bh	; 2ad7
	defb 096h,085h,014h,092h,08ah,086h,0dfh,09dh,09eh,095h,00fh,0dfh,032h,093h,08ah,098h	; 2ae7
	defb 016h,0dfh,01ah,092h,08ah,086h,0dfh,013h,08bh,02ah,097h,090h,0d3h,077h,060h,01ah	; 2af7
	defb 08fh,090h,09ch,014h,023h,09dh,09eh,095h,04ch,086h,0dfh,00bh,017h,09eh,08ch,03fh	; 2b07
	defb 097h,08ah,092h,09ah,09bh,09eh,09bh,003h,0abh,090h,09bh,014h,002h,02ah,018h,00ah	; 2b17
	defb 09bh,096h,09ch,016h,079h,015h,09eh,07eh,08ch,010h,096h,09bh,069h,09ah,092h,015h	; 2b27
	defb 098h,017h,007h,09eh,003h,037h,08ch,08ah,09eh,089h,018h,093h,08ah,092h,00ah,090h	; 2b37
	defb 08ch,096h,09bh,09eh,09bh,0dfh,01eh,00bh,09ah,098h,09eh,07ch,0bah,027h,0d1h,0f5h	; 2b47
; localidad 5: El camino de guijarros termina aquí, donde se acumulan todos los desechos arrastrados por el rio. La caverna se hace un poco más amplia y un
; misterioso cañon continúa hacia el Oeste. Un enigmático texto grabado en la roca rompe la monotonía de la pared.
	defb 032h,009h,092h,00ah,066h,098h,08ah,096h,095h,016h,08dh,031h,08bh,015h,092h,00ah	; 2b57
	defb 022h,08eh,08ah,0e8h,0d3h,0dfh,005h,091h,09bh,09ah,046h,09eh,09ch,08ah,092h,08ah	; 2b67
	defb 093h,011h,0dfh,08bh,090h,09bh,031h,044h,09bh,013h,09ah,09ch,097h,031h,016h,00eh	; 2b77
	defb 08ch,08bh,08dh,028h,08ch,075h,09ah,093h,0dfh,08dh,096h,00fh,0dfh,02dh,009h,089h	; 2b87
	defb 054h,08ch,018h,097h,09eh,09ch,06dh,08fh,090h,09ch,014h,092h,0eah,08ch,0dfh,09eh	; 2b97
	defb 092h,08fh,093h,096h,019h,086h,040h,092h,096h,027h,08dh,096h,021h,026h,0e5h,090h	; 2ba7
	defb 091h,02bh,091h,08bh,00ah,0e6h,019h,097h,09eh,007h,09eh,042h,0b0h,09ah,027h,003h	; 2bb7
	defb 0aah,001h,017h,096h,098h,092h,0eah,08bh,096h,09ch,014h,08bh,09ah,087h,08bh,014h	; 2bc7
	defb 098h,00eh,09dh,041h,09ah,074h,00ch,09ch,019h,00ch,092h,08fh,018h,093h,019h,092h	; 2bd7
	defb 090h,091h,090h,08bh,090h,091h,0e8h,09eh,07ah,019h,060h,0d1h,0f5h	; 2be7
; localidad 6: 
	defb 0f5h	; 2bf4
; localidad 7: El cañon se abre formando una espléndida cámara llena de pétreas cascadas doradas adornadas con rojas pinceladas de ferrita. El techo está
; decorado con bellas estalactitas multiformes. En el centro destaca una enorme y labrada estalagmita que se eleva majestuosa.
	defb 032h,009h,0e5h,090h,091h,046h,09eh,09dh,08dh,018h,099h,012h,092h,011h,005h,07eh	; 2bf5
	defb 013h,08fh,093h,0e9h,091h,09bh,096h,09bh,019h,09ch,05eh,0dfh,00bh,017h,069h,08fh	; 2c05
	defb 0e9h,08bh,006h,033h,009h,08ch,09ch,04ch,09bh,012h,04ch,028h,08dh,091h,024h,08ch	; 2c15
	defb 077h,00ch,095h,033h,08fh,00ah,09ch,09ah,093h,04ch,09bh,018h,099h,015h,08dh,096h	; 2c25
	defb 01ch,0dfh,032h,08bh,09ah,09ch,097h,090h,067h,02ch,09ch,012h,028h,077h,09dh,09ah	; 2c35
	defb 00bh,09eh,08ch,064h,093h,09eh,09ch,08bh,096h,08bh,033h,092h,08ah,093h,08bh,096h	; 2c45
	defb 099h,012h,092h,013h,003h,0bah,078h,09ch,039h,090h,02ch,08ch,004h,009h,07eh,06ah	; 2c55
	defb 09ah,02eh,093h,09eh,09dh,08dh,024h,064h,093h,09eh,098h,092h,096h,004h,079h,08ch	; 2c65
	defb 018h,09ah,093h,09ah,089h,019h,092h,09eh,095h,013h,08bh,08ah,090h,08ch,09eh,0d1h	; 2c75
	defb 0f5h	; 2c85
; localidad 8: El rústico pasaje de escape hacia el Este termina aquí. A tus pies se abre un agujero por el que escapan tenues retazos de tibia niebla.
	defb 032h,08dh,0e6h,08ch,08bh,096h,09ch,090h,070h,095h,09ah,03fh,013h,009h,08fh,018h	; 2c86
	defb 097h,09eh,007h,09eh,042h,0bah,027h,0dfh,08bh,015h,092h,00ah,022h,08eh,08ah,0e8h	; 2c96
	defb 003h,0beh,0dfh,055h,096h,013h,046h,09eh,09dh,08dh,06dh,06ch,00ch,075h,09ah,093h	; 2ca6
	defb 079h,013h,009h,08fh,011h,0dfh,08bh,017h,08ah,01ah,006h,004h,085h,090h,08ch,03fh	; 2cb6
	defb 08bh,096h,09dh,096h,019h,091h,06bh,0d1h,0f5h	; 2cc6
; localidad 9: El lado Este de la enorme Cámara de las Nieblas está lleno de cúmulos de denso vapor que se deslizan silenciosamente por la estancia
; dificultando la visión. Hay una nota en la pared y, entre la niebla, distingues una escalera de piedra que baja aún más hacia desconocidas
; profundidades.
	defb 032h,065h,0bah,027h,07ah,019h,06ah,018h,0bch,05eh,07ah,033h,0b1h,06bh,08ch,067h	; 2ccf
	defb 0dfh,00bh,017h,066h,09ch,0e6h,092h,08ah,044h,09bh,09ah,02ch,091h,08ch,014h,089h	; 2cdf
	defb 09eh,08fh,012h,079h,08ch,09ah,02ch,08ch,093h,096h,085h,011h,0dfh,08ch,096h,093h	; 2cef
	defb 017h,007h,090h,08ch,09eh,092h,017h,08bh,09ah,075h,093h,09eh,064h,091h,007h,019h	; 2cff
	defb 09bh,096h,099h,096h,09ch,08ah,093h,08bh,011h,09bh,058h,089h,096h,08ch,096h,0e7h	; 2d0f
	defb 091h,003h,0b7h,09eh,086h,07eh,091h,090h,08bh,019h,09ah,074h,060h,0dfh,086h,0d3h	; 2d1f
	defb 0dfh,05fh,0dfh,093h,019h,091h,06bh,0d3h,0dfh,09bh,096h,08ch,08bh,00ah,098h,08ah	; 2d2f
	defb 013h,07eh,013h,09ch,010h,015h,069h,08fh,096h,09ah,09bh,00eh,079h,09dh,09eh,095h	; 2d3f
	defb 022h,0e6h,001h,092h,0eah,08ch,0dfh,097h,09eh,007h,09eh,02ch,08ch,09ch,090h,091h	; 2d4f
	defb 090h,007h,09bh,033h,08fh,00ch,099h,00dh,09bh,096h,09bh,09eh,09bh,013h,0d1h,0f5h	; 2d5f
; localidad 10: Estás junto a una enorme y ancha fisura que parte en dos la cámara. Del abismo salen desagradables ruidos de espesos borboteos y también nace
; la niebla, muy espesa en ésta zona.
	defb 0bah,07bh,095h,00dh,08bh,014h,09eh,07eh,06ah,09ah,02eh,011h,09ch,097h,019h,099h	; 2d6f
	defb 096h,08ch,08ah,00eh,079h,08fh,016h,03dh,001h,005h,051h,09ch,05eh,003h,0bbh,09ah	; 2d7f
	defb 093h,0dfh,052h,090h,04fh,091h,02ch,08ch,09eh,098h,08dh,024h,09dh,093h,01ah,08dh	; 2d8f
	defb 08ah,096h,005h,08ch,03fh,013h,08fh,013h,031h,09dh,012h,09dh,090h,08bh,09ah,031h	; 2d9f
	defb 086h,0dfh,004h,092h,09dh,096h,0e9h,001h,091h,09eh,09ch,018h,093h,019h,091h,06bh	; 2daf
	defb 0d3h,0dfh,092h,08ah,086h,0dfh,013h,08fh,013h,019h,017h,0dfh,0e9h,08ch,08bh,019h	; 2dbf
	defb 085h,090h,091h,09eh,0d1h,0f5h	; 2dcf
; localidad 11: Sigues junto a la impresionante fisura, pero ahora estás junto a un bellísimo puente de mágico cristal multicolor.
	defb 0ach,096h,098h,08ah,01ah,095h,00dh,08bh,014h,057h,096h,092h,08fh,08dh,013h,096h	; 2dd5
	defb 090h,091h,011h,01eh,099h,096h,08ch,08ah,00eh,0d3h,0dfh,08fh,015h,014h,09eh,097h	; 2de5
	defb 012h,019h,09ah,07bh,095h,00dh,08bh,014h,09eh,040h,09dh,09ah,00bh,0e8h,08ch,096h	; 2df5
	defb 092h,014h,08fh,08ah,071h,09bh,018h,092h,0eah,098h,096h,09ch,014h,09ch,08dh,096h	; 2e05
	defb 08ch,08bh,01fh,092h,08ah,093h,08bh,096h,09ch,090h,093h,012h,0d1h,0f5h	; 2e15
; localidad 12: Es el lado oeste de la Cámara, aquí no hay tanta niebla y puedes ver varias salidas que se abren hacia los desconocido.
	defb 0bah,06fh,065h,090h,09ah,027h,07ah,019h,0bch,05eh,0d3h,0dfh,09eh,08eh,08ah,0e8h	; 2e23
	defb 0dfh,091h,090h,05ch,08bh,011h,08bh,019h,091h,06bh,02eh,08fh,05dh,03bh,0dfh,089h	; 2e33
	defb 016h,096h,033h,08ch,010h,096h,09bh,09eh,08ch,079h,08ch,018h,09eh,09dh,08dh,017h	; 2e43
	defb 0dfh,097h,09eh,007h,019h,044h,09bh,013h,09ch,090h,091h,090h,007h,09bh,00fh,0f5h	; 2e53
; localidad 13: 
	defb 0f5h	; 2e63
; localidad 14: 
	defb 0f5h	; 2e64
; localidad 15: 
	defb 0f5h	; 2e65
; localidad 16: 
	defb 0f5h	; 2e66
; localidad 17: 
	defb 0f5h	; 2e67
; localidad 18: 
	defb 0f5h	; 2e68
; localidad 19: 
	defb 0f5h	; 2e69
; localidad 20: 
	defb 0f5h	; 2e6a
; localidad 21: 
	defb 0f5h	; 2e6b
; localidad 22: 
	defb 0f5h	; 2e6c
; localidad 23: 
	defb 0f5h	; 2e6d
; localidad 24: 
	defb 0f5h	; 2e6e
; localidad 25: Hay una máquina recarga-pilas con una ranura para meter monedas.
	defb 0b7h,09eh,086h,07eh,092h,0eah,08eh,08ah,00ah,019h,02ah,016h,098h,09eh,0d2h,08fh	; 2e6f
	defb 096h,093h,033h,09ch,090h,091h,07eh,08dh,011h,08ah,00eh,063h,0dfh,092h,09ah,08bh	; 2e7f
	defb 015h,0dfh,092h,090h,091h,09ah,09bh,029h,0f5h	; 2e8f
; localidad 26: 
	defb 0f5h	; 2e98
; localidad 27: 
	defb 0f5h	; 2e99
; localidad 28: 
	defb 0f5h	; 2e9a
; localidad 29: 
	defb 0f5h	; 2e9b
; localidad 30: 
	defb 0f5h	; 2e9c
; localidad 31: 
	defb 0f5h	; 2e9d
; localidad 32: 
	defb 0f5h	; 2e9e
; localidad 33: 
	defb 0f5h	; 2e9f
; localidad 34: 
	defb 0f5h	; 2ea0
; localidad 35: 
	defb 0f5h	; 2ea1
; localidad 36: 
	defb 0f5h	; 2ea2
; localidad 37: 
	defb 0f5h	; 2ea3
; localidad 38: El Trono de los Reyes Elfos de las Montañas está en una impresionante habitación. Las paredes están decoradas con varios trofeos y bellos
; tapices que, aunque algo dañados, aún recuerdan un pasado esplendoroso.
	defb 032h,0abh,00ch,091h,090h,07ah,031h,0adh,09ah,086h,01ah,0bah,093h,099h,090h,08ch	; 2ea4
	defb 07ah,033h,0b2h,090h,091h,004h,0e5h,09eh,08ch,067h,0dfh,017h,07eh,096h,092h,08fh	; 2eb4
	defb 08dh,013h,096h,090h,091h,011h,01eh,097h,076h,007h,0e7h,091h,003h,0b3h,033h,060h	; 2ec4
	defb 013h,067h,091h,02ch,09ch,012h,024h,08ch,077h,089h,016h,096h,031h,08bh,00ch,099h	; 2ed4
	defb 09ah,031h,086h,0dfh,09dh,09ah,093h,044h,004h,08fh,096h,09ch,01ah,01dh,0d3h,0dfh	; 2ee4
	defb 09eh,00dh,01dh,0dfh,010h,098h,014h,09bh,09eh,0e5h,028h,08ch,0d3h,0dfh,09eh,0e6h	; 2ef4
	defb 001h,02ah,08ah,015h,09bh,011h,0dfh,00dh,070h,09bh,025h,08ch,08fh,093h,017h,09bh	; 2f04
	defb 012h,021h,0d1h,0f5h	; 2f14
; localidad 39: Esta habitación es un bajo pasaje inclinado, su dirección es Norte-Sur y en el rocoso suelo hay un agujero que penetra aún más en las
; entrañas de la caverna.
	defb 0bah,08ch,08bh,019h,097h,076h,073h,09ah,061h,09dh,09eh,095h,090h,070h,095h,09ah	; 2f18
	defb 049h,048h,0d3h,0dfh,08ch,08ah,0dfh,09bh,096h,02ah,073h,01ah,0b1h,012h,08bh,09ah	; 2f28
	defb 0d2h,0ach,08ah,08dh,02eh,09ah,078h,00ch,09ch,021h,0dfh,072h,05ch,00dh,0dfh,06ch	; 2f38
	defb 00ch,079h,08fh,017h,09ah,023h,0dfh,09eh,0e6h,001h,092h,0eah,08ch,0dfh,017h,068h	; 2f48
	defb 039h,09eh,0e5h,09eh,08ch,07ah,09eh,026h,089h,015h,091h,09eh,0d1h,0f5h	; 2f58
; localidad 40: Estás en la Sala Acústica, donde convergen todos los sonidos de la inmensa caverna. Cuentan que los Reyes Elfos oían aquí los conciertos
; ofrecidos por las hadas cantoras. En el pilar central hay, tallado en la roca, un curioso mensaje.
	defb 0bah,07bh,09ah,074h,0ach,010h,019h,0beh,09ch,0e6h,08ch,08bh,096h,009h,0d3h,0dfh	; 2f66
	defb 005h,091h,09bh,09ah,02bh,091h,089h,015h,098h,017h,0dfh,08bh,090h,09bh,031h,044h	; 2f76
	defb 08ch,090h,091h,096h,005h,08ch,07ah,019h,00ah,092h,017h,08ch,09eh,026h,089h,015h	; 2f86
	defb 091h,09eh,003h,0bch,08ah,017h,08bh,011h,079h,044h,0adh,09ah,086h,01ah,0bah,093h	; 2f96
	defb 099h,031h,090h,0e8h,011h,0dfh,09eh,08eh,08ah,0e8h,0dfh,044h,09ch,090h,091h,007h	; 2fa6
	defb 015h,08bh,031h,090h,099h,02ah,096h,005h,08ch,075h,093h,033h,097h,04ch,09ch,011h	; 2fb6
	defb 08bh,012h,029h,0dfh,0bah,078h,08fh,096h,093h,016h,0dfh,09ch,039h,01fh,097h,09eh	; 2fc6
	defb 086h,0d3h,0dfh,08bh,010h,065h,09ah,074h,00ch,009h,0d3h,040h,09ch,08ah,08dh,096h	; 2fd6
	defb 021h,0dfh,092h,017h,08ch,09eh,095h,09ah,0d1h,0f5h	; 2fe6
; localidad 41: El mirador tiene una ventana que da al profundo abismo. El fondo se halla cubierto de espesa niebla y al lado opuesto se abre otra ventana
; hacia una habitación en penumbra, desde la cual te observa una extraña figura. Tambien hay un charco de agua.
	defb 032h,092h,096h,08dh,028h,08dh,05ah,09ah,07eh,089h,017h,08bh,011h,09eh,079h,09bh	; 2ff0
	defb 09eh,043h,08fh,00ch,099h,00dh,09bh,014h,052h,00fh,0dfh,032h,099h,090h,091h,005h	; 3000
	defb 046h,097h,010h,093h,019h,09ch,08ah,09dh,096h,015h,08bh,066h,013h,08fh,013h,019h	; 3010
	defb 091h,06bh,0dfh,086h,043h,065h,090h,08fh,08ah,013h,08bh,090h,046h,09eh,09dh,08dh	; 3020
	defb 018h,090h,023h,0dfh,089h,017h,08bh,011h,019h,097h,09eh,007h,09eh,07eh,097h,076h	; 3030
	defb 073h,017h,0dfh,08fh,017h,08ah,092h,09dh,00eh,0d3h,02ch,08ch,09bh,018h,093h,019h	; 3040
	defb 09ch,08ah,01fh,01eh,090h,09dh,08ch,015h,089h,09eh,07eh,09ah,087h,023h,0e5h,019h	; 3050
	defb 099h,096h,098h,08ah,00eh,003h,0abh,09eh,092h,09dh,02fh,05ch,00dh,0dfh,09ch,097h	; 3060
	defb 016h,09ch,066h,09eh,098h,08ah,09eh,0d1h,0f5h	; 3070
; localidad 42: 
	defb 0f5h	; 3079
; localidad 43: 
	defb 0f5h	; 307a
; localidad 44: 
	defb 0f5h	; 307b
; localidad 45: 
	defb 0f5h	; 307c
; localidad 46: 
	defb 0f5h	; 307d
; localidad 47: 
	defb 0f5h	; 307e
; localidad 48: 
	defb 0f5h	; 307f
; localidad 49: En la habitación marina se oye a lo lejos el sonido de las olas del mar y se respira un picante aire salado. Una enorme almeja está anclada
; firmemente al inclinado suelo.
	defb 0bah,074h,097h,076h,073h,092h,016h,00ah,09eh,046h,090h,086h,018h,019h,093h,014h	; 3080
	defb 093h,09ah,095h,090h,06fh,08ch,090h,091h,096h,005h,07ah,033h,090h,093h,09eh,08ch	; 3090
	defb 07ch,092h,016h,0dfh,086h,046h,08dh,013h,08fh,096h,00eh,040h,08fh,096h,09ch,011h	; 30a0
	defb 01eh,09eh,096h,08dh,018h,08ch,010h,028h,003h,037h,06ah,018h,010h,092h,09ah,095h	; 30b0
	defb 09eh,067h,0dfh,011h,09ch,093h,024h,0dfh,099h,096h,08dh,092h,09ah,092h,071h,010h	; 30c0
	defb 049h,048h,0dfh,072h,0d1h,0f5h	; 30d0
; localidad 50: Estás en un inclinado corredor de cortantes paredes. Por el centro baja una rampa de granito.
	defb 0bah,07bh,017h,0dfh,00dh,049h,048h,02bh,08dh,006h,09bh,012h,03fh,09ch,012h,08bh	; 30d6
	defb 011h,08bh,01ah,060h,013h,003h,0afh,012h,042h,09ch,039h,014h,09dh,09eh,095h,09eh	; 30e6
	defb 07eh,00eh,092h,08fh,069h,098h,08dh,011h,096h,08bh,00fh,0f5h	; 30f6
; localidad 51: Has llegado al final del corredor inclinado, es un fondo de saco excavado en la roca donde termina la granítica rampa.
	defb 03ah,00bh,09ah,098h,028h,043h,099h,00ah,010h,07ch,09ch,012h,006h,09bh,012h,049h	; 3102
	defb 048h,0d3h,0dfh,09ah,061h,099h,090h,091h,09bh,066h,08ch,09eh,09ch,025h,087h,009h	; 3112
	defb 089h,041h,09ah,074h,00ch,09ch,019h,005h,091h,09bh,018h,08bh,015h,092h,00ah,019h	; 3122
	defb 093h,09eh,062h,0e8h,08bh,096h,09ch,019h,00eh,092h,002h,0d1h,0f5h	; 3132
; localidad 52: 
	defb 0f5h	; 313f
; localidad 53: Has encontrado la habitación secreta por donde los reyes Elfos desaparecían hacia sus correrías nocturnas. Hay un agujero en el suelo que te
; llevará aún mas profundo, hacia los fosos. Huele un poco a caca de dragón.
	defb 03ah,017h,09ch,090h,091h,023h,09bh,058h,097h,076h,073h,08ch,09ah,09ch,006h,004h	; 3140
	defb 075h,005h,091h,09bh,018h,044h,006h,086h,01ah,0bah,093h,099h,031h,09bh,013h,09eh	; 3150
	defb 002h,02ah,0e8h,011h,0dfh,097h,09eh,007h,019h,08ch,08ah,08ch,02bh,08dh,08dh,015h	; 3160
	defb 0e8h,033h,091h,090h,09ch,08bh,08ah,08dh,091h,029h,0dfh,0b7h,09eh,086h,040h,06ch	; 3170
	defb 08dh,025h,078h,072h,079h,08bh,09ah,05bh,016h,0eah,0dfh,09eh,0e6h,001h,092h,033h	; 3180
	defb 08fh,00ch,099h,00dh,005h,0d3h,0dfh,097h,09eh,007h,019h,044h,099h,03ch,003h,0b7h	; 3190
	defb 08ah,09ah,093h,06dh,08fh,090h,09ch,035h,009h,09ch,069h,09bh,00eh,098h,0e7h,091h	; 31a0
	defb 0d1h,0f5h	; 31b0
; localidad 54: 
	defb 0f5h	; 31b2
; localidad 55: Una galería muy alta y con humedad que le llega del Norte. Arriba, colgando del techo hay un enorme espejo. En la pared, muy alto y frente al
; espejo, hay una ventana por la que se ven retazos de vapor ascendiendo. Hay un agujero en el suelo, por el cual se oyen campanitas chinas.
	defb 037h,098h,010h,015h,0e8h,019h,092h,08ah,086h,0dfh,010h,08bh,019h,086h,077h,097h	; 31b3
	defb 08ah,092h,09ah,09bh,09eh,09bh,079h,093h,018h,00bh,09ah,098h,09eh,07ch,0b1h,012h	; 31c3
	defb 08bh,09ah,003h,0beh,08dh,08dh,096h,09dh,09eh,0d3h,02bh,093h,098h,011h,005h,07ch	; 31d3
	defb 08bh,09ah,09ch,097h,090h,05ch,00dh,0dfh,06ah,018h,013h,08fh,09ah,095h,00fh,0dfh	; 31e3
	defb 0bah,074h,060h,0d3h,0dfh,092h,08ah,086h,0dfh,010h,08bh,090h,02eh,099h,08dh,071h	; 31f3
	defb 01fh,013h,08fh,09ah,095h,090h,0d3h,0dfh,097h,09eh,086h,07eh,089h,017h,08bh,011h	; 3203
	defb 09eh,075h,093h,09eh,079h,08ch,018h,089h,017h,0dfh,006h,004h,085h,090h,08ch,03fh	; 3213
	defb 089h,09eh,08fh,012h,0dfh,09eh,08ch,09ch,017h,09bh,02fh,09bh,00fh,0dfh,0b7h,09eh	; 3223
	defb 086h,040h,06ch,08dh,025h,078h,072h,0d3h,075h,09ah,093h,0dfh,09ch,08ah,010h,046h	; 3233
	defb 090h,086h,017h,026h,092h,08fh,011h,096h,08bh,033h,09ch,097h,00ah,029h,0f5h	; 3243
; localidad 56: A ésta laguna subterranea formada por el agua del rio del valle venía a beber y tomar baños el dragón cobarde.
	defb 0beh,0dfh,0e9h,08ch,08bh,019h,093h,09eh,098h,00dh,019h,08ch,08ah,09dh,08bh,015h	; 3252
	defb 08dh,011h,09ah,019h,099h,012h,092h,024h,075h,09ah,093h,0dfh,09eh,098h,08ah,09eh	; 3262
	defb 07ch,08dh,096h,090h,07ch,089h,010h,093h,018h,089h,017h,0e8h,022h,0dfh,09dh,09ah	; 3272
	defb 09dh,015h,02eh,08bh,090h,092h,016h,0dfh,09dh,09eh,0e5h,090h,06fh,09bh,00eh,098h	; 3282
	defb 0e7h,091h,02bh,09dh,016h,09bh,09ah,0d1h,0f5h	; 3292
; localidad 57: 
	defb 0f5h	; 329b
; localidad 58: 
	defb 0f5h	; 329c
; localidad 59: 
	defb 0f5h	; 329d
; localidad 60: Estás en la famosa habitación del Queso Suizo, viendo sus paredes perforadas por miles de polimorfos agujeritos y oliendo, muy a pesar tuyo,
; su fortísimo aroma.
	defb 0bah,07bh,09ah,074h,099h,09eh,092h,090h,08ch,019h,097h,076h,007h,0e7h,091h,07ch	; 329e
	defb 0aeh,08ah,013h,014h,0ach,08ah,096h,085h,090h,0d3h,0dfh,089h,02fh,09bh,014h,08ch	; 32ae
	defb 08ah,08ch,0dfh,060h,01ah,08fh,015h,099h,012h,024h,08ch,075h,092h,096h,093h,013h	; 32be
	defb 03fh,08fh,090h,093h,096h,092h,012h,099h,031h,06ch,08dh,096h,08bh,031h,086h,0dfh	; 32ce
	defb 090h,093h,02fh,005h,0d3h,0dfh,092h,08ah,086h,0dfh,019h,08fh,013h,016h,0dfh,08bh	; 32de
	defb 08ah,086h,090h,0d3h,0dfh,08ch,08ah,0dfh,099h,012h,08bh,0e8h,08ch,096h,092h,014h	; 32ee
	defb 016h,090h,092h,09eh,0d1h,0f5h	; 32fe
; localidad 61: 
	defb 0f5h	; 3304
; localidad 62: 
	defb 0f5h	; 3305
; localidad 63: 
	defb 0f5h	; 3306
; localidad 64: El fondo del Pozo Oeste queda unos 4 mts. por debajo del salón Dos Fosos. En lo alto ves el agujero. 
	defb 032h,099h,090h,091h,005h,07ch,0afh,090h,085h,014h,0b0h,04ah,01dh,09bh,019h,00dh	; 3307
	defb 031h,0cbh,0dfh,092h,08bh,08ch,0d1h,075h,09bh,09ah,09dh,09eh,095h,090h,07ch,08ch	; 3317
	defb 010h,0e7h,001h,0bbh,031h,0b9h,03ch,003h,0bah,001h,093h,014h,010h,08bh,014h,089h	; 3327
	defb 09ah,06fh,06ch,08dh,00fh,0dfh,0f5h	; 3337
; localidad 65: Estás al lado de un depósito de aceite en el Foso Este.
	defb 0bah,07bh,01fh,065h,09bh,06dh,09bh,09ah,08fh,0e7h,08ch,096h,08bh,066h,09eh,09ch	; 333e
	defb 09ah,096h,03dh,078h,0b9h,021h,0dfh,0bah,027h,0d1h,0f5h	; 334e
; localidad 66: La Habitación Dos Fosos es muy grande, estás en el lado Oeste, cerca a uno de los fosos, y ves que la bajada es fácil debido a lo tallado de
; las paredes de roca.
	defb 02dh,0b7h,076h,073h,0bbh,031h,0b9h,03ch,0dfh,01ah,092h,08ah,086h,062h,09bh,09ah	; 3359
	defb 0d3h,0dfh,09ah,07bh,09ah,078h,065h,0b0h,09ah,027h,0d3h,0dfh,09ch,015h,09ch,022h	; 3369
	defb 0dfh,00dh,090h,07ah,031h,099h,03ch,0d3h,02eh,089h,013h,079h,093h,019h,09dh,09eh	; 3379
	defb 095h,024h,0dfh,01ah,099h,0eah,007h,093h,02ch,09dh,096h,09bh,035h,093h,014h,08bh	; 3389
	defb 010h,093h,028h,07ah,033h,060h,013h,03fh,00ch,009h,0d1h,0f5h	; 3399
; localidad 67: Estás al Este de la Habitación Dos Fosos, al lado de uno de los fosos. La bajada es fácil debido a lo tallado de las paredes de roca. Desde
; el Este llega un fuerte olor.
	defb 0bah,07bh,01fh,0bah,027h,07ah,019h,0b7h,076h,073h,0bbh,031h,0b9h,03ch,0d3h,043h	; 33a5
	defb 093h,09eh,09bh,066h,00dh,090h,07ah,031h,099h,03ch,003h,02dh,09dh,09eh,095h,024h	; 33b5
	defb 0dfh,01ah,099h,0eah,007h,093h,02ch,09dh,096h,09bh,035h,093h,014h,08bh,010h,093h	; 33c5
	defb 028h,07ah,033h,060h,013h,03fh,00ch,009h,003h,0bbh,013h,09bh,09ah,042h,0bah,027h	; 33d5
	defb 0dfh,00bh,09ah,098h,09eh,040h,099h,08ah,015h,01eh,090h,093h,012h,0d1h,0f5h	; 33e5
; localidad 68: La habitación blanda lo es porque una gruesa alfombra cubre el suelo duro de la roca y las paredes están tapizadas por espeso moho.
	defb 02dh,097h,076h,073h,09dh,093h,011h,09bh,019h,093h,025h,08ch,0dfh,08fh,012h,01dh	; 33f4
	defb 07eh,098h,08dh,08ah,013h,022h,093h,099h,090h,092h,09dh,08dh,019h,09ch,08ah,09dh	; 3404
	defb 006h,042h,072h,0dfh,09bh,08ah,00ch,07ah,019h,00ch,09ch,019h,086h,068h,060h,013h	; 3414
	defb 067h,001h,004h,08fh,096h,085h,024h,08ch,075h,013h,08fh,013h,014h,092h,090h,097h	; 3424
	defb 00fh,0f5h	; 3434
; localidad 69: 
	defb 0f5h	; 3436
; localidad 70: La habitación Oliental estal bellamente decolada con finas sedas y pleciosos cuadlos. En el aile oilse el dulce tañido de las campanitas de
; viento y hasta tu sentilte un poco chinito.
	defb 02dh,097h,076h,073h,0b0h,093h,02fh,08bh,010h,064h,093h,0dfh,09dh,09ah,00bh,09eh	; 3437
	defb 092h,071h,09bh,09ah,09ch,090h,093h,024h,077h,099h,00ah,033h,08ch,09ah,09bh,033h	; 3447
	defb 086h,0dfh,08fh,093h,09ah,007h,03ch,0dfh,09ch,08ah,09eh,09bh,093h,090h,08ch,003h	; 3457
	defb 0bah,078h,09eh,096h,093h,018h,090h,096h,093h,08ch,09ah,042h,09bh,08ah,093h,09ch	; 3467
	defb 018h,004h,0e5h,096h,005h,07ah,033h,009h,092h,08fh,011h,096h,004h,08ch,03fh,089h	; 3477
	defb 02fh,08bh,090h,02eh,097h,09eh,08ch,004h,034h,08ch,017h,08bh,096h,093h,08bh,06dh	; 3487
	defb 08fh,090h,09ch,014h,09ch,097h,00ah,096h,08bh,00fh,0f5h	; 3497
; localidad 71: 
	defb 0f5h	; 34a2
; localidad 72: La Alcoba, lugar de retozos de los Reyes. Hoy dia vacía y olvidada. Una misteriosa luz verde sale por un estrecho pasaje al Este.
	defb 02dh,0beh,093h,09ch,090h,09dh,09eh,0d3h,0dfh,093h,08ah,098h,016h,03fh,006h,08bh	; 34a3
	defb 090h,085h,090h,08ch,07ah,031h,0adh,09ah,086h,013h,003h,0b7h,090h,086h,0dfh,09bh	; 34b3
	defb 096h,019h,089h,09eh,09ch,0e8h,09eh,02eh,090h,093h,089h,096h,09bh,024h,003h,037h	; 34c3
	defb 092h,096h,027h,08dh,096h,090h,08ch,053h,03bh,09bh,09ah,04fh,075h,00dh,0dfh,013h	; 34d3
	defb 08bh,02ah,097h,090h,070h,095h,09ah,043h,0bah,027h,0d1h,0f5h	; 34e3
; localidad 73: La habitación mágica no necesita luz. Su enorme poder la hace vibrar y carga el aire de eléctricas motitas de energía que dan a la escena un
; sobrenatural resplandor verde. En el lado Norte hay una puerta hacia la oscuridad.
	defb 02dh,097h,076h,073h,092h,0eah,098h,096h,009h,03eh,091h,09ah,09ch,013h,096h,08bh	; 34ef
	defb 053h,003h,0ach,08ah,0dfh,06ah,018h,08fh,090h,09bh,015h,0dfh,093h,019h,097h,09eh	; 34ff
	defb 09ch,018h,089h,096h,09dh,08dh,016h,02eh,09ch,016h,098h,09eh,042h,09eh,096h,006h	; 350f
	defb 03fh,09ah,093h,0e9h,09ch,08bh,08dh,096h,09ch,033h,092h,090h,08bh,096h,004h,08ch	; 351f
	defb 03fh,017h,015h,098h,0e8h,09eh,079h,09bh,011h,0dfh,057h,013h,09ch,017h,09eh,040h	; 352f
	defb 08ch,090h,09dh,08dh,017h,09eh,08bh,08ah,08dh,01fh,08dh,013h,08fh,093h,011h,09bh	; 353f
	defb 012h,03bh,09bh,09ah,003h,0bah,078h,065h,0b1h,012h,056h,086h,07eh,04dh,019h,097h	; 354f
	defb 09eh,007h,057h,090h,08ch,09ch,08ah,036h,09bh,0d1h,0f5h	; 355f
; localidad 74: Estás del lado Suroeste de un abismo cruzado sólo por un destartalado y peligroso puente. De la enorme grieta brotan fétidos gases y se
; escucha el rugir de las entrañas del volcán.
	defb 0bah,08ch,08bh,0eah,08ch,07ch,065h,0ach,08ah,00ch,04ah,09bh,06dh,052h,014h,09ch	; 356a
	defb 08dh,08ah,085h,041h,08ch,0e7h,093h,090h,075h,00dh,02ch,08ch,08bh,016h,004h,065h	; 357a
	defb 086h,0dfh,08fh,09ah,093h,096h,098h,08dh,021h,0dfh,08fh,08ah,017h,08bh,09ah,003h	; 358a
	defb 0bbh,018h,093h,019h,06ah,018h,098h,08dh,096h,09ah,08bh,019h,09dh,00ch,08bh,011h	; 359a
	defb 0dfh,099h,0e9h,08bh,096h,09bh,031h,098h,09eh,08ch,01ah,086h,046h,013h,09ch,08ah	; 35aa
	defb 09ch,097h,09eh,042h,08dh,08ah,098h,096h,08dh,07ah,033h,039h,09eh,0e5h,09eh,08ch	; 35ba
	defb 07ch,089h,090h,093h,09ch,0eah,091h,0d1h,0f5h	; 35ca
; localidad 75: Este es el lado Noreste del abismo. Del Este llegan ráfagas de aire caliente y se escucha el sordo retumbar del magma hirviente.
	defb 0bah,08ch,03dh,06fh,065h,0b1h,012h,09ah,027h,07ch,052h,00fh,0dfh,0bbh,09ah,093h	; 35d3
	defb 0dfh,0bah,027h,0dfh,00bh,09ah,098h,011h,0dfh,08dh,0eah,099h,09eh,098h,09eh,08ch	; 35e3
	defb 03fh,09eh,096h,006h,026h,093h,096h,071h,086h,046h,013h,09ch,08ah,09ch,097h,09eh	; 35f3
	defb 042h,08ch,012h,09bh,014h,006h,08bh,08ah,092h,09dh,016h,07ch,092h,09eh,098h,092h	; 3603
	defb 019h,097h,096h,08dh,089h,02fh,08bh,09ah,0d1h,0f5h	; 3613
; localidad 76: Encima de una cornisa de unos 10 mts. de altura sobre un profundo cortado del que suben extraños vapores. En las paredes de húmeda roca que
; dan al abismo se encuentran, enfrentadas, dos ventanas.
	defb 0bah,091h,007h,092h,09eh,02ch,07eh,09ch,012h,091h,096h,08ch,069h,00dh,031h,0ceh	; 361d
	defb 0cfh,0dfh,092h,08bh,08ch,0d1h,03fh,010h,08bh,08ah,08dh,019h,08ch,090h,09dh,08dh	; 362d
	defb 06dh,08fh,00ch,099h,00dh,005h,02bh,08dh,08bh,028h,07ch,01dh,0dfh,08ch,08ah,09dh	; 363d
	defb 017h,0dfh,09ah,087h,023h,0e5h,031h,089h,09eh,08fh,012h,013h,003h,0bah,091h,068h	; 364d
	defb 060h,013h,03fh,097h,0e6h,092h,09ah,09bh,019h,00ch,009h,079h,09bh,011h,043h,052h	; 365d
	defb 090h,046h,017h,09ch,08ah,039h,011h,0d3h,0dfh,017h,099h,08dh,017h,08bh,024h,08ch	; 366d
	defb 0d3h,0dfh,09bh,031h,089h,017h,08bh,011h,029h,0f5h	; 367d
; localidad 77: Hacía años que la luz no rasgaba las espesas tinieblas de la habitación Negra.
	defb 0b7h,09eh,09ch,0e8h,022h,0e5h,090h,08ch,079h,093h,053h,03eh,00eh,08ch,098h,09eh	; 3687
	defb 09dh,09eh,068h,013h,08fh,013h,033h,08bh,00ah,06bh,08ch,07ah,019h,097h,076h,073h	; 3697
	defb 0b1h,09ah,098h,00eh,0d1h,0f5h	; 36a7
; localidad 78: El hacha y el escudo del gigante llenan casi por completo este lugar. En la pared se lee: {14}FEE FIE FOE FOO{15}. / 
	defb 0bah,093h,04bh,019h,086h,042h,013h,09ch,08ah,005h,07ch,098h,096h,098h,011h,01eh	; 36ad
	defb 00bh,017h,011h,026h,08ch,096h,075h,09ch,090h,092h,08fh,093h,09ah,08bh,014h,04ah	; 36bd
	defb 093h,08ah,098h,016h,003h,0bah,074h,060h,046h,093h,09ah,09ah,0c5h,0dfh,0f1h,0b9h	; 36cd
	defb 0bah,0bah,0dfh,0b9h,0b6h,0bah,0dfh,0b9h,0b0h,0bah,0dfh,0b9h,0b0h,0b0h,0f0h,0d1h	; 36dd
	defb 0f2h,0f5h	; 36ed
; localidad 79: 
	defb 0f5h	; 36ef
; localidad 80: 
	defb 0f5h	; 36f0
; localidad 81: 
	defb 0f5h	; 36f1
; localidad 82: 
	defb 0f5h	; 36f2
; localidad 83: 
	defb 0f5h	; 36f3
; localidad 84: Esta habitación tiene las paredes calientes y combadas hacia dentro por la ardiente presión que soportan. Estamos tan cerca al corazón del
; furioso volcán que su latir hace temblar toda la estructura. Del techo cae un fino polvillo mezclado con cenizas y de los lados ruedan
; pequeñas rocas chamuscadas.
	defb 0bah,08ch,08bh,019h,097h,076h,073h,08bh,02fh,09ah,068h,060h,013h,026h,093h,02fh	; 36f4
	defb 08bh,013h,02eh,09ch,090h,092h,09dh,04ch,097h,09eh,007h,019h,09bh,039h,090h,075h	; 3704
	defb 093h,022h,08dh,09bh,096h,071h,08fh,08dh,013h,096h,0e7h,091h,079h,08ch,090h,08fh	; 3714
	defb 012h,08bh,011h,003h,0bah,08ch,004h,092h,031h,08bh,011h,0dfh,09ch,015h,009h,043h	; 3724
	defb 09ch,012h,09eh,085h,0e7h,091h,07ch,099h,08ah,08dh,096h,021h,0dfh,089h,090h,093h	; 3734
	defb 09ch,0eah,091h,079h,08ch,08ah,0dfh,093h,09eh,08bh,096h,08dh,0dfh,097h,09eh,09ch	; 3744
	defb 018h,08bh,09ah,092h,09dh,093h,016h,0dfh,08bh,090h,09bh,057h,013h,08bh,08dh,08ah	; 3754
	defb 09ch,08bh,08ah,00eh,003h,0bbh,09ah,093h,0dfh,08bh,09ah,09ch,097h,090h,026h,06dh	; 3764
	defb 099h,00ah,014h,08fh,090h,093h,089h,096h,00bh,014h,092h,09ah,085h,09ch,093h,028h	; 3774
	defb 077h,09ch,017h,096h,085h,033h,086h,07ah,031h,093h,09eh,09bh,031h,08dh,08ah,09ah	; 3784
	defb 09bh,011h,0dfh,08fh,09ah,01dh,0e5h,033h,00ch,09ch,033h,09ch,097h,09eh,092h,08ah	; 3794
	defb 08ch,009h,09bh,029h,0f5h	; 37a4
; localidad 85: 
	defb 0f5h	; 37a9
; localidad 86: 
	defb 0f5h	; 37aa
; localidad 87: 
	defb 0f5h	; 37ab
; localidad 88: Es un húmedo pasadizo inclinado, bastante incómodo y resbaloso que termina frente a una jaula muy fuerte, como para contener a un terrible
; animal. De hecho, apesta a fiera que marea.
	defb 0bah,061h,097h,0e6h,092h,09ah,005h,070h,09bh,096h,085h,090h,049h,048h,0d3h,0dfh	; 37ac
	defb 09dh,09eh,08ch,08bh,011h,01eh,00ah,09ch,0e7h,092h,090h,005h,02eh,08dh,013h,09dh	; 37bc
	defb 010h,021h,079h,08bh,015h,092h,00ah,019h,099h,08dh,071h,09eh,07eh,04eh,0dfh,092h	; 37cc
	defb 08ah,086h,0dfh,099h,08ah,015h,08bh,09ah,0d3h,02bh,092h,090h,063h,02bh,091h,08bh	; 37dc
	defb 017h,015h,0dfh,09eh,040h,08bh,015h,08dh,096h,09dh,093h,018h,011h,096h,092h,010h	; 37ec
	defb 003h,0bbh,018h,097h,09ah,09ch,097h,090h,0d3h,0dfh,09eh,08fh,013h,08bh,022h,0dfh	; 37fc
	defb 099h,096h,015h,09eh,079h,092h,016h,09ah,09eh,0d1h,0f5h	; 380c
; localidad 89: Estás dentro de una apestosa y sucia jaula en las profundidades de la caverna. Hoy dia es lo único que resta del antaño bien surtido
; zoológico subterraneo.
	defb 0bah,07bh,09bh,039h,090h,02ch,07eh,09eh,08fh,013h,08bh,090h,08ch,09eh,02eh,08ch	; 3817
	defb 08ah,007h,019h,04eh,0dfh,017h,068h,08fh,00ch,099h,00dh,09bh,096h,09bh,09eh,09bh	; 3827
	defb 013h,07ah,09eh,026h,089h,015h,091h,09eh,003h,0b7h,090h,086h,0dfh,09bh,096h,019h	; 3837
	defb 01ah,093h,014h,0e6h,091h,096h,09ch,090h,079h,08dh,013h,004h,07ch,011h,004h,0e5h	; 3847
	defb 014h,09dh,02fh,0dfh,08ch,08ah,08dh,08bh,096h,09bh,014h,085h,090h,090h,093h,0e7h	; 3857
	defb 098h,096h,09ch,014h,08ch,08ah,09dh,08bh,015h,08dh,011h,09ah,00fh,0f5h	; 3867
; localidad 90: Estás en un magnífico lago interior, frente a la espumosa Gran Cascada. En el centro hay un remolino que succiona con avaricia. La luz de tu
; lámpara crea en el rocío bellos juegos de luz, llegando por momentos a formar un multicolor arcoiris.
	defb 0bah,07bh,017h,040h,092h,09eh,098h,091h,0e8h,099h,096h,09ch,014h,093h,09eh,098h	; 3875
	defb 014h,01bh,015h,096h,012h,0d3h,0dfh,099h,08dh,071h,057h,013h,08fh,08ah,092h,090h	; 3885
	defb 08ch,019h,0b8h,08dh,011h,0dfh,0bch,09eh,08ch,09ch,024h,003h,0bah,078h,09ch,039h	; 3895
	defb 090h,05ch,00dh,0dfh,006h,092h,090h,093h,00ah,090h,079h,08ch,08ah,09ch,007h,090h	; 38a5
	defb 091h,09eh,077h,09eh,089h,016h,096h,007h,09eh,003h,0b3h,053h,03fh,08bh,08ah,0dfh	; 38b5
	defb 093h,0eah,092h,08fh,016h,019h,09ch,006h,019h,09ah,078h,00ch,09ch,0e8h,014h,09dh	; 38c5
	defb 09ah,093h,044h,095h,08ah,09ah,098h,090h,08ch,07ah,08ah,085h,0d3h,0dfh,00bh,09ah	; 38d5
	defb 098h,011h,005h,075h,092h,090h,092h,017h,08bh,031h,019h,099h,012h,092h,016h,040h	; 38e5
	defb 092h,08ah,093h,08bh,096h,09ch,090h,093h,012h,0dfh,016h,09ch,090h,096h,08dh,096h	; 38f5
	defb 08ch,0d1h,0f5h	; 3905
; localidad 91: 
	defb 0f5h	; 3908
; localidad 92: Lo siento, no has logrado sobrevivir dentro de la Gran Caverna. / 
	defb 0b3h,014h,08ch,02fh,08bh,090h,0d3h,03eh,097h,033h,093h,090h,098h,08dh,041h,08ch	; 3909
	defb 090h,09dh,006h,089h,096h,089h,096h,08dh,0dfh,09bh,039h,090h,07ah,019h,0b8h,08dh	; 3919
	defb 011h,0dfh,0bch,09eh,089h,015h,091h,09eh,0d1h,0f2h,0f5h	; 3929
; localidad 93: 
	defb 0f5h	; 3934
; localidad 94: 
	defb 0f5h	; 3935
; localidad 95: 
	defb 0f5h	; 3936
; localidad 96: 
	defb 0f5h	; 3937
; localidad 97: 
	defb 0f5h	; 3938
; localidad 98: 
	defb 0f5h	; 3939
; localidad 99: 
	defb 0f5h	; 393a
; localidad 100: 
	defb 0f5h	; 393b
; localidad 101: 
	defb 0f5h	; 393c
; localidad 102: 
	defb 0f5h	; 393d
; localidad 103: 
	defb 0f5h	; 393e
; localidad 104: 
	defb 0f5h	; 393f
; localidad 105: 
	defb 0f5h	; 3940
; localidad 106: 
	defb 0f5h	; 3941
; localidad 107: 
	defb 0f5h	; 3942
; localidad 108: 
	defb 0f5h	; 3943

; ===== LAS LOCALIDADES: donde esta cada texto =====
DATA_localidades:
; donde empieza cada uno
	defw 02ac3h,02ac4h,02ac5h,02ac6h,02ac7h,02b57h,02bf4h,02bf5h	; 3944
	defw 02c86h,02ccfh,02d6fh,02dd5h,02e23h,02e63h,02e64h,02e65h	; 3954
	defw 02e66h,02e67h,02e68h,02e69h,02e6ah,02e6bh,02e6ch,02e6dh	; 3964
	defw 02e6eh,02e6fh,02e98h,02e99h,02e9ah,02e9bh,02e9ch,02e9dh	; 3974
	defw 02e9eh,02e9fh,02ea0h,02ea1h,02ea2h,02ea3h,02ea4h,02f18h	; 3984
	defw 02f66h,02ff0h,03079h,0307ah,0307bh,0307ch,0307dh,0307eh	; 3994
	defw 0307fh,03080h,030d6h,03102h,0313fh,03140h,031b2h,031b3h	; 39a4
	defw 03252h,0329bh,0329ch,0329dh,0329eh,03304h,03305h,03306h	; 39b4
	defw 03307h,0333eh,03359h,033a5h,033f4h,03436h,03437h,034a2h	; 39c4
	defw 034a3h,034efh,0356ah,035d3h,0361dh,03687h,036adh,036efh	; 39d4
	defw 036f0h,036f1h,036f2h,036f3h,036f4h,037a9h,037aah,037abh	; 39e4
	defw 037ach,03817h,03875h,03908h,03909h,03934h,03935h,03936h	; 39f4
	defw 03937h,03938h,03939h,0393ah,0393bh,0393ch,0393dh,0393eh	; 3a04
	defw 0393fh,03940h,03941h,03942h,03943h	; 3a14
; desde 0: nada
	defb 0ffh	; 3a1e
; desde 1: nada
	defb 0ffh	; 3a1f
; desde 2: nada
	defb 0ffh	; 3a20
; desde 3: O a 4, SALGO a 3
	defb 004h,004h,00ch,003h,0ffh	; 3a21
; desde 4: E a 3, O a 5
	defb 003h,003h,004h,005h,0ffh	; 3a26
; desde 5: E a 4, O a 7
	defb 003h,004h,004h,007h,0ffh	; 3a2b
; desde 6: nada
	defb 0ffh	; 3a30
; desde 7: E a 5, O a 8
	defb 003h,005h,004h,008h,0ffh	; 3a31
; desde 8: E a 7, ABAJO a 9
	defb 003h,007h,00ah,009h,0ffh	; 3a36
; desde 9: O a 11, ARRIB a 8, ABAJO a 38
	defb 004h,00bh,009h,008h,00ah,026h,0ffh	; 3a3b
; desde 10: O a 12, E a 9
	defb 004h,00ch,003h,009h,0ffh	; 3a42
; desde 11: O a 12, E a 9
	defb 004h,00ch,003h,009h,0ffh	; 3a47
; desde 12: E a 11, S a 14, N a 20
	defb 003h,00bh,002h,00eh,00dh,014h,0ffh	; 3a4c
; desde 13: nada
	defb 0ffh	; 3a53
; desde 14: N a 12, S a 14, E a 14, O a 14, NE a 12, NO a 12, SE a 12, SO a 12, ARRIB a 15, ABAJO a 14
	defb 00dh,00ch,002h,00eh,003h,00eh,004h,00eh,005h,00ch,006h,00ch,007h,00ch,008h,00ch	; 3a54
	defb 009h,00fh,00ah,00eh,0ffh	; 3a64
; desde 15: N a 15, S a 15, E a 14, O a 15, NE a 54, NO a 14, SE a 14, SO a 16, ARRIB a 14, ABAJO a 14
	defb 00dh,00fh,002h,00fh,003h,00eh,004h,00fh,005h,036h,006h,00eh,007h,00eh,008h,010h	; 3a69
	defb 009h,00eh,00ah,00eh,0ffh	; 3a79
; desde 16: N a 16, S a 16, E a 16, O a 17, NE a 14, NO a 16, SE a 15, SO a 15, ARRIB a 15, ABAJO a 7
	defb 00dh,010h,002h,010h,003h,010h,004h,011h,005h,00eh,006h,010h,007h,00fh,008h,00fh	; 3a7e
	defb 009h,00fh,00ah,007h,0ffh	; 3a8e
; desde 17: N a 16, S a 16, E a 17, O a 16, NE a 17, NO a 17, SE a 17, SO a 17, ARRIB a 15, ABAJO a 18
	defb 00dh,010h,002h,010h,003h,011h,004h,010h,005h,011h,006h,011h,007h,011h,008h,011h	; 3a93
	defb 009h,00fh,00ah,012h,0ffh	; 3aa3
; desde 18: N a 17, S a 17, E a 16, O a 18, NE a 19, NO a 16, SE a 17, SO a 16, ARRIB a 18, ABAJO a 18
	defb 00dh,011h,002h,011h,003h,010h,004h,012h,005h,013h,006h,010h,007h,011h,008h,010h	; 3aa8
	defb 009h,012h,00ah,012h,0ffh	; 3ab8
; desde 19: N a 18, S a 19, E a 16, O a 17, NE a 18, NO a 18, SE a 16, SO a 18, ARRIB a 17, ABAJO a 19
	defb 00dh,012h,002h,013h,003h,010h,004h,011h,005h,012h,006h,012h,007h,010h,008h,012h	; 3abd
	defb 009h,011h,00ah,013h,0ffh	; 3acd
; desde 20: N a 21, S a 12, E a 20, O a 20, ARRIB a 20, ABAJO a 20
	defb 00dh,015h,002h,00ch,003h,014h,004h,014h,009h,014h,00ah,014h,0ffh	; 3ad2
; desde 21: N a 21, S a 22, E a 21, O a 21, ARRIB a 21, ABAJO a 20
	defb 00dh,015h,002h,016h,003h,015h,004h,015h,009h,015h,00ah,014h,0ffh	; 3adf
; desde 22: N a 21, S a 22, E a 23, O a 22, ARRIB a 22, ABAJO a 22
	defb 00dh,015h,002h,016h,003h,017h,004h,016h,009h,016h,00ah,016h,0ffh	; 3aec
; desde 23: N a 23, S a 23, E a 22, O a 24, ARRIB a 23, ABAJO a 23
	defb 00dh,017h,002h,017h,003h,016h,004h,018h,009h,017h,00ah,017h,0ffh	; 3af9
; desde 24: N a 24, S a 23, E a 24, O a 24, ARRIB a 24, ABAJO a 25
	defb 00dh,018h,002h,017h,003h,018h,004h,018h,009h,018h,00ah,019h,0ffh	; 3b06
; desde 25: N a 25, S a 25, E a 25, O a 25, ARRIB a 24, ABAJO a 25
	defb 00dh,019h,002h,019h,003h,019h,004h,019h,009h,018h,00ah,019h,0ffh	; 3b13
; desde 26: nada
	defb 0ffh	; 3b20
; desde 27: nada
	defb 0ffh	; 3b21
; desde 28: nada
	defb 0ffh	; 3b22
; desde 29: nada
	defb 0ffh	; 3b23
; desde 30: nada
	defb 0ffh	; 3b24
; desde 31: nada
	defb 0ffh	; 3b25
; desde 32: nada
	defb 0ffh	; 3b26
; desde 33: nada
	defb 0ffh	; 3b27
; desde 34: nada
	defb 0ffh	; 3b28
; desde 35: nada
	defb 0ffh	; 3b29
; desde 36: nada
	defb 0ffh	; 3b2a
; desde 37: nada
	defb 0ffh	; 3b2b
; desde 38: ARRIB a 9, SO a 53, N a 0
	defb 009h,009h,008h,035h,00dh,000h,0ffh	; 3b2c
; desde 39: S a 38, N a 40, ABAJO a 60
	defb 002h,026h,00dh,028h,00ah,03ch,0ffh	; 3b33
; desde 40: S a 39, O a 41
	defb 002h,027h,004h,029h,0ffh	; 3b3a
; desde 41: E a 40
	defb 003h,028h,0ffh	; 3b3f
; desde 42: nada
	defb 0ffh	; 3b42
; desde 43: nada
	defb 0ffh	; 3b43
; desde 44: nada
	defb 0ffh	; 3b44
; desde 45: nada
	defb 0ffh	; 3b45
; desde 46: nada
	defb 0ffh	; 3b46
; desde 47: nada
	defb 0ffh	; 3b47
; desde 48: nada
	defb 0ffh	; 3b48
; desde 49: S a 60, ABAJO a 50
	defb 002h,03ch,00ah,032h,0ffh	; 3b49
; desde 50: ARRIB a 49, ABAJO a 51
	defb 009h,031h,00ah,033h,0ffh	; 3b4e
; desde 51: ARRIB a 50
	defb 009h,032h,0ffh	; 3b53
; desde 52: nada
	defb 0ffh	; 3b56
; desde 53: O a 54, NE a 38, ABAJO a 66
	defb 004h,036h,005h,026h,00ah,042h,0ffh	; 3b57
; desde 54: E a 53, N a 0
	defb 003h,035h,00dh,000h,0ffh	; 3b5e
; desde 55: S a 54, N a 56, ABAJO a 70
	defb 002h,036h,00dh,038h,00ah,046h,0ffh	; 3b63
; desde 56: S a 55
	defb 002h,037h,0ffh	; 3b6a
; desde 57: nada
	defb 0ffh	; 3b6d
; desde 58: nada
	defb 0ffh	; 3b6e
; desde 59: nada
	defb 0ffh	; 3b6f
; desde 60: NO a 70, E a 68, O a 67, S a 16, N a 49, ARRIB a 39
	defb 006h,046h,003h,044h,004h,043h,002h,010h,00dh,031h,009h,027h,0ffh	; 3b70
; desde 61: nada
	defb 0ffh	; 3b7d
; desde 62: nada
	defb 0ffh	; 3b7e
; desde 63: nada
	defb 0ffh	; 3b7f
; desde 64: ARRIB a 66
	defb 009h,042h,0ffh	; 3b80
; desde 65: ARRIB a 67
	defb 009h,043h,0ffh	; 3b83
; desde 66: ABAJO a 64, E a 67, ARRIB a 53
	defb 00ah,040h,003h,043h,009h,035h,0ffh	; 3b86
; desde 67: ABAJO a 65, E a 60, O a 66
	defb 00ah,041h,003h,03ch,004h,042h,0ffh	; 3b8d
; desde 68: O a 60
	defb 004h,03ch,0ffh	; 3b94
; desde 69: nada
	defb 0ffh	; 3b97
; desde 70: NE a 72, SE a 60, SO a 76, ARRIB a 55
	defb 005h,048h,007h,03ch,008h,04ch,009h,037h,0ffh	; 3b98
; desde 71: nada
	defb 0ffh	; 3ba1
; desde 72: SO a 70, E a 0
	defb 008h,046h,003h,000h,0ffh	; 3ba2
; desde 73: N a 77, ENTRA a 77, O a 0
	defb 00dh,04dh,00bh,04dh,004h,000h,0ffh	; 3ba7
; desde 74: S a 76, NE a 0, N a 0
	defb 002h,04ch,005h,000h,00dh,000h,0ffh	; 3bae
; desde 75: E a 84, S a 0, SO a 0
	defb 003h,054h,002h,000h,008h,000h,0ffh	; 3bb5
; desde 76: N a 74, S a 70
	defb 00dh,04ah,002h,046h,0ffh	; 3bbc
; desde 77: S a 73, SALGO a 73
	defb 002h,049h,00ch,049h,0ffh	; 3bc1
; desde 78: ABAJO a 64, ENTRA a 0
	defb 00ah,040h,00bh,000h,0ffh	; 3bc6
; desde 79: nada
	defb 0ffh	; 3bcb
; desde 80: nada
	defb 0ffh	; 3bcc
; desde 81: nada
	defb 0ffh	; 3bcd
; desde 82: nada
	defb 0ffh	; 3bce
; desde 83: nada
	defb 0ffh	; 3bcf
; desde 84: ABAJO a 88, O a 75
	defb 00ah,058h,004h,04bh,0ffh	; 3bd0
; desde 85: nada
	defb 0ffh	; 3bd5
; desde 86: nada
	defb 0ffh	; 3bd6
; desde 87: nada
	defb 0ffh	; 3bd7
; desde 88: ARRIB a 84, ENTRA a 0
	defb 009h,054h,00bh,000h,0ffh	; 3bd8
; desde 89: E a 88, SALGO a 88
	defb 003h,058h,00ch,058h,0ffh	; 3bdd
; desde 90: ABAJO a 76
	defb 00ah,04ch,0ffh	; 3be2
; desde 91: nada
	defb 0ffh	; 3be5
; desde 92: nada
	defb 0ffh	; 3be6
; desde 93: nada
	defb 0ffh	; 3be7
; desde 94: nada
	defb 0ffh	; 3be8
; desde 95: nada
	defb 0ffh	; 3be9
; desde 96: nada
	defb 0ffh	; 3bea
; desde 97: nada
	defb 0ffh	; 3beb
; desde 98: nada
	defb 0ffh	; 3bec
; desde 99: nada
	defb 0ffh	; 3bed
; desde 100: nada
	defb 0ffh	; 3bee
; desde 101: nada
	defb 0ffh	; 3bef
; desde 102: nada
	defb 0ffh	; 3bf0
; desde 103: nada
	defb 0ffh	; 3bf1
; desde 104: nada
	defb 0ffh	; 3bf2
; desde 105: nada
	defb 0ffh	; 3bf3
; desde 106: nada
	defb 0ffh	; 3bf4
; desde 107: nada
	defb 0ffh	; 3bf5
; desde 108: nada
	defb 0ffh	; 3bf6

; ===== LAS CONEXIONES: palabra y localidad =====
DATA_conexiones:
; donde empieza la de cada localidad
	defw 03a1eh,03a1fh,03a20h,03a21h,03a26h,03a2bh,03a30h,03a31h	; 3bf7
	defw 03a36h,03a3bh,03a42h,03a47h,03a4ch,03a53h,03a54h,03a69h	; 3c07
	defw 03a7eh,03a93h,03aa8h,03abdh,03ad2h,03adfh,03aech,03af9h	; 3c17
	defw 03b06h,03b13h,03b20h,03b21h,03b22h,03b23h,03b24h,03b25h	; 3c27
	defw 03b26h,03b27h,03b28h,03b29h,03b2ah,03b2bh,03b2ch,03b33h	; 3c37
	defw 03b3ah,03b3fh,03b42h,03b43h,03b44h,03b45h,03b46h,03b47h	; 3c47
	defw 03b48h,03b49h,03b4eh,03b53h,03b56h,03b57h,03b5eh,03b63h	; 3c57
	defw 03b6ah,03b6dh,03b6eh,03b6fh,03b70h,03b7dh,03b7eh,03b7fh	; 3c67
	defw 03b80h,03b83h,03b86h,03b8dh,03b94h,03b97h,03b98h,03ba1h	; 3c77
	defw 03ba2h,03ba7h,03baeh,03bb5h,03bbch,03bc1h,03bc6h,03bcbh	; 3c87
	defw 03bcch,03bcdh,03bceh,03bcfh,03bd0h,03bd5h,03bd6h,03bd7h	; 3c97
	defw 03bd8h,03bddh,03be2h,03be5h,03be6h,03be7h,03be8h,03be9h	; 3ca7
	defw 03beah,03bebh,03bech,03bedh,03beeh,03befh,03bf0h,03bf1h	; 3cb7
	defw 03bf2h,03bf3h,03bf4h,03bf5h,03bf6h	; 3cc7

; ===== EL NOMBRE Y EL ADJETIVO DE CADA OBJETO =====
DATA_palabras_de_objetos:
	defb 032h,0ffh	; 3cd1
	defb 033h,0ffh	; 3cd3
	defb 032h,0ffh	; 3cd5
	defb 034h,0ffh	; 3cd7
	defb 035h,0ffh	; 3cd9
	defb 035h,0ffh	; 3cdb
	defb 036h,0ffh	; 3cdd
	defb 037h,0ffh	; 3cdf
	defb 038h,0ffh	; 3ce1
	defb 04ah,0ffh	; 3ce3
	defb 038h,0ffh	; 3ce5
	defb 035h,0ffh	; 3ce7
	defb 024h,0ffh	; 3ce9
	defb 03ah,0ffh	; 3ceb
	defb 03bh,0ffh	; 3ced
	defb 02eh,0ffh	; 3cef
	defb 03ch,0ffh	; 3cf1
	defb 03dh,0ffh	; 3cf3
	defb 03eh,0ffh	; 3cf5
	defb 03fh,0ffh	; 3cf7
	defb 040h,0ffh	; 3cf9
	defb 041h,0ffh	; 3cfb
	defb 042h,0ffh	; 3cfd
	defb 043h,0ffh	; 3cff
	defb 044h,0ffh	; 3d01
	defb 045h,0ffh	; 3d03
	defb 046h,0ffh	; 3d05
	defb 047h,0ffh	; 3d07
	defb 048h,0ffh	; 3d09
	defb 049h,0ffh	; 3d0b

; ===== LO QUE PESA: bit 6, guarda cosas; bit 7, se puede poner =====
DATA_pesos:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 3d0d
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 3d1d

; ===== DONDE EMPIEZA CADA OBJETO: 252 en ninguna parte, 253 puesto, 254 encima =====
DATA_donde_empiezan:
; 0 Una linterna encendida{14}01{15}: en ninguna parte
; 1 Una moneda{14}23{15}: encima
; 2 Una linterna apagada{14}01{15}: en ninguna parte
; 3 Una tortilla{14}?/{15}: encima
; 4 Una botella{14}&'{15}: en ninguna parte
; 5 Una botella con agua{14}*+{15}: en ninguna parte
; 6 Una llave{14},-{15}: encima
; 7 Una pila{14}45{15}: en ninguna parte
; 8 Una jaula{14}ab{15}: 4
; 9 Una varita mágica{14}ef{15}: 5
; 10 Una jaula con pájaro{14}=~{15}: en ninguna parte
; 11 Una botella con aceite{14}*+{15}: en ninguna parte
; 12 Un hueso humano algo chamuscado{14}89{15}: 54
; 13 Una almohada{14}#${15}: 68
; 14 Un hacha{14}ut{15}: en ninguna parte
; 15 Un canto rodado{14}:{15}: 4
; 16 Una pepita de oro{14}>{15}: en ninguna parte
; 17 Un diamante{14}ij{15}: 11
; 18 Una barra de titanio{14}pq{15}: 39
; 19 Una joya{14}rs{15}: en ninguna parte
; 20 Unas especias indias{14}%{15}: 64
; 21 Una alfombra persa{14}gh{15}: en ninguna parte
; 22 Un tridente marino{14}vw{15}: 90
; 23 Una gran perla{14}x{15}: en ninguna parte
; 24 Un huevo de oro{14}m{15}: 78
; 25 Una cadena de plata{14}{}{15}: en ninguna parte
; 26 Una pirámide de platino{14}cd{15}: 77
; 27 Una esmeralda{14}kl{15}: 72
; 28 Un jarrón chino{14}yz{15}: 70
; 29 Un garfio de oro{14}no{15}: 19
	defb 0fch,0feh,0fch,0feh,0fch,0fch,0feh,0fch,004h,005h,0fch,0fch,036h,044h,0fch,004h	; 3d2b
	defb 0fch,00bh,027h,0fch,040h,0fch,05ah,0fch,04eh,0fch,04dh,048h,046h,013h,0ffh	; 3d3b
; 0, _ _: ZERO 100; PROCESS 3; DONE
	defb 00bh,064h,04bh,003h,016h,0ffh	; 3d4a
; 0, AD _: MESSAGE 162; DONE
	defb 026h,0a2h,016h,0ffh	; 3d50
; 0, SALID _: PROCESS 10; DONE
	defb 04bh,00ah,016h,0ffh	; 3d54
; 0, _ FIGUR: AT 41; MESSAGE 138; DONE
	defb 000h,029h,026h,08ah,016h,0ffh	; 3d58
; 0, ABRIR LáMPA: LET 33,107; LET 34,55
	defb 033h,021h,06bh,033h,022h,037h,0ffh	; 3d5e
; 0, BAÑAR JARRó: CARRIED 28; DESTROY 28; MESSAGE 32; DONE
	defb 008h,01ch,02bh,01ch,026h,020h,016h,0ffh	; 3d65
; 0, DEJA PáJAR: LET 33,18; LET 34,56
	defb 033h,021h,012h,033h,022h,038h,0ffh	; 3d6d
; 0, S _: AT 75; LET 33,104
	defb 000h,04bh,033h,021h,068h,0ffh	; 3d74
; 0, S _: AT 77; CLEAR 0; GOTO 73; DESC
	defb 000h,04dh,030h,000h,025h,049h,013h,0ffh	; 3d7a
; 0, E _: AT 72; EQ 1,1; CARRIED 27; CLEAR 0; GOTO 73; DESC
	defb 000h,048h,00dh,001h,001h,008h,01bh,030h,000h,025h,049h,013h,0ffh	; 3d82
; 0, E _: AT 72; ZERO 1; CLEAR 0; GOTO 73; DESC
	defb 000h,048h,00bh,001h,030h,000h,025h,049h,013h,0ffh	; 3d8f
; 0, E _: AT 72; MESSAGE 33; DONE
	defb 000h,048h,026h,021h,016h,0ffh	; 3d99
; 0, E _: AT 4; CLEAR 0; GOTO 3; DESC
	defb 000h,004h,030h,000h,025h,003h,013h,0ffh	; 3d9f
; 0, O _: AT 9; PRESENT 16; NOTCARR 16; DESTROY 16; CLEAR 230; CLEAR 102
	defb 000h,009h,004h,010h,009h,010h,02bh,010h,030h,0e6h,030h,066h,0ffh	; 3da7
; 0, O _: AT 9; ZERO 103; CLEAR 160; GOTO 10; DESC
	defb 000h,009h,00bh,067h,030h,0a0h,025h,00ah,013h,0ffh	; 3db4
; 0, O _: AT 10; ZERO 160; PROCESS 9
	defb 000h,00ah,00bh,0a0h,04bh,009h,0ffh	; 3dbe
; 0, E _: AT 10; NOTZERO 160; PROCESS 9
	defb 000h,00ah,00ch,0a0h,04bh,009h,0ffh	; 3dc5
; 0, E _: AT 12; ZERO 103; SET 160; GOTO 10; DESC
	defb 000h,00ch,00bh,067h,02fh,0a0h,025h,00ah,013h,0ffh	; 3dcc
; 0, SALGO _: AT 3; NOTZERO 152; WINDOW 7; CLS; WINDOW 5; PRINTAT 8,0; MESSAGE 145; END
	defb 000h,003h,00ch,098h,04eh,007h,01dh,04eh,005h,063h,008h,000h,026h,091h,015h,0ffh	; 3dd6
; 0, SALGO _: AT 3; MESSAGE 33; DONE
	defb 000h,003h,026h,021h,016h,0ffh	; 3de6
; 0, SALGO _: AT 77; CLEAR 0; GOTO 73; DESC
	defb 000h,04dh,030h,000h,025h,049h,013h,0ffh	; 3dec
; 0, O _: AT 73; EQ 1,1; CARRIED 27; SET 0; GOTO 72; DESC
	defb 000h,049h,00dh,001h,001h,008h,01bh,02fh,000h,025h,048h,013h,0ffh	; 3df4
; 0, O _: AT 73; ZERO 1; SET 0; GOTO 72; DESC
	defb 000h,049h,00bh,001h,02fh,000h,025h,048h,013h,0ffh	; 3e01
; 0, O _: AT 73; MESSAGE 33; DONE
	defb 000h,049h,026h,021h,016h,0ffh	; 3e0b
; 0, O _: AT 3; SET 0; GOTO 4; DESC
	defb 000h,003h,02fh,000h,025h,004h,013h,0ffh	; 3e11
; 0, NE _: AT 74; LET 33,104; LET 34,105
	defb 000h,04ah,033h,021h,068h,033h,022h,069h,0ffh	; 3e19
; 0, SO _: AT 38; GT 104,8; GOTO 53; DESC
	defb 000h,026h,00eh,068h,008h,025h,035h,013h,0ffh	; 3e22
; 0, SO _: AT 38; MESSAGE 8; LET 104,9; DONE
	defb 000h,026h,026h,008h,033h,068h,009h,016h,0ffh	; 3e2b
; 0, SO _: AT 75; LET 33,104; LET 34,105
	defb 000h,04bh,033h,021h,068h,033h,022h,069h,0ffh	; 3e34
; 0, ARRIB _: AT 9; PRESENT 16; NOTCARR 16; DESTROY 16; CLEAR 230; CLEAR 102; NOTDONE
	defb 000h,009h,004h,010h,009h,010h,02bh,010h,030h,0e6h,030h,066h,067h,0ffh	; 3e3d
; 0, ABAJO _: AT 9; PRESENT 16; NOTCARR 16; DESTROY 16; CLEAR 230; CLEAR 102; NOTDONE
	defb 000h,009h,004h,010h,009h,010h,02bh,010h,030h,0e6h,030h,066h,067h,0ffh	; 3e4b
; 0, ARRIB BROTE: AT 64; GT 109,1; GOTO 78; DESC
	defb 000h,040h,00eh,06dh,001h,025h,04eh,013h,0ffh	; 3e59
; 0, ARRIB BROTE: AT 64; MESSAGE 30; CLEAR 109; DONE
	defb 000h,040h,026h,01eh,030h,06dh,016h,0ffh	; 3e62
; 0, ENTRA _: AT 73; SET 0; GOTO 77; DESC
	defb 000h,049h,02fh,000h,025h,04dh,013h,0ffh	; 3e6a
; 0, ENTRA _: AT 78; EQ 114,255; GOTO 90; DESC
	defb 000h,04eh,00dh,072h,0ffh,025h,05ah,013h,0ffh	; 3e72
; 0, ENTRA _: AT 78; MESSAGE 33; DONE
	defb 000h,04eh,026h,021h,016h,0ffh	; 3e7b
; 0, ENTRA _: AT 88; NOTZERO 113; GOTO 89; DESC
	defb 000h,058h,00ch,071h,025h,059h,013h,0ffh	; 3e81
; 0, ENTRA _: AT 88; MESSAGE 33; DONE
	defb 000h,058h,026h,021h,016h,0ffh	; 3e89
; 0, N _: AT 38; GT 104,8; GOTO 39; DESC
	defb 000h,026h,00eh,068h,008h,025h,027h,013h,0ffh	; 3e8f
; 0, N _: AT 38; MESSAGE 8; LET 104,9; DONE
	defb 000h,026h,026h,008h,033h,068h,009h,016h,0ffh	; 3e98
; 0, N _: AT 54; EQ 107,255; GOTO 55; DESC
	defb 000h,036h,00dh,06bh,0ffh,025h,037h,013h,0ffh	; 3ea1
; 0, N _: AT 54; MESSAGE 33; DONE
	defb 000h,036h,026h,021h,016h,0ffh	; 3eaa
; 0, N _: AT 73; SET 0; GOTO 77; DESC
	defb 000h,049h,02fh,000h,025h,04dh,013h,0ffh	; 3eb0
; 0, N _: AT 74; LET 33,104; LET 34,105
	defb 000h,04ah,033h,021h,068h,033h,022h,069h,0ffh	; 3eb8
; 0, I _: PROCESS 6
	defb 04bh,006h,0ffh	; 3ec1
; 0, AYUDA _: PROCESS 5; DONE
	defb 04bh,005h,016h,0ffh	; 3ec4
; 0, DORMI _: MESSAGE 101; DONE
	defb 026h,065h,016h,0ffh	; 3ec8
; 0, EMPUJ _: AT 3; MESSAGE 33; DONE
	defb 000h,003h,026h,021h,016h,0ffh	; 3ecc
; 0, DAR LáMPA: PRESENT 0; PROCESS 20; ABSENT 0; ANYKEY; DESC
	defb 004h,000h,04bh,014h,005h,000h,018h,013h,0ffh	; 3ed2
; 0, DAR LáMPA: PRESENT 0; DONE
	defb 004h,000h,016h,0ffh	; 3edb
; 0, DAR _: PROCESS 20; DONE
	defb 04bh,014h,016h,0ffh	; 3edf
; 0, ABRIR BARRO: NOTAT 38; CARRIED 10; SWAP 10,8; MESSAGE 11; CLEAR 122; DONE
	defb 001h,026h,008h,00ah,02dh,00ah,008h,026h,00bh,030h,07ah,016h,0ffh	; 3ee3
; 0, ABRIR BARRO: LT 104,9; CARRIED 10; SWAP 10,8; MESSAGE 11; CLEAR 122; MESSAGE 10; SET 104; CREATE 19; DONE
	defb 00fh,068h,009h,008h,00ah,02dh,00ah,008h,026h,00bh,030h,07ah,026h,00ah,02fh,068h	; 3ef0
	defb 02ch,013h,016h,0ffh	; 3f00
; 0, ABRIR BARRO: CARRIED 10; MESSAGE 9; ANYKEY; CLEAR 0; GOTO 92; DESC
	defb 008h,00ah,026h,009h,018h,030h,000h,025h,05ch,013h,0ffh	; 3f04
; 0, ABRIR BARRO: AT 88; CARRIED 6; MESSAGE 57; SET 113; DONE
	defb 000h,058h,008h,006h,026h,039h,02fh,071h,016h,0ffh	; 3f0f
; 0, ABRIR BARRO: AT 88; MESSAGE 56; DONE
	defb 000h,058h,026h,038h,016h,0ffh	; 3f19
; 0, ABRIR BARRO: CARRIED 8; MESSAGE 105; DONE
	defb 008h,008h,026h,069h,016h,0ffh	; 3f1f
; 0, ABRIR ALMEJ: AT 49; CARRIED 22; ZERO 106; MESSAGE 15; PLACE 23,51; SET 106; DONE
	defb 000h,031h,008h,016h,00bh,06ah,026h,00fh,02eh,017h,033h,02fh,06ah,016h,0ffh	; 3f25
; 0, ABRIR ALMEJ: AT 49; CARRIED 22; MESSAGE 16; DONE
	defb 000h,031h,008h,016h,026h,010h,016h,0ffh	; 3f34
; 0, ABRIR ALMEJ: AT 49; MESSAGE 17; DONE
	defb 000h,031h,026h,011h,016h,0ffh	; 3f3c
; 0, ABRIR PUERT: AT 78; EQ 114,1; SET 114; MESSAGE 60; DONE
	defb 000h,04eh,00dh,072h,001h,02fh,072h,026h,03ch,016h,0ffh	; 3f42
; 0, ABRIR _: AT 3; MESSAGE 33; DONE
	defb 000h,003h,026h,021h,016h,0ffh	; 3f4d
; 0, CERRA BARRO: CARRIED 10; MESSAGE 105; DONE
	defb 008h,00ah,026h,069h,016h,0ffh	; 3f53
; 0, AGITA VARIT: ATGT 9; ATLT 12; CARRIED 9; PLUS 103,1; GOTO 11; EQ 103,2; CLEAR 103; GOTO 10
	defb 002h,009h,003h,00ch,008h,009h,031h,067h,001h,025h,00bh,00dh,067h,002h,030h,067h	; 3f59
	defb 025h,00ah,0ffh	; 3f69
; 0, AGITA VARIT: CARRIED 9; ATGT 9; ATLT 12; DESC
	defb 008h,009h,002h,009h,003h,00ch,013h,0ffh	; 3f6c
; 0, AGITA VARIT: CARRIED 9; PRESENT 10; PROCESS 7
	defb 008h,009h,004h,00ah,04bh,007h,0ffh	; 3f74
; 0, AGITA VARIT: CARRIED 9; AT 7; ZERO 122; PROCESS 7
	defb 008h,009h,000h,007h,00bh,07ah,04bh,007h,0ffh	; 3f7b
; 0, AGITA VARIT: CARRIED 9; OK
	defb 008h,009h,017h,0ffh	; 3f84
; 0, AGITA VARIT: LET 33,20
	defb 033h,021h,014h,0ffh	; 3f88
; 0, SACAR BATER: NOUN2 118; AT 25; LET 33,20
	defb 045h,076h,000h,019h,033h,021h,014h,0ffh	; 3f8c
; 0, BUSCA _: AT 9; ZERO 102; MESSAGE 143; DONE
	defb 000h,009h,00bh,066h,026h,08fh,016h,0ffh	; 3f94
; 0, BUSCA PEPIT: AT 9; ISAT 16,9; SYSMESS 49; DONE
	defb 000h,009h,037h,010h,009h,036h,031h,016h,0ffh	; 3f9c
; 0, AGARR _: AT 38; LT 104,9; LET 104,9; MESSAGE 8; DONE
	defb 000h,026h,00fh,068h,009h,033h,068h,009h,026h,008h,016h,0ffh	; 3fa5
; 0, AGARR TODO: DOALL 255
	defb 055h,0ffh,0ffh	; 3fb1
; 0, AGARR ALMOH: ISAT 13,255; ISAT 28,255; NOTAT 68; GET 13; LET 51,28; MESSAGE 32; DESTROY 28; DONE
	defb 037h,00dh,0ffh,037h,01ch,0ffh,001h,044h,028h,00dh,033h,033h,01ch,026h,020h,02bh	; 3fb4
	defb 01ch,016h,0ffh	; 3fc4
; 0, AGARR PáJAR: AT 7; NOTCARR 9; CARRIED 8; ZERO 122; SWAP 8,10; SET 122; MESSAGE 94; DONE
	defb 000h,007h,009h,009h,008h,008h,00bh,07ah,02dh,008h,00ah,02fh,07ah,026h,05eh,016h	; 3fc7
	defb 0ffh	; 3fd7
; 0, AGARR PáJAR: AT 7; MESSAGE 11; DONE
	defb 000h,007h,026h,00bh,016h,0ffh	; 3fd8
; 0, AGARR BROTE: AT 64; MESSAGE 29; DONE
	defb 000h,040h,026h,01dh,016h,0ffh	; 3fde
; 0, AGARR PEPIT: AT 9; ZERO 102; MESSAGE 143; DONE
	defb 000h,009h,00bh,066h,026h,08fh,016h,0ffh	; 3fe4
; 0, AGARR HACHA: ABSENT 14; AT 78; NOTDONE
	defb 005h,00eh,000h,04eh,067h,0ffh	; 3fec
; 0, AGARR _: AUTOG; DONE
	defb 01fh,016h,0ffh	; 3ff2
; 0, COJER _: MESSAGE 114; DONE
	defb 026h,072h,016h,0ffh	; 3ff5
; 0, COGEL _: AT 70; MESSAGE 113; DONE
	defb 000h,046h,026h,071h,016h,0ffh	; 3ff9
; 0, DEJA TODO: DOALL 254
	defb 055h,0feh,0ffh	; 3fff
; 0, DEJA JARRó: ISNOTAT 13,255; CARRIED 28; NOTAT 68; WHATO; MESSAGE 32; DESTROY 28; DONE
	defb 058h,00dh,0ffh,008h,01ch,001h,044h,064h,026h,020h,02bh,01ch,016h,0ffh	; 4002
; 0, DEJA OSO: AT 89; EQ 111,2; CARRIED 6; SET 111; MESSAGE 43; DONE
	defb 000h,059h,00dh,06fh,002h,008h,006h,02fh,06fh,026h,02bh,016h,0ffh	; 4010
; 0, DEJA OSO: AT 89; CARRIED 6; ZERO 111; MESSAGE 54; ANYKEY; CLEAR 0; GOTO 92; DESC
	defb 000h,059h,008h,006h,00bh,06fh,026h,036h,018h,030h,000h,025h,05ch,013h,0ffh	; 401d
; 0, DEJA OSO: EQ 111,255; ATGT 73; ATLT 76; ZERO 110; MES 40; MESSAGE 41; SET 110; CREATE 25; LET 111,1; DONE
	defb 00dh,06fh,0ffh,002h,049h,003h,04ch,00bh,06eh,04dh,028h,026h,029h,02fh,06eh,02ch	; 402c
	defb 019h,033h,06fh,001h,016h,0ffh	; 403c
; 0, DEJA OSO: EQ 111,255; MESSAGE 40; CREATE 25; LET 111,1; DONE
	defb 00dh,06fh,0ffh,026h,028h,02ch,019h,033h,06fh,001h,016h,0ffh	; 4042
; 0, DEJA _: AUTOD; DONE
	defb 020h,016h,0ffh	; 404e
; 0, ENCEN LáMPA: EQ 8,2; MESSAGE 74; NOTDONE
	defb 00dh,008h,002h,026h,04ah,067h,0ffh	; 4051
; 0, ENCEN LáMPA: CARRIED 2; NOTZERO 115; SWAP 2,0; DESC
	defb 008h,002h,00ch,073h,02dh,002h,000h,013h,0ffh	; 4058
; 0, APAGA LáMPA: CARRIED 0; SWAP 0,2; DESC
	defb 008h,000h,02dh,000h,002h,013h,0ffh	; 4061
; 0, APAGA LáMPA: CARRIED 2; OK
	defb 008h,002h,017h,0ffh	; 4068
; 0, GRABA RAM: RAMSAVE; DESC
	defb 03eh,013h,0ffh	; 406c
; 0, GRABA _: SAVE; DESC
	defb 019h,013h,0ffh	; 406f
; 0, CARGA _: NOTEQ 34,99; LOAD
	defb 04fh,022h,063h,01ah,0ffh	; 4072
; 0, CARGA RAM: RAMLOAD 248
	defb 03fh,0f8h,0ffh	; 4077
; 0, CARGA _: NOTEQ 34,99; DONE
	defb 04fh,022h,063h,016h,0ffh	; 407a
; 0, GRABA _: WINDOW 7; CLS; DESC
	defb 04eh,007h,01dh,013h,0ffh	; 407f
; 0, PALPA PARED: PROCESS 4; DONE
	defb 04bh,004h,016h,0ffh	; 4084
; 0, PALPA _: MESSAGE 55; DONE
	defb 026h,037h,016h,0ffh	; 4088
; 0, ALUMB _: PROCESS 4; DONE
	defb 04bh,004h,016h,0ffh	; 408c
; 0, ESCUC _: AT 40; MESSAGE 12; DONE
	defb 000h,028h,026h,00ch,016h,0ffh	; 4090
; 0, ECHAR _: CARRIED 5; EQ 34,94; LET 34,53
	defb 008h,005h,00dh,022h,05eh,033h,022h,035h,0ffh	; 4096
; 0, ECHAR BOTEL: CARRIED 5; NOTAT 64; SWAP 4,5; OK
	defb 008h,005h,001h,040h,02dh,004h,005h,017h,0ffh	; 409f
; 0, ECHAR BOTEL: CARRIED 11; NOTAT 64; NOTAT 78; SWAP 11,4; OK
	defb 008h,00bh,001h,040h,001h,04eh,02dh,00bh,004h,017h,0ffh	; 40a8
; 0, ECHAR BOTEL: AT 64; NOTCARR 5; NOTCARR 11; SYSMESS 8; DONE
	defb 000h,040h,009h,005h,009h,00bh,036h,008h,016h,0ffh	; 40b3
; 0, ECHAR BOTEL: AT 64; LET 33,89; LET 34,90
	defb 000h,040h,033h,021h,059h,033h,022h,05ah,0ffh	; 40bd
; 0, ECHAR BOTEL: AT 78; LET 33,45; LET 34,93
	defb 000h,04eh,033h,021h,02dh,033h,022h,05dh,0ffh	; 40c6
; 0, LLENA BOTEL: AT 90; CARRIED 4; SWAP 4,5; OK
	defb 000h,05ah,008h,004h,02dh,004h,005h,017h,0ffh	; 40cf
; 0, LLENA BOTEL: CARRIED 4; AT 41; SWAP 4,5; OK
	defb 008h,004h,000h,029h,02dh,004h,005h,017h,0ffh	; 40d8
; 0, LLENA BOTEL: CARRIED 4; AT 56; SWAP 4,5; OK
	defb 008h,004h,000h,038h,02dh,004h,005h,017h,0ffh	; 40e1
; 0, LLENA BOTEL: CARRIED 4; AT 65; SWAP 4,11; OK
	defb 008h,004h,000h,041h,02dh,004h,00bh,017h,0ffh	; 40ea
; 0, LEER _: LET 34,77; PROCESS 4; DONE
	defb 033h,022h,04dh,04bh,004h,016h,0ffh	; 40f3
; 0, COMER HUESO: CARRIED 12; MESSAGE 3; ANYKEY; CLEAR 0; GOTO 92; DESC
	defb 008h,00ch,026h,003h,018h,030h,000h,025h,05ch,013h,0ffh	; 40fa
; 0, COMER TORTI: CARRIED 3; DESTROY 3; OK
	defb 008h,003h,02bh,003h,017h,0ffh	; 4105
; 0, BEBER _: CARRIED 5; SWAP 4,5; OK
	defb 008h,005h,02dh,004h,005h,017h,0ffh	; 410b
; 0, BEBER _: AT 90; OK
	defb 000h,05ah,017h,0ffh	; 4112
; 0, BEBER _: AT 41; OK
	defb 000h,029h,017h,0ffh	; 4116
; 0, BEBER _: AT 56; OK
	defb 000h,038h,017h,0ffh	; 411a
; 0, ACEIT PUERT: AT 78; CARRIED 11; ZERO 114; SWAP 11,4; MESSAGE 59; LET 114,1; DONE
	defb 000h,04eh,008h,00bh,00bh,072h,02dh,00bh,004h,026h,03bh,033h,072h,001h,016h,0ffh	; 411e
; 0, ACEIT _: NOTDONE
	defb 067h,0ffh	; 412e
; 0, APART NIEBL: AT 9; MESSAGE 4; DONE
	defb 000h,009h,026h,004h,016h,0ffh	; 4130
; 0, SOPLA _: AT 9; ZERO 102; SET 102
	defb 000h,009h,00bh,066h,02fh,066h,0ffh	; 4136
; 0, SOPLA _: ZERO 230; SET 230; PLACE 16,9
	defb 00bh,0e6h,02fh,0e6h,02eh,010h,009h,0ffh	; 413d
; 0, SOPLA _: OK
	defb 017h,0ffh	; 4145
; 0, ASUST _: AT 38; LT 104,9; MESSAGE 8; ANYKEY; MESSAGE 9; ANYKEY; CLEAR 0; GOTO 92; DESC
	defb 000h,026h,00fh,068h,009h,026h,008h,018h,026h,009h,018h,030h,000h,025h,05ch,013h	; 4147
	defb 0ffh	; 4157
; 0, ASUST _: AT 54; LT 107,255; SET 107; MESSAGE 23; PLACE 21,54; DONE
	defb 000h,036h,00fh,06bh,0ffh,02fh,06bh,026h,017h,02eh,015h,036h,016h,0ffh	; 4158
; 0, ASUST _: EQ 118,2; MESSAGE 88; DONE
	defb 00dh,076h,002h,026h,058h,016h,0ffh	; 4166
; 0, ASUST _: ATGT 73; ATLT 76; ZERO 110; MESSAGE 45; PROCESS 9
	defb 002h,049h,003h,04ch,00bh,06eh,026h,02dh,04bh,009h,0ffh	; 416d
; 0, REGAR BROTE: AT 64; CARRIED 5; PLUS 109,1; SWAP 4,5; DESC
	defb 000h,040h,008h,005h,031h,06dh,001h,02dh,004h,005h,013h,0ffh	; 4178
; 0, REGAR BROTE: AT 64; CARRIED 11; MESSAGE 31; CLEAR 109; SWAP 11,4; DONE
	defb 000h,040h,008h,00bh,026h,01fh,030h,06dh,02dh,00bh,004h,016h,0ffh	; 4184
; 0, CAPUL _: PLUS 33,1; ZERO 251; SET 251; MESSAGE 14; DONE
	defb 031h,021h,001h,00bh,0fbh,02fh,0fbh,026h,00eh,016h,0ffh	; 4191
; 0, CABRO _: DESTROY 0; DESTROY 2; MESSAGE 14; ANYKEY; DESC
	defb 02bh,000h,02bh,002h,026h,00eh,018h,013h,0ffh	; 419c
; 0, INTRO MONED: AT 25; NOTZERO 117; CARRIED 1; DESTROY 1; CLEAR 8; MESSAGE 84; CREATE 7; DONE
	defb 000h,019h,00ch,075h,008h,001h,02bh,001h,030h,008h,026h,054h,02ch,007h,016h,0ffh	; 41a5
; 0, INTRO MONED: AT 25; CARRIED 1; DESTROY 1; SET 117; OK
	defb 000h,019h,008h,001h,02bh,001h,02fh,075h,017h,0ffh	; 41b5
; 0, INTRO BATER: NOUN2 118; AT 25; NOTZERO 117; CARRIED 7; CLEAR 8; PLACE 7,25; MESSAGE 84; DONE
	defb 045h,076h,000h,019h,00ch,075h,008h,007h,030h,008h,02eh,007h,019h,026h,054h,016h	; 41bf
	defb 0ffh	; 41cf
; 0, INTRO BATER: NOUN2 118; AT 25; CARRIED 7; DESTROY 7; SET 117; OK
	defb 045h,076h,000h,019h,008h,007h,02bh,007h,02fh,075h,017h,0ffh	; 41d0
; 0, INTRO BATER: CARRIED 7; CARRIED 2; DESTROY 7; SET 115; OK
	defb 008h,007h,008h,002h,02bh,007h,02fh,073h,017h,0ffh	; 41dc
; 0, INTRO BATER: NOTCARR 7; DROP 7; DONE
	defb 009h,007h,029h,007h,016h,0ffh	; 41e6
; 0, BAÑAR BOTEL: CARRIED 4; DESTROY 4; MESSAGE 32; DONE
	defb 008h,004h,02bh,004h,026h,020h,016h,0ffh	; 41ec
; 0, BAÑAR BOTEL: CARRIED 5; DESTROY 5; MESSAGE 32; DONE
	defb 008h,005h,02bh,005h,026h,020h,016h,0ffh	; 41f4
; 0, BAÑAR BOTEL: CARRIED 11; DESTROY 11; MESSAGE 32; DONE
	defb 008h,00bh,02bh,00bh,026h,020h,016h,0ffh	; 41fc
; 0, BAÑAR HACHA: CARRIED 14; ZERO 119; EQ 118,2; CHANCE 50; MESSAGE 90; PLACE 14,255; SET 119; DONE
	defb 008h,00eh,00bh,077h,00dh,076h,002h,00ah,032h,026h,05ah,02eh,00eh,0ffh,02fh,077h	; 4204
	defb 016h,0ffh	; 4214
; 0, BAÑAR HACHA: CARRIED 14; EQ 118,2; MESSAGE 91; DESTROY 14; CLEAR 118; CLEAR 119; PLUS 120,1; DONE
	defb 008h,00eh,00dh,076h,002h,026h,05bh,02bh,00eh,030h,076h,030h,077h,031h,078h,001h	; 4216
	defb 016h,0ffh	; 4226
; 0, BAÑAR _: AT 90; MESSAGE 3; CLEAR 0; GOTO 92; ANYKEY; DESC
	defb 000h,05ah,026h,003h,030h,000h,025h,05ch,018h,013h,0ffh	; 4228
; 0, BAÑAR _: AT 56; MESSAGE 3; CLEAR 0; GOTO 92; ANYKEY; DESC
	defb 000h,038h,026h,003h,030h,000h,025h,05ch,018h,013h,0ffh	; 4233
; 0, BAÑAR _: WHATO; EQ 54,254; PUTO 255; OK
	defb 064h,00dh,036h,0feh,066h,0ffh,017h,0ffh	; 423e
; 0, BAÑAR _: SYSMESS 28; DONE
	defb 036h,01ch,016h,0ffh	; 4246
; 0, ABAND _: QUIT; TURNS; END
	defb 014h,01bh,015h,0ffh	; 424a
; 0, ABAND _: DESC
	defb 013h,0ffh	; 424e
; 0, CRUZA _: ATGT 73; ATLT 76; ZERO 110; MESSAGE 36; DONE
	defb 002h,049h,003h,04ch,00bh,06eh,026h,024h,016h,0ffh	; 4250
; 0, CRUZA _: ATGT 73; ATLT 76; EQ 111,255; MESSAGE 44; CLEAR 0; GOTO 92; ANYKEY; DESC
	defb 002h,049h,003h,04ch,00dh,06fh,0ffh,026h,02ch,030h,000h,025h,05ch,018h,013h,0ffh	; 425a
; 0, CRUZA _: AT 74; GOTO 75; DESC
	defb 000h,04ah,025h,04bh,013h,0ffh	; 426a
; 0, CRUZA _: AT 75; GOTO 74; DESC
	defb 000h,04bh,025h,04ah,013h,0ffh	; 4270
; 0, CRUZA _: AT 11; GOTO 12; DESC
	defb 000h,00bh,025h,00ch,013h,0ffh	; 4276
; 0, CRUZA _: AT 12; GOTO 11; DESC
	defb 000h,00ch,025h,00bh,013h,0ffh	; 427c
; 0, SACAR BATER: CARRIED 0; CLEAR 115; PLACE 7,254; SWAP 0,2; DESC
	defb 008h,000h,030h,073h,02eh,007h,0feh,02dh,000h,002h,013h,0ffh	; 4282
; 0, SACAR BATER: CARRIED 2; NOTZERO 115; PLACE 7,254; CLEAR 115; OK
	defb 008h,002h,00ch,073h,02eh,007h,0feh,030h,073h,017h,0ffh	; 428e
; 0, SALTA _: AT 68; MESSAGE 112; DONE
	defb 000h,044h,026h,070h,016h,0ffh	; 4299
; 0, SALTA _: AT 10; PROCESS 9
	defb 000h,00ah,04bh,009h,0ffh	; 429f
; 0, SALTA _: ATGT 73; ATLT 76; PROCESS 9
	defb 002h,049h,003h,04ch,04bh,009h,0ffh	; 42a4
; 0, D _: DESC
	defb 013h,0ffh	; 42ab
; 0, FEE FIE: AT 78; ISAT 24,78; MESSAGE 49; DONE
	defb 000h,04eh,037h,018h,04eh,026h,031h,016h,0ffh	; 42ad
; 0, FEE FIE: AT 78; CARRIED 24; PLACE 24,78; MES 46; MESSAGE 49; DONE
	defb 000h,04eh,008h,018h,02eh,018h,04eh,04dh,02eh,026h,031h,016h,0ffh	; 42b6
; 0, FEE FIE: AT 78; MESSAGE 50; CREATE 24; DONE
	defb 000h,04eh,026h,032h,02ch,018h,016h,0ffh	; 42c3
; 0, FEE FIE: MESSAGE 115; DONE
	defb 026h,073h,016h,0ffh	; 42cb
; 0, _ RECOL: AT 40; CLEAR 0; GOTO 91; DESC
	defb 000h,028h,030h,000h,025h,05bh,013h,0ffh	; 42cf
; 0, _ RECOL: AT 91; SET 0; GOTO 40; CLS; DESC
	defb 000h,05bh,02fh,000h,025h,028h,01dh,013h,0ffh	; 42d7
; 0, _ RECOL: MESSAGE 115; DONE
	defb 026h,073h,016h,0ffh	; 42e0
; 0, _ MáGIC: AT 40; CLEAR 0; GOTO 73; DESC
	defb 000h,028h,030h,000h,025h,049h,013h,0ffh	; 42e4
; 0, _ MáGIC: AT 73; CARRIED 27; PLACE 27,73
	defb 000h,049h,008h,01bh,02eh,01bh,049h,0ffh	; 42ec
; 0, _ MáGIC: AT 73; SET 0; GOTO 40; DESC
	defb 000h,049h,02fh,000h,025h,028h,013h,0ffh	; 42f4
; 0, _ MáGIC: MESSAGE 115; DONE
	defb 026h,073h,016h,0ffh	; 42fc
; 0, _ XYZZY: AT 5; CLEAR 0; GOTO 91; DESC
	defb 000h,005h,030h,000h,025h,05bh,013h,0ffh	; 4300
; 0, _ XYZZY: AT 91; CLS; SET 0; GOTO 5; DESC
	defb 000h,05bh,01dh,02fh,000h,025h,005h,013h,0ffh	; 4308
; 0, _ XYZZY: MESSAGE 115; DONE
	defb 026h,073h,016h,0ffh	; 4311
; 0, _ PLOVE: MESSAGE 115; DONE
	defb 026h,073h,016h,0ffh	; 4315
; 0, DECIR _: MESSAGE 14; DONE
	defb 026h,00eh,016h,0ffh	; 4319
; 0, _ _: AT 48; CLEAR 105; SYSMESS 7; DONE
	defb 000h,030h,030h,069h,036h,007h,016h,0ffh	; 431d
; 0, _ _: LT 33,14; MOVE 38; DESC
	defb 00fh,021h,00eh,06ah,026h,013h,0ffh	; 4325
; 0, _ _: LT 33,14; SYSMESS 7; EQ 33,13; SYSMESS 3
	defb 00fh,021h,00eh,036h,007h,00dh,021h,00dh,036h,003h,0ffh	; 432c
; 0, _ _: LT 33,9; SYSMESS 3
	defb 00fh,021h,009h,036h,003h,0ffh	; 4337
; 0, _ _: LT 33,14; NEWTEXT; COPYFF 33,200; PLUS 200,116; MES @200; SYSMESS 4; PROCESS 10
	defb 00fh,021h,00eh,05ch,03bh,021h,0c8h,031h,0c8h,074h,0cdh,0c8h,036h,004h,04bh,00ah	; 433d
	defb 0ffh	; 434d

; ----- proceso 0: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_0:
; _ _
	defb 0ffh,0ffh,04ah,03dh	; 434e
; AD _
	defb 078h,0ffh,050h,03dh	; 4352
; SALID _
	defb 070h,0ffh,054h,03dh	; 4356
; _ FIGUR
	defb 0ffh,071h,058h,03dh	; 435a
; ABRIR LáMPA
	defb 012h,032h,05eh,03dh	; 435e
; BAÑAR JARRó
	defb 065h,048h,065h,03dh	; 4362
; DEJA PáJAR
	defb 015h,04ch,06dh,03dh	; 4366
; S _
	defb 002h,0ffh,074h,03dh	; 436a
; S _
	defb 002h,0ffh,07ah,03dh	; 436e
; E _
	defb 003h,0ffh,082h,03dh	; 4372
; E _
	defb 003h,0ffh,08fh,03dh	; 4376
; E _
	defb 003h,0ffh,099h,03dh	; 437a
; E _
	defb 003h,0ffh,09fh,03dh	; 437e
; O _
	defb 004h,0ffh,0a7h,03dh	; 4382
; O _
	defb 004h,0ffh,0b4h,03dh	; 4386
; O _
	defb 004h,0ffh,0beh,03dh	; 438a
; E _
	defb 003h,0ffh,0c5h,03dh	; 438e
; E _
	defb 003h,0ffh,0cch,03dh	; 4392
; SALGO _
	defb 00ch,0ffh,0d6h,03dh	; 4396
; SALGO _
	defb 00ch,0ffh,0e6h,03dh	; 439a
; SALGO _
	defb 00ch,0ffh,0ech,03dh	; 439e
; O _
	defb 004h,0ffh,0f4h,03dh	; 43a2
; O _
	defb 004h,0ffh,001h,03eh	; 43a6
; O _
	defb 004h,0ffh,00bh,03eh	; 43aa
; O _
	defb 004h,0ffh,011h,03eh	; 43ae
; NE _
	defb 005h,0ffh,019h,03eh	; 43b2
; SO _
	defb 008h,0ffh,022h,03eh	; 43b6
; SO _
	defb 008h,0ffh,02bh,03eh	; 43ba
; SO _
	defb 008h,0ffh,034h,03eh	; 43be
; ARRIB _
	defb 009h,0ffh,03dh,03eh	; 43c2
; ABAJO _
	defb 00ah,0ffh,04bh,03eh	; 43c6
; ARRIB BROTE
	defb 009h,05ah,059h,03eh	; 43ca
; ARRIB BROTE
	defb 009h,05ah,062h,03eh	; 43ce
; ENTRA _
	defb 00bh,0ffh,06ah,03eh	; 43d2
; ENTRA _
	defb 00bh,0ffh,072h,03eh	; 43d6
; ENTRA _
	defb 00bh,0ffh,07bh,03eh	; 43da
; ENTRA _
	defb 00bh,0ffh,081h,03eh	; 43de
; ENTRA _
	defb 00bh,0ffh,089h,03eh	; 43e2
; N _
	defb 00dh,0ffh,08fh,03eh	; 43e6
; N _
	defb 00dh,0ffh,098h,03eh	; 43ea
; N _
	defb 00dh,0ffh,0a1h,03eh	; 43ee
; N _
	defb 00dh,0ffh,0aah,03eh	; 43f2
; N _
	defb 00dh,0ffh,0b0h,03eh	; 43f6
; N _
	defb 00dh,0ffh,0b8h,03eh	; 43fa
; I _
	defb 00eh,0ffh,0c1h,03eh	; 43fe
; AYUDA _
	defb 00fh,0ffh,0c4h,03eh	; 4402
; DORMI _
	defb 010h,0ffh,0c8h,03eh	; 4406
; EMPUJ _
	defb 011h,0ffh,0cch,03eh	; 440a
; DAR LáMPA
	defb 06ah,032h,0d2h,03eh	; 440e
; DAR LáMPA
	defb 06ah,032h,0dbh,03eh	; 4412
; DAR _
	defb 06ah,0ffh,0dfh,03eh	; 4416
; ABRIR BARRO
	defb 012h,038h,0e3h,03eh	; 441a
; ABRIR BARRO
	defb 012h,038h,0f0h,03eh	; 441e
; ABRIR BARRO
	defb 012h,038h,004h,03fh	; 4422
; ABRIR BARRO
	defb 012h,038h,00fh,03fh	; 4426
; ABRIR BARRO
	defb 012h,038h,019h,03fh	; 442a
; ABRIR BARRO
	defb 012h,038h,01fh,03fh	; 442e
; ABRIR ALMEJ
	defb 012h,055h,025h,03fh	; 4432
; ABRIR ALMEJ
	defb 012h,055h,034h,03fh	; 4436
; ABRIR ALMEJ
	defb 012h,055h,03ch,03fh	; 443a
; ABRIR PUERT
	defb 012h,05dh,042h,03fh	; 443e
; ABRIR _
	defb 012h,0ffh,04dh,03fh	; 4442
; CERRA BARRO
	defb 013h,038h,053h,03fh	; 4446
; AGITA VARIT
	defb 051h,04ah,059h,03fh	; 444a
; AGITA VARIT
	defb 051h,04ah,06ch,03fh	; 444e
; AGITA VARIT
	defb 051h,04ah,074h,03fh	; 4452
; AGITA VARIT
	defb 051h,04ah,07bh,03fh	; 4456
; AGITA VARIT
	defb 051h,04ah,084h,03fh	; 445a
; AGITA VARIT
	defb 051h,04ah,088h,03fh	; 445e
; SACAR BATER
	defb 06bh,037h,08ch,03fh	; 4462
; BUSCA _
	defb 072h,0ffh,094h,03fh	; 4466
; BUSCA PEPIT
	defb 072h,03ch,09ch,03fh	; 446a
; AGARR _
	defb 014h,0ffh,0a5h,03fh	; 446e
; AGARR TODO
	defb 014h,016h,0b1h,03fh	; 4472
; AGARR ALMOH
	defb 014h,03ah,0b4h,03fh	; 4476
; AGARR PáJAR
	defb 014h,04ch,0c7h,03fh	; 447a
; AGARR PáJAR
	defb 014h,04ch,0d8h,03fh	; 447e
; AGARR BROTE
	defb 014h,05ah,0deh,03fh	; 4482
; AGARR PEPIT
	defb 014h,03ch,0e4h,03fh	; 4486
; AGARR HACHA
	defb 014h,03bh,0ech,03fh	; 448a
; AGARR _
	defb 014h,0ffh,0f2h,03fh	; 448e
; COJER _
	defb 06dh,0ffh,0f5h,03fh	; 4492
; COGEL _
	defb 06ch,0ffh,0f9h,03fh	; 4496
; DEJA TODO
	defb 015h,016h,0ffh,03fh	; 449a
; DEJA JARRó
	defb 015h,048h,002h,040h	; 449e
; DEJA OSO
	defb 015h,05bh,010h,040h	; 44a2
; DEJA OSO
	defb 015h,05bh,01dh,040h	; 44a6
; DEJA OSO
	defb 015h,05bh,02ch,040h	; 44aa
; DEJA OSO
	defb 015h,05bh,042h,040h	; 44ae
; DEJA _
	defb 015h,0ffh,04eh,040h	; 44b2
; ENCEN LáMPA
	defb 017h,032h,051h,040h	; 44b6
; ENCEN LáMPA
	defb 017h,032h,058h,040h	; 44ba
; APAGA LáMPA
	defb 018h,032h,061h,040h	; 44be
; APAGA LáMPA
	defb 018h,032h,068h,040h	; 44c2
; GRABA RAM
	defb 01ah,063h,06ch,040h	; 44c6
; GRABA _
	defb 01ah,0ffh,06fh,040h	; 44ca
; CARGA _
	defb 01bh,0ffh,072h,040h	; 44ce
; CARGA RAM
	defb 01bh,063h,077h,040h	; 44d2
; CARGA _
	defb 01bh,0ffh,07ah,040h	; 44d6
; GRABA _
	defb 01ah,0ffh,07fh,040h	; 44da
; PALPA PARED
	defb 074h,075h,084h,040h	; 44de
; PALPA _
	defb 074h,0ffh,088h,040h	; 44e2
; ALUMB _
	defb 01eh,0ffh,08ch,040h	; 44e6
; ESCUC _
	defb 058h,0ffh,090h,040h	; 44ea
; ECHAR _
	defb 021h,0ffh,096h,040h	; 44ee
; ECHAR BOTEL
	defb 021h,035h,09fh,040h	; 44f2
; ECHAR BOTEL
	defb 021h,035h,0a8h,040h	; 44f6
; ECHAR BOTEL
	defb 021h,035h,0b3h,040h	; 44fa
; ECHAR BOTEL
	defb 021h,035h,0bdh,040h	; 44fe
; ECHAR BOTEL
	defb 021h,035h,0c6h,040h	; 4502
; LLENA BOTEL
	defb 022h,035h,0cfh,040h	; 4506
; LLENA BOTEL
	defb 022h,035h,0d8h,040h	; 450a
; LLENA BOTEL
	defb 022h,035h,0e1h,040h	; 450e
; LLENA BOTEL
	defb 022h,035h,0eah,040h	; 4512
; LEER _
	defb 025h,0ffh,0f3h,040h	; 4516
; COMER HUESO
	defb 026h,024h,0fah,040h	; 451a
; COMER TORTI
	defb 026h,034h,005h,041h	; 451e
; BEBER _
	defb 028h,0ffh,00bh,041h	; 4522
; BEBER _
	defb 028h,0ffh,012h,041h	; 4526
; BEBER _
	defb 028h,0ffh,016h,041h	; 452a
; BEBER _
	defb 028h,0ffh,01ah,041h	; 452e
; ACEIT PUERT
	defb 02dh,05dh,01eh,041h	; 4532
; ACEIT _
	defb 02dh,0ffh,02eh,041h	; 4536
; APART NIEBL
	defb 04eh,050h,030h,041h	; 453a
; SOPLA _
	defb 04fh,0ffh,036h,041h	; 453e
; SOPLA _
	defb 04fh,0ffh,03dh,041h	; 4542
; SOPLA _
	defb 04fh,0ffh,045h,041h	; 4546
; ASUST _
	defb 057h,0ffh,047h,041h	; 454a
; ASUST _
	defb 057h,0ffh,058h,041h	; 454e
; ASUST _
	defb 057h,0ffh,066h,041h	; 4552
; ASUST _
	defb 057h,0ffh,06dh,041h	; 4556
; REGAR BROTE
	defb 059h,05ah,078h,041h	; 455a
; REGAR BROTE
	defb 059h,05ah,084h,041h	; 455e
; CAPUL _
	defb 05fh,0ffh,091h,041h	; 4562
; CABRO _
	defb 060h,0ffh,09ch,041h	; 4566
; INTRO MONED
	defb 064h,033h,0a5h,041h	; 456a
; INTRO MONED
	defb 064h,033h,0b5h,041h	; 456e
; INTRO BATER
	defb 064h,037h,0bfh,041h	; 4572
; INTRO BATER
	defb 064h,037h,0d0h,041h	; 4576
; INTRO BATER
	defb 064h,037h,0dch,041h	; 457a
; INTRO BATER
	defb 064h,037h,0e6h,041h	; 457e
; BAÑAR BOTEL
	defb 065h,035h,0ech,041h	; 4582
; BAÑAR BOTEL
	defb 065h,035h,0f4h,041h	; 4586
; BAÑAR BOTEL
	defb 065h,035h,0fch,041h	; 458a
; BAÑAR HACHA
	defb 065h,03bh,004h,042h	; 458e
; BAÑAR HACHA
	defb 065h,03bh,016h,042h	; 4592
; BAÑAR _
	defb 065h,0ffh,028h,042h	; 4596
; BAÑAR _
	defb 065h,0ffh,033h,042h	; 459a
; BAÑAR _
	defb 065h,0ffh,03eh,042h	; 459e
; BAÑAR _
	defb 065h,0ffh,046h,042h	; 45a2
; ABAND _
	defb 067h,0ffh,04ah,042h	; 45a6
; ABAND _
	defb 067h,0ffh,04eh,042h	; 45aa
; CRUZA _
	defb 068h,0ffh,050h,042h	; 45ae
; CRUZA _
	defb 068h,0ffh,05ah,042h	; 45b2
; CRUZA _
	defb 068h,0ffh,06ah,042h	; 45b6
; CRUZA _
	defb 068h,0ffh,070h,042h	; 45ba
; CRUZA _
	defb 068h,0ffh,076h,042h	; 45be
; CRUZA _
	defb 068h,0ffh,07ch,042h	; 45c2
; SACAR BATER
	defb 06bh,037h,082h,042h	; 45c6
; SACAR BATER
	defb 06bh,037h,08eh,042h	; 45ca
; SALTA _
	defb 066h,0ffh,099h,042h	; 45ce
; SALTA _
	defb 066h,0ffh,09fh,042h	; 45d2
; SALTA _
	defb 066h,0ffh,0a4h,042h	; 45d6
; D _
	defb 02fh,0ffh,0abh,042h	; 45da
; FEE FIE
	defb 05ch,05ch,0adh,042h	; 45de
; FEE FIE
	defb 05ch,05ch,0b6h,042h	; 45e2
; FEE FIE
	defb 05ch,05ch,0c3h,042h	; 45e6
; FEE FIE
	defb 05ch,05ch,0cbh,042h	; 45ea
; _ RECOL
	defb 0ffh,052h,0cfh,042h	; 45ee
; _ RECOL
	defb 0ffh,052h,0d7h,042h	; 45f2
; _ RECOL
	defb 0ffh,052h,0e0h,042h	; 45f6
; _ MáGIC
	defb 0ffh,053h,0e4h,042h	; 45fa
; _ MáGIC
	defb 0ffh,053h,0ech,042h	; 45fe
; _ MáGIC
	defb 0ffh,053h,0f4h,042h	; 4602
; _ MáGIC
	defb 0ffh,053h,0fch,042h	; 4606
; _ XYZZY
	defb 0ffh,04bh,000h,043h	; 460a
; _ XYZZY
	defb 0ffh,04bh,008h,043h	; 460e
; _ XYZZY
	defb 0ffh,04bh,011h,043h	; 4612
; _ PLOVE
	defb 0ffh,06eh,015h,043h	; 4616
; DECIR _
	defb 020h,0ffh,019h,043h	; 461a
; _ _
	defb 0ffh,0ffh,01dh,043h	; 461e
; _ _
	defb 0ffh,0ffh,025h,043h	; 4622
; _ _
	defb 0ffh,0ffh,02ch,043h	; 4626
; _ _
	defb 0ffh,0ffh,037h,043h	; 462a
; _ _
	defb 0ffh,0ffh,03dh,043h	; 462e
; fin del proceso 0
	defb 000h,000h	; 4632
; 1, _ _: AT 0; WINDOW 5; WINAT 0,5
	defb 000h,000h,04eh,005h,052h,000h,005h,0ffh	; 4634
; 1, _ _: AT 0; SET 115; LET 8,200; PROMPT 2; LET 53,64; ABILITY 7,255; NOTZERO 255; COPYFF 254,33; PROCESS 3; DESC
	defb 000h,000h,02fh,073h,033h,008h,0c8h,056h,002h,033h,035h,040h,05dh,007h,0ffh,00ch	; 463c
	defb 0ffh,03bh,0feh,021h,04bh,003h,013h,0ffh	; 464c
; 1, _ _: AT 0; WINDOW 0; SET 255; PICTURE 1
	defb 000h,000h,04eh,000h,02fh,0ffh,054h,001h,0ffh	; 4654
; 1, _ _: AT 0; WINDOW 5; PRINTAT 5,6; MES 0; PRINTAT 11,9; MES 107; PRINTAT 13,11; MES 61; PRINTAT 7,10; MES 106; PRINTAT 12,8; MES 2; PRINTAT 10,8;
; MES 6; PRINTAT 14,8; MES 77; PRINTAT 15,9; PRINTAT 17,5; MES 83; PRINTAT 9,11; MES 140; GOTO 1; INPUT 6,0; WINDOW 6; MODE 2; WINAT 21,0; DONE
	defb 000h,000h,04eh,005h,063h,005h,006h,04dh,000h,063h,00bh,009h,04dh,06bh,063h,00dh	; 465d
	defb 00bh,04dh,03dh,063h,007h,00ah,04dh,06ah,063h,00ch,008h,04dh,002h,063h,00ah,008h	; 466d
	defb 04dh,006h,063h,00eh,008h,04dh,04dh,063h,00fh,009h,063h,011h,005h,04dh,053h,063h	; 467d
	defb 009h,00bh,04dh,08ch,025h,001h,060h,006h,000h,04eh,006h,051h,002h,052h,015h,000h	; 468d
	defb 016h,0ffh	; 469d
; 1, _ _: AT 92; TURNS; END
	defb 000h,05ch,01bh,015h,0ffh	; 469f
; 1, _ _: AT 91; PROCESS 15; LT 150,4; GT 150,1; MES 136; PRINT 150; MESSAGE 131
	defb 000h,05bh,04bh,00fh,00fh,096h,004h,00eh,096h,001h,04dh,088h,035h,096h,026h,083h	; 46a4
	defb 0ffh	; 46b4
; 1, _ _: AT 91; EQ 150,1; MESSAGE 137
	defb 000h,05bh,00dh,096h,001h,026h,089h,0ffh	; 46b5
; 1, _ _: AT 3; ZERO 152; NOTZERO 151; WINDOW 0; PICTURE 107; WINDOW 1; MESSAGE 146; SET 152; ANYKEY; DESC
	defb 000h,003h,00bh,098h,00ch,097h,04eh,000h,054h,06bh,04eh,001h,026h,092h,02fh,098h	; 46bd
	defb 018h,013h,0ffh	; 46cd
; 1, _ _: PROCESS 18
	defb 04bh,012h,0ffh	; 46d0
; 1, _ _: AT 89; CLEAR 110
	defb 000h,059h,030h,06eh,0ffh	; 46d3
; 1, _ _: AT 3; ZERO 152; WINDOW 0; PICTURE 107; WINDOW 1; MES 147
	defb 000h,003h,00bh,098h,04eh,000h,054h,06bh,04eh,001h,04dh,093h,0ffh	; 46d8
; 1, _ _: AT 3; NOTZERO 152; WINDOW 0; PICTURE 106; WINDOW 1; MES 148
	defb 000h,003h,00ch,098h,04eh,000h,054h,06ah,04eh,001h,04dh,094h,0ffh	; 46e5
; 1, _ _: ATGT 2; NEWLINE; NOTAT 91; ZERO 0; LISTOBJ; ZERO 40; WINDOW 0; PICTURE 95; WINDOW 1
	defb 002h,002h,034h,001h,05bh,00bh,000h,03ch,00bh,028h,04eh,000h,054h,05fh,04eh,001h	; 46f2
	defb 0ffh	; 4702
; 1, _ _: NOTAT 91; ATGT 2; NOTZERO 0; PRESENT 0; LISTOBJ; ZERO 40; WINDOW 0; PICTURE 95; WINDOW 1
	defb 001h,05bh,002h,002h,00ch,000h,004h,000h,03ch,00bh,028h,04eh,000h,054h,05fh,04eh	; 4703
	defb 001h,0ffh	; 4713
; 1, _ _: NOTAT 91; ATGT 2; NOTZERO 0; ABSENT 0; WINDOW 0; CLS; WINDOW 1
	defb 001h,05bh,002h,002h,00ch,000h,005h,000h,04eh,000h,01dh,04eh,001h,0ffh	; 4715

; ----- proceso 1: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_1:
; _ _
	defb 0ffh,0ffh,034h,046h	; 4723
; _ _
	defb 0ffh,0ffh,03ch,046h	; 4727
; _ _
	defb 0ffh,0ffh,054h,046h	; 472b
; _ _
	defb 0ffh,0ffh,05dh,046h	; 472f
; _ _
	defb 0ffh,0ffh,09fh,046h	; 4733
; _ _
	defb 0ffh,0ffh,0a4h,046h	; 4737
; _ _
	defb 0ffh,0ffh,0b5h,046h	; 473b
; _ _
	defb 0ffh,0ffh,0bdh,046h	; 473f
; _ _
	defb 0ffh,0ffh,0d0h,046h	; 4743
; _ _
	defb 0ffh,0ffh,0d3h,046h	; 4747
; _ _
	defb 0ffh,0ffh,0d8h,046h	; 474b
; _ _
	defb 0ffh,0ffh,0e5h,046h	; 474f
; _ _
	defb 0ffh,0ffh,0f2h,046h	; 4753
; _ _
	defb 0ffh,0ffh,003h,047h	; 4757
; _ _
	defb 0ffh,0ffh,015h,047h	; 475b
; fin del proceso 1
	defb 000h,000h	; 475f
; 2, _ _: AT 2; WINDOW 7; CLS; SET 100; TIME 30,1; INPUT 0,4; WINDOW 1; WINAT 14,0
	defb 000h,002h,04eh,007h,01dh,02fh,064h,053h,01eh,001h,060h,000h,004h,04eh,001h,052h	; 4761
	defb 00eh,000h,0ffh	; 4771
; 2, _ _: AT 2; WINDOW 0; CLS; PICTURE 106; WINDOW 1; MESSAGE 150; ANYKEY; GOTO 3; DESC
	defb 000h,002h,04eh,000h,01dh,054h,06ah,04eh,001h,026h,096h,018h,025h,003h,013h,0ffh	; 4774
; 2, _ _: AT 1; PAUSE 100; CLS; MES 1; DONE
	defb 000h,001h,023h,064h,01dh,04dh,001h,016h,0ffh	; 4784
; 2, _ _: NOTZERO 0; ABSENT 0; ZERO 9; SET 9
	defb 00ch,000h,005h,000h,00bh,009h,02fh,009h,0ffh	; 478d
; 2, _ _: PRESENT 0; CLEAR 9
	defb 004h,000h,030h,009h,0ffh	; 4796
; 2, _ _: ZERO 0; CLEAR 9
	defb 00bh,000h,030h,009h,0ffh	; 479b
; 2, _ _: ISAT 0,252; NOTZERO 8; PLUS 8,1
	defb 037h,000h,0fch,00ch,008h,031h,008h,001h,0ffh	; 47a0
; 2, _ _: EQ 8,1; LET 8,2; PRESENT 0; SWAP 2,0; DESC
	defb 00dh,008h,001h,033h,008h,002h,004h,000h,02dh,002h,000h,013h,0ffh	; 47a9
; 2, _ _: LT 118,2; SET 7
	defb 00fh,076h,002h,02fh,007h,0ffh	; 47b6
; 2, _ _: EQ 7,250; PROCESS 8; MESSAGE 89; PROCESS 17; CLEAR 0; GOTO 92; ANYKEY; DESC
	defb 00dh,007h,0fah,04bh,008h,026h,059h,04bh,011h,030h,000h,025h,05ch,018h,013h,0ffh	; 47bc
; 2, _ _: PLUS 104,1; NOTAT 38; LT 104,9; CLEAR 104
	defb 031h,068h,001h,001h,026h,00fh,068h,009h,030h,068h,0ffh	; 47cc
; 2, _ _: EQ 104,9; MESSAGE 8
	defb 00dh,068h,009h,026h,008h,0ffh	; 47d7
; 2, _ _: EQ 104,16; MESSAGE 9; CLEAR 0; GOTO 92; ANYKEY; DESC
	defb 00dh,068h,010h,026h,009h,030h,000h,025h,05ch,018h,013h,0ffh	; 47dd
; 2, _ _: PRESENT 0; EQ 8,60; MESSAGE 74; MINUS 8,1
	defb 004h,000h,00dh,008h,03ch,026h,04ah,032h,008h,001h,0ffh	; 47e9
; 2, _ _: PRESENT 0; NOTZERO 8; LT 8,50; MESSAGE 75
	defb 004h,000h,00ch,008h,00fh,008h,032h,026h,04bh,0ffh	; 47f4
; 2, _ _: LT 9,250; NOTZERO 9; MESSAGE 76; ANYKEY; CLEAR 0; GOTO 92; DESC
	defb 00fh,009h,0fah,00ch,009h,026h,04ch,018h,030h,000h,025h,05ch,013h,0ffh	; 47fe
; 2, _ _: AT 54; ZERO 107; LET 107,4
	defb 000h,036h,00bh,06bh,033h,06bh,004h,0ffh	; 480c
; 2, _ _: AT 54; LT 107,255; GT 107,1; MINUS 107,1
	defb 000h,036h,00fh,06bh,0ffh,00eh,06bh,001h,032h,06bh,001h,0ffh	; 4814
; 2, _ _: PROCESS 19
	defb 04bh,013h,0ffh	; 4820
; 2, _ _: LT 118,2; LT 120,5; CHANCE 9; ATGT 43; ATLT 68; NOTAT 47; NOTAT 52; NOTAT 53; NOTAT 54; NOTAT 55; NOTAT 56; NOTAT 58; NOTAT 59; NOTAT 91;
; MESSAGE 85; PLUS 118,1; ANYKEY; MESSAGE 22; ANYKEY; NEWTEXT; EQ 118,1; PROCESS 8; PROCESS 17; MESSAGE 109; MESSAGE 87; PLACE 14,255; ANYKEY;
; DESC
	defb 00fh,076h,002h,00fh,078h,005h,00ah,009h,002h,02bh,003h,044h,001h,02fh,001h,034h	; 4823
	defb 001h,035h,001h,036h,001h,037h,001h,038h,001h,03ah,001h,03bh,001h,05bh,026h,055h	; 4833
	defb 031h,076h,001h,018h,026h,016h,018h,05ch,00dh,076h,001h,04bh,008h,04bh,011h,026h	; 4843
	defb 06dh,026h,057h,02eh,00eh,0ffh,018h,013h,0ffh	; 4853
; 2, _ _: NOTAT 3; NOTAT 38; NOTAT 91; NOTAT 89; NOTAT 54; NOTAT 19; PROCESS 16
	defb 001h,003h,001h,026h,001h,05bh,001h,059h,001h,036h,001h,013h,04bh,010h,0ffh	; 485c
; 2, _ _: AT 91; ZERO 151; CLEAR 121; DOALL 91; WHATO; GT 51,15; PLUS 121,1; EQ 121,14; PAUSE 100; CLS; WINDOW 5; PRINTAT 10,0; MESSAGE 48; ANYKEY;
; CLS; PRINTAT 8,0; MESSAGE 93; ANYKEY; CLS; LET 151,11; DESC
	defb 000h,05bh,00bh,097h,030h,079h,055h,05bh,064h,00eh,033h,00fh,031h,079h,001h,00dh	; 486b
	defb 079h,00eh,023h,064h,01dh,04eh,005h,063h,00ah,000h,026h,030h,018h,01dh,063h,008h	; 487b
	defb 000h,026h,05dh,018h,01dh,033h,097h,00bh,013h,0ffh	; 488b
; 2, _ _: NOTZERO 151; MINUS 151,1; ZERO 151; CLS; MESSAGE 51; ANYKEY; CLS; CLEAR 0; GOTO 92; DESC
	defb 00ch,097h,032h,097h,001h,00bh,097h,01dh,026h,033h,018h,01dh,030h,000h,025h,05ch	; 4895
	defb 013h,0ffh	; 48a5

; ----- proceso 2: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_2:
; _ _
	defb 0ffh,0ffh,061h,047h	; 48a7
; _ _
	defb 0ffh,0ffh,074h,047h	; 48ab
; _ _
	defb 0ffh,0ffh,084h,047h	; 48af
; _ _
	defb 0ffh,0ffh,08dh,047h	; 48b3
; _ _
	defb 0ffh,0ffh,096h,047h	; 48b7
; _ _
	defb 0ffh,0ffh,09bh,047h	; 48bb
; _ _
	defb 0ffh,0ffh,0a0h,047h	; 48bf
; _ _
	defb 0ffh,0ffh,0a9h,047h	; 48c3
; _ _
	defb 0ffh,0ffh,0b6h,047h	; 48c7
; _ _
	defb 0ffh,0ffh,0bch,047h	; 48cb
; _ _
	defb 0ffh,0ffh,0cch,047h	; 48cf
; _ _
	defb 0ffh,0ffh,0d7h,047h	; 48d3
; _ _
	defb 0ffh,0ffh,0ddh,047h	; 48d7
; _ _
	defb 0ffh,0ffh,0e9h,047h	; 48db
; _ _
	defb 0ffh,0ffh,0f4h,047h	; 48df
; _ _
	defb 0ffh,0ffh,0feh,047h	; 48e3
; _ _
	defb 0ffh,0ffh,00ch,048h	; 48e7
; _ _
	defb 0ffh,0ffh,014h,048h	; 48eb
; _ _
	defb 0ffh,0ffh,020h,048h	; 48ef
; _ _
	defb 0ffh,0ffh,023h,048h	; 48f3
; _ _
	defb 0ffh,0ffh,05ch,048h	; 48f7
; _ _
	defb 0ffh,0ffh,06bh,048h	; 48fb
; _ _
	defb 0ffh,0ffh,095h,048h	; 48ff
; fin del proceso 2
	defb 000h,000h	; 4903
; 3, _ _: COPYFF 33,254
	defb 03bh,021h,0feh,0ffh	; 4905
; 3, BATRA _: PLACE 2,254; PLACE 5,254; GOTO 2; DONE
	defb 02eh,002h,0feh,02eh,005h,0feh,025h,002h,016h,0ffh	; 4909
; 3, WHALK _: PLACE 2,254; PLACE 4,254; GOTO 2; DONE
	defb 02eh,002h,0feh,02eh,004h,0feh,025h,002h,016h,0ffh	; 4913
; 3, TIMAC _: PLACE 0,254; PLACE 5,254; GOTO 2; DONE
	defb 02eh,000h,0feh,02eh,005h,0feh,025h,002h,016h,0ffh	; 491d
; 3, GUáCH _: PLACE 0,254; PLACE 4,254; GOTO 2; DONE
	defb 02eh,000h,0feh,02eh,004h,0feh,025h,002h,016h,0ffh	; 4927
; 3, _ _: CLEAR 254
	defb 030h,0feh,0ffh	; 4931
; 3, CABRO _: MES 14; DONE
	defb 04dh,00eh,016h,0ffh	; 4934
; 3, ABAND _: CLS; CLEAR 255; END
	defb 01dh,030h,0ffh,015h,0ffh	; 4938
; 3, AYUDA _: MES 105; DONE
	defb 04dh,069h,016h,0ffh	; 493d
; 3, NO _: MES 25; DONE
	defb 04dh,019h,016h,0ffh	; 4941
; 3, _ _: MESSAGE 64
	defb 026h,040h,0ffh	; 4945

; ----- proceso 3: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_3:
; _ _
	defb 0ffh,0ffh,005h,049h	; 4948
; BATRA _
	defb 029h,0ffh,009h,049h	; 494c
; WHALK _
	defb 02ah,0ffh,013h,049h	; 4950
; TIMAC _
	defb 02bh,0ffh,01dh,049h	; 4954
; GUáCH _
	defb 02ch,0ffh,027h,049h	; 4958
; _ _
	defb 0ffh,0ffh,031h,049h	; 495c
; CABRO _
	defb 060h,0ffh,034h,049h	; 4960
; ABAND _
	defb 067h,0ffh,038h,049h	; 4964
; AYUDA _
	defb 00fh,0ffh,03dh,049h	; 4968
; NO _
	defb 006h,0ffh,041h,049h	; 496c
; _ _
	defb 0ffh,0ffh,045h,049h	; 4970
; fin del proceso 3
	defb 000h,000h	; 4974
; 4, PALPA PARED: AT 40; MESSAGE 100; DONE
	defb 000h,028h,026h,064h,016h,0ffh	; 4976
; 4, _ _: NOTZERO 0; ABSENT 0; MESSAGE 99; DONE
	defb 00ch,000h,005h,000h,026h,063h,016h,0ffh	; 497c
; 4, _ BROTE: AT 64; MESSAGE 24; DONE
	defb 000h,040h,026h,018h,016h,0ffh	; 4984
; 4, _ ESPEJ: AT 55; MESSAGE 139; DONE
	defb 000h,037h,026h,08bh,016h,0ffh	; 498a
; 4, _ ALMEJ: AT 49; MESSAGE 157; DONE
	defb 000h,031h,026h,09dh,016h,0ffh	; 4990
; 4, _ LLAVE: CARRIED 6; MESSAGE 158; DONE
	defb 008h,006h,026h,09eh,016h,0ffh	; 4996
; 4, _ CACA: AT 54; MESSAGE 159; DONE
	defb 000h,036h,026h,09fh,016h,0ffh	; 499c
; 4, _ PUENT: ATGT 73; ATLT 76; MESSAGE 153; DONE
	defb 002h,049h,003h,04ch,026h,099h,016h,0ffh	; 49a2
; 4, _ PUENT: AT 11; MESSAGE 154; DONE
	defb 000h,00bh,026h,09ah,016h,0ffh	; 49aa
; 4, _ HACHA: AT 78; MESSAGE 155; DONE
	defb 000h,04eh,026h,09bh,016h,0ffh	; 49b0
; 4, _ TORTI: PRESENT 3; MESSAGE 156; DONE
	defb 004h,003h,026h,09ch,016h,0ffh	; 49b6
; 4, _ LáMPA: NOTZERO 115; LET 34,55
	defb 00ch,073h,033h,022h,037h,0ffh	; 49bc
; 4, _ BATER: NOTZERO 115; ABSENT 0; ABSENT 2; SYSMESS 28; DONE
	defb 00ch,073h,005h,000h,005h,002h,036h,01ch,016h,0ffh	; 49c2
; 4, _ BATER: ZERO 115; ABSENT 7; SYSMESS 28; DONE
	defb 00bh,073h,005h,007h,036h,01ch,016h,0ffh	; 49cc
; 4, _ BATER: MES 98; NOTZERO 8; PRINT 8; NEWLINE; DONE
	defb 04dh,062h,00ch,008h,035h,008h,034h,016h,0ffh	; 49d4
; 4, _ BATER: MESSAGE 102; DONE
	defb 026h,066h,016h,0ffh	; 49dd
; 4, _ BARRO: AT 3; MESSAGE 17; DONE
	defb 000h,003h,026h,011h,016h,0ffh	; 49e1
; 4, _ BARRO: AT 88; ZERO 113; MESSAGE 17; DONE
	defb 000h,058h,00bh,071h,026h,011h,016h,0ffh	; 49e7
; 4, _ BARRO: PRESENT 8; MESSAGE 141; DONE
	defb 004h,008h,026h,08dh,016h,0ffh	; 49ef
; 4, _ BARRO: CARRIED 10; MESSAGE 94; DONE
	defb 008h,00ah,026h,05eh,016h,0ffh	; 49f5
; 4, _ PáJAR: CARRIED 10; MESSAGE 94; DONE
	defb 008h,00ah,026h,05eh,016h,0ffh	; 49fb
; 4, _ PáJAR: AT 7; MESSAGE 142; DONE
	defb 000h,007h,026h,08eh,016h,0ffh	; 4a01
; 4, _ CARTE: AT 9; MESSAGE 34; DONE
	defb 000h,009h,026h,022h,016h,0ffh	; 4a07
; 4, _ CARTE: AT 5; MESSAGE 92; DONE
	defb 000h,005h,026h,05ch,016h,0ffh	; 4a0d
; 4, _ CARTE: AT 40; MESSAGE 108; DONE
	defb 000h,028h,026h,06ch,016h,0ffh	; 4a13
; 4, _ CARTE: AT 77; MESSAGE 149; DONE
	defb 000h,04dh,026h,095h,016h,0ffh	; 4a19
; 4, _ SERPI: AT 38; LT 104,9; MESSAGE 116; DONE
	defb 000h,026h,00fh,068h,009h,026h,074h,016h,0ffh	; 4a1f
; 4, _ FISUR: ATGT 9; ATLT 12; MESSAGE 144; DONE
	defb 002h,009h,003h,00ch,026h,090h,016h,0ffh	; 4a28
; 4, _ _: WHATO
	defb 064h,0ffh	; 4a30
; 4, _ _: LT 51,255; GT 51,15; PRESENT @51; MESSAGE 151; DONE
	defb 00fh,033h,0ffh,00eh,033h,00fh,084h,033h,026h,097h,016h,0ffh	; 4a32
; 4, _ _: LT 51,16; PRESENT @51; MESSAGE 152; DONE
	defb 00fh,033h,010h,084h,033h,026h,098h,016h,0ffh	; 4a3e
; 4, _ PARED: AT 5; MESSAGE 100; DONE
	defb 000h,005h,026h,064h,016h,0ffh	; 4a47
; 4, _ PARED: AT 40; MESSAGE 100; DONE
	defb 000h,028h,026h,064h,016h,0ffh	; 4a4d
; 4, _ _: MESSAGE 55; DONE
	defb 026h,037h,016h,0ffh	; 4a53

; ----- proceso 4: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_4:
; PALPA PARED
	defb 074h,075h,076h,049h	; 4a57
; _ _
	defb 0ffh,0ffh,07ch,049h	; 4a5b
; _ BROTE
	defb 0ffh,05ah,084h,049h	; 4a5f
; _ ESPEJ
	defb 0ffh,078h,08ah,049h	; 4a63
; _ ALMEJ
	defb 0ffh,055h,090h,049h	; 4a67
; _ LLAVE
	defb 0ffh,036h,096h,049h	; 4a6b
; _ CACA
	defb 0ffh,077h,09ch,049h	; 4a6f
; _ PUENT
	defb 0ffh,069h,0a2h,049h	; 4a73
; _ PUENT
	defb 0ffh,069h,0aah,049h	; 4a77
; _ HACHA
	defb 0ffh,03bh,0b0h,049h	; 4a7b
; _ TORTI
	defb 0ffh,034h,0b6h,049h	; 4a7f
; _ LáMPA
	defb 0ffh,032h,0bch,049h	; 4a83
; _ BATER
	defb 0ffh,037h,0c2h,049h	; 4a87
; _ BATER
	defb 0ffh,037h,0cch,049h	; 4a8b
; _ BATER
	defb 0ffh,037h,0d4h,049h	; 4a8f
; _ BATER
	defb 0ffh,037h,0ddh,049h	; 4a93
; _ BARRO
	defb 0ffh,038h,0e1h,049h	; 4a97
; _ BARRO
	defb 0ffh,038h,0e7h,049h	; 4a9b
; _ BARRO
	defb 0ffh,038h,0efh,049h	; 4a9f
; _ BARRO
	defb 0ffh,038h,0f5h,049h	; 4aa3
; _ PáJAR
	defb 0ffh,04ch,0fbh,049h	; 4aa7
; _ PáJAR
	defb 0ffh,04ch,001h,04ah	; 4aab
; _ CARTE
	defb 0ffh,04dh,007h,04ah	; 4aaf
; _ CARTE
	defb 0ffh,04dh,00dh,04ah	; 4ab3
; _ CARTE
	defb 0ffh,04dh,013h,04ah	; 4ab7
; _ CARTE
	defb 0ffh,04dh,019h,04ah	; 4abb
; _ SERPI
	defb 0ffh,06fh,01fh,04ah	; 4abf
; _ FISUR
	defb 0ffh,073h,028h,04ah	; 4ac3
; _ _
	defb 0ffh,0ffh,030h,04ah	; 4ac7
; _ _
	defb 0ffh,0ffh,032h,04ah	; 4acb
; _ _
	defb 0ffh,0ffh,03eh,04ah	; 4acf
; _ PARED
	defb 0ffh,075h,047h,04ah	; 4ad3
; _ PARED
	defb 0ffh,075h,04dh,04ah	; 4ad7
; _ _
	defb 0ffh,0ffh,053h,04ah	; 4adb
; fin del proceso 4
	defb 000h,000h	; 4adf
; 5, _ _: ATGT 13; ATLT 26; MESSAGE 103; DONE
	defb 002h,00dh,003h,01ah,026h,067h,016h,0ffh	; 4ae1
; 5, _ _: AT 73; MESSAGE 110; DONE
	defb 000h,049h,026h,06eh,016h,0ffh	; 4ae9
; 5, _ _: AT 5; MESSAGE 110; DONE
	defb 000h,005h,026h,06eh,016h,0ffh	; 4aef
; 5, _ _: AT 40; MESSAGE 161; DONE
	defb 000h,028h,026h,0a1h,016h,0ffh	; 4af5
; 5, _ _: AT 10; MESSAGE 110; DONE
	defb 000h,00ah,026h,06eh,016h,0ffh	; 4afb
; 5, _ _: NOTCARR 0; MESSAGE 35; DONE
	defb 009h,000h,026h,023h,016h,0ffh	; 4b01
; 5, _ _: AT 9; MESSAGE 5; DONE
	defb 000h,009h,026h,005h,016h,0ffh	; 4b07
; 5, _ _: MESSAGE 25; DONE
	defb 026h,019h,016h,0ffh	; 4b0d

; ----- proceso 5: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_5:
; _ _
	defb 0ffh,0ffh,0e1h,04ah	; 4b11
; _ _
	defb 0ffh,0ffh,0e9h,04ah	; 4b15
; _ _
	defb 0ffh,0ffh,0efh,04ah	; 4b19
; _ _
	defb 0ffh,0ffh,0f5h,04ah	; 4b1d
; _ _
	defb 0ffh,0ffh,0fbh,04ah	; 4b21
; _ _
	defb 0ffh,0ffh,001h,04bh	; 4b25
; _ _
	defb 0ffh,0ffh,007h,04bh	; 4b29
; _ _
	defb 0ffh,0ffh,00dh,04bh	; 4b2d
; fin del proceso 5
	defb 000h,000h	; 4b31
; 6, I _: NOTZERO 0; ABSENT 0; MESSAGE 99; DONE
	defb 00ch,000h,005h,000h,026h,063h,016h,0ffh	; 4b33
; 6, I _: NOTZERO 1; SYSMESS 9; LISTAT 254; DONE
	defb 00ch,001h,036h,009h,04ah,0feh,016h,0ffh	; 4b3b
; 6, I _: SYSMESS 11
	defb 036h,00bh,0ffh	; 4b43

; ----- proceso 6: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_6:
; I _
	defb 00eh,0ffh,033h,04bh	; 4b46
; I _
	defb 00eh,0ffh,03bh,04bh	; 4b4a
; I _
	defb 00eh,0ffh,043h,04bh	; 4b4e
; fin del proceso 6
	defb 000h,000h	; 4b52
; 7, _ _: WINDOW 7; CLS; WINDOW 2; PICTURE 82; ANYKEY; WINDOW 6; MODE 2; WINAT 15,16; WINSIZE 6,15; CLS; MES 96; ANYKEY; WINDOW 7; CLS; GOTO 92; CLEAR
; 0; DESC
	defb 04eh,007h,01dh,04eh,002h,054h,052h,018h,04eh,006h,051h,002h,052h,00fh,010h,06bh	; 4b54
	defb 006h,00fh,01dh,04dh,060h,018h,04eh,007h,01dh,025h,05ch,030h,000h,013h,0ffh	; 4b64

; ----- proceso 7: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_7:
; _ _
	defb 0ffh,0ffh,054h,04bh	; 4b73
; fin del proceso 7
	defb 000h,000h	; 4b77
; 8, _ _: WINDOW 7; CLS; SET 7; WINDOW 2; PICTURE 43; WINDOW 6; WINAT 21,5; WINSIZE 4,20; MES 86; ANYKEY; WINDOW 7; CLS; WINDOW 1; CLS
	defb 04eh,007h,01dh,02fh,007h,04eh,002h,054h,02bh,04eh,006h,052h,015h,005h,06bh,004h	; 4b79
	defb 014h,04dh,056h,018h,04eh,007h,01dh,04eh,001h,01dh,0ffh	; 4b89

; ----- proceso 8: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_8:
; _ _
	defb 0ffh,0ffh,079h,04bh	; 4b94
; fin del proceso 8
	defb 000h,000h	; 4b98
; 9, _ _: MESSAGE 111; ANYKEY; GOTO 92; CLEAR 0; DESC
	defb 026h,06fh,018h,025h,05ch,030h,000h,013h,0ffh	; 4b9a

; ----- proceso 9: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_9:
; _ _
	defb 0ffh,0ffh,09ah,04bh	; 4ba3
; fin del proceso 9
	defb 000h,000h	; 4ba7
; 10, _ _: CLEAR 201; LET 200,117; PROCESS 13; PROCESS 11; GT 201,1; MES 133
	defb 030h,0c9h,033h,0c8h,075h,04bh,00dh,04bh,00bh,00eh,0c9h,001h,04dh,085h,0ffh	; 4ba9
; 10, _ _: EQ 201,1; MES 134
	defb 00dh,0c9h,001h,04dh,086h,0ffh	; 4bb8
; 10, _ _: MES @200; MESSAGE 131
	defb 0cdh,0c8h,026h,083h,0ffh	; 4bbe

; ----- proceso 10: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_10:
; _ _
	defb 0ffh,0ffh,0a9h,04bh	; 4bc3
; _ _
	defb 0ffh,0ffh,0b8h,04bh	; 4bc7
; _ _
	defb 0ffh,0ffh,0beh,04bh	; 4bcb
; fin del proceso 10
	defb 000h,000h	; 4bcf
; 11, _ _: COPYFF 38,202; MOVE 202; PROCESS 12
	defb 03bh,026h,0cah,06ah,0cah,04bh,00ch,0ffh	; 4bd1
; 11, _ _: PLUS 33,1; LT 33,13; REDO
	defb 031h,021h,001h,00fh,021h,00dh,06ch,0ffh	; 4bd9

; ----- proceso 11: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_11:
; _ _
	defb 0ffh,0ffh,0d1h,04bh	; 4be1
; _ _
	defb 0ffh,0ffh,0d9h,04bh	; 4be5
; fin del proceso 11
	defb 000h,000h	; 4be9
; 12, _ _: EQ 201,1; MES 130
	defb 00dh,0c9h,001h,04dh,082h,0ffh	; 4beb
; 12, _ _: GT 201,1; MES 132
	defb 00eh,0c9h,001h,04dh,084h,0ffh	; 4bf1
; 12, _ _: NOTZERO 201; MES @200
	defb 00ch,0c9h,0cdh,0c8h,0ffh	; 4bf7
; 12, _ _: COPYFF 33,200; PLUS 200,116; PLUS 201,1
	defb 03bh,021h,0c8h,031h,0c8h,074h,031h,0c9h,001h,0ffh	; 4bfc

; ----- proceso 12: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_12:
; _ _
	defb 0ffh,0ffh,0ebh,04bh	; 4c06
; _ _
	defb 0ffh,0ffh,0f1h,04bh	; 4c0a
; _ _
	defb 0ffh,0ffh,0f7h,04bh	; 4c0e
; _ _
	defb 0ffh,0ffh,0fch,04bh	; 4c12
; fin del proceso 12
	defb 000h,000h	; 4c16
; 13, _ _: LET 33,13; COPYFF 38,202; MOVE 202; PROCESS 12
	defb 033h,021h,00dh,03bh,026h,0cah,06ah,0cah,04bh,00ch,0ffh	; 4c18
; 13, _ _: LET 33,2
	defb 033h,021h,002h,0ffh	; 4c23

; ----- proceso 13: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_13:
; _ _
	defb 0ffh,0ffh,018h,04ch	; 4c27
; _ _
	defb 0ffh,0ffh,023h,04ch	; 4c2b
; fin del proceso 13
	defb 000h,000h	; 4c2f
DATA_proceso_14:
; fin del proceso 14
	defb 000h,000h	; 4c31
; 15, _ _: WINDOW 7; CLS; WINDOW 4; WINSIZE 24,127; PRINTAT 0,7
	defb 04eh,007h,01dh,04eh,004h,06bh,018h,07fh,063h,000h,007h,0ffh	; 4c33
; 15, _ _: MESSAGE 135; LET 150,14; DOALL 255; WHATO; GT 51,15; MESSAGE 63; MINUS 150,1
	defb 026h,087h,033h,096h,00eh,055h,0ffh,064h,00eh,033h,00fh,026h,03fh,032h,096h,001h	; 4c3f
	defb 0ffh	; 4c4f
; 15, _ _: LT 51,16; SYSMESS 10; NEWLINE
	defb 00fh,033h,010h,036h,00ah,034h,0ffh	; 4c50

; ----- proceso 15: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_15:
; _ _
	defb 0ffh,0ffh,033h,04ch	; 4c57
; _ _
	defb 0ffh,0ffh,03fh,04ch	; 4c5b
; _ _
	defb 0ffh,0ffh,050h,04ch	; 4c5f
; fin del proceso 15
	defb 000h,000h	; 4c63
; 16, _ _: ISNOTAT 29,19; DONE
	defb 058h,01dh,013h,016h,0ffh	; 4c65
; 16, _ _: WHATO; LT 51,16; COPYFF 46,34; WHATO; LT 51,16; DONE
	defb 064h,00fh,033h,010h,03bh,02eh,022h,064h,00fh,033h,010h,016h,0ffh	; 4c6a
; 16, _ _: NOTEQ 54,254; NOTSAME 54,38; DONE
	defb 04fh,036h,0feh,050h,036h,026h,016h,0ffh	; 4c77
; 16, _ _: CHANCE 80; DONE
	defb 00ah,050h,016h,0ffh	; 4c7f
; 16, _ _: PUTO 19
	defb 066h,013h,0ffh	; 4c83
; 16, _ _: MESSAGE 97; ANYKEY; MESSAGE 87
	defb 026h,061h,018h,026h,057h,0ffh	; 4c86

; ----- proceso 16: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_16:
; _ _
	defb 0ffh,0ffh,065h,04ch	; 4c8c
; _ _
	defb 0ffh,0ffh,06ah,04ch	; 4c90
; _ _
	defb 0ffh,0ffh,077h,04ch	; 4c94
; _ _
	defb 0ffh,0ffh,07fh,04ch	; 4c98
; _ _
	defb 0ffh,0ffh,083h,04ch	; 4c9c
; _ _
	defb 0ffh,0ffh,086h,04ch	; 4ca0
; fin del proceso 16
	defb 000h,000h	; 4ca4
; 17, _ _: NOTZERO 0; ABSENT 0; DONE
	defb 00ch,000h,005h,000h,016h,0ffh	; 4ca6
; 17, _ _: WINDOW 0; PICTURE @38; ZERO 40; PICTURE 95
	defb 04eh,000h,0d4h,026h,00bh,028h,054h,05fh,0ffh	; 4cac
; 17, _ _: WINDOW 1
	defb 04eh,001h,0ffh	; 4cb5

; ----- proceso 17: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_17:
; _ _
	defb 0ffh,0ffh,0a6h,04ch	; 4cb8
; _ _
	defb 0ffh,0ffh,0ach,04ch	; 4cbc
; _ _
	defb 0ffh,0ffh,0b5h,04ch	; 4cc0
; fin del proceso 17
	defb 000h,000h	; 4cc4
; 18, _ _: NOTZERO 0; ABSENT 0; DONE
	defb 00ch,000h,005h,000h,016h,0ffh	; 4cc6
; 18, _ _: AT 54; LT 107,255; WINDOW 7; CLS; WINDOW 2; PICTURE 82; ANYKEY; WINDOW 7; CLS
	defb 000h,036h,00fh,06bh,0ffh,04eh,007h,01dh,04eh,002h,054h,052h,018h,04eh,007h,01dh	; 4ccc
	defb 0ffh	; 4cdc
; 18, _ _: AT 54; WINDOW 0; PICTURE 95; WINDOW 1
	defb 000h,036h,04eh,000h,054h,05fh,04eh,001h,0ffh	; 4cdd
; 18, _ _: AT 54; MES 18; LT 107,255; MES 19
	defb 000h,036h,04dh,012h,00fh,06bh,0ffh,04dh,013h,0ffh	; 4ce6
; 18, _ _: ATGT 73; ATLT 76; ZERO 110; MES 36
	defb 002h,049h,003h,04ch,00bh,06eh,04dh,024h,0ffh	; 4cf0
; 18, _ _: AT 38; LT 104,9; MES 7
	defb 000h,026h,00fh,068h,009h,04dh,007h,0ffh	; 4cf9
; 18, _ _: AT 7; ZERO 122; MES 95
	defb 000h,007h,00bh,07ah,04dh,05fh,0ffh	; 4d01
; 18, _ _: AT 78; ZERO 114; MES 58
	defb 000h,04eh,00bh,072h,04dh,03ah,0ffh	; 4d08
; 18, _ _: AT 78; EQ 114,1; MES 59
	defb 000h,04eh,00dh,072h,001h,04dh,03bh,0ffh	; 4d0f
; 18, _ _: AT 78; GT 114,1; MES 60
	defb 000h,04eh,00eh,072h,001h,04dh,03ch,0ffh	; 4d17
; 18, _ _: ATGT 19; ATLT 25; MES 65; AT 20; MES 66; MES 78; MES 79; MES 80
	defb 002h,013h,003h,019h,04dh,041h,000h,014h,04dh,042h,04dh,04eh,04dh,04fh,04dh,050h	; 4d1f
	defb 0ffh	; 4d2f
; 18, _ _: AT 21; MES 81; MES 66; MES 79; MES 78
	defb 000h,015h,04dh,051h,04dh,042h,04dh,04fh,04dh,04eh,0ffh	; 4d30
; 18, _ _: AT 22; MES 66; MES 80; MES 79; MES 78
	defb 000h,016h,04dh,042h,04dh,050h,04dh,04fh,04dh,04eh,0ffh	; 4d3b
; 18, _ _: AT 23; MES 81; MES 66; MES 78; MES 79
	defb 000h,017h,04dh,051h,04dh,042h,04dh,04eh,04dh,04fh,0ffh	; 4d46
; 18, _ _: AT 24; MES 66; MES 79; MES 78; MES 80
	defb 000h,018h,04dh,042h,04dh,04fh,04dh,04eh,04dh,050h,0ffh	; 4d51
; 18, _ _: ATGT 19; ATLT 25; SYSMESS 4
	defb 002h,013h,003h,019h,036h,004h,0ffh	; 4d5c
; 18, _ _: AT 64; ZERO 109; MES 26
	defb 000h,040h,00bh,06dh,04dh,01ah,0ffh	; 4d63
; 18, _ _: AT 64; EQ 109,1; MES 27
	defb 000h,040h,00dh,06dh,001h,04dh,01bh,0ffh	; 4d6a
; 18, _ _: AT 64; GT 109,1; MES 28
	defb 000h,040h,00eh,06dh,001h,04dh,01ch,0ffh	; 4d72
; 18, _ _: AT 89; ZERO 111; MES 52
	defb 000h,059h,00bh,06fh,04dh,034h,0ffh	; 4d7a
; 18, _ _: AT 89; EQ 111,2; MES 47
	defb 000h,059h,00dh,06fh,002h,04dh,02fh,0ffh	; 4d81
; 18, _ _: EQ 111,255; MES 104
	defb 00dh,06fh,0ffh,04dh,068h,0ffh	; 4d89
; 18, _ _: ATGT 13; ATLT 20; MES 65; AT 14; MES 66; MES 69; MES 67; MES 68
	defb 002h,00dh,003h,014h,04dh,041h,000h,00eh,04dh,042h,04dh,045h,04dh,043h,04dh,044h	; 4d8f
	defb 0ffh	; 4d9f
; 18, _ _: AT 15; MES 70; MES 66; MES 67; MES 68
	defb 000h,00fh,04dh,046h,04dh,042h,04dh,043h,04dh,044h,0ffh	; 4da0
; 18, _ _: AT 16; MES 71; MES 66; MES 67; MES 69; SYSMESS 4; MES 72
	defb 000h,010h,04dh,047h,04dh,042h,04dh,043h,04dh,045h,036h,004h,04dh,048h,0ffh	; 4dab
; 18, _ _: AT 17; MES 70; MES 66; MES 68; MES 67
	defb 000h,011h,04dh,046h,04dh,042h,04dh,044h,04dh,043h,0ffh	; 4dba
; 18, _ _: AT 18; MES 66; MES 67; MES 69; MES 68
	defb 000h,012h,04dh,042h,04dh,043h,04dh,045h,04dh,044h,0ffh	; 4dc5
; 18, _ _: AT 19; MES 71; MES 66; MES 69; MES 67; SYSMESS 4; MES 73
	defb 000h,013h,04dh,047h,04dh,042h,04dh,045h,04dh,043h,036h,004h,04dh,049h,0ffh	; 4dd0
; 18, _ _: ATGT 13; ATLT 20; SYSMESS 4
	defb 002h,00dh,003h,014h,036h,004h,0ffh	; 4ddf
; 18, _ _: ATGT 9; ATLT 12; MES 160; ZERO 160; MES 120; MES 131; DONE
	defb 002h,009h,003h,00ch,04dh,0a0h,00bh,0a0h,04dh,078h,04dh,083h,016h,0ffh	; 4de6
; 18, _ _: ATGT 9; ATLT 12; MES 119; MES 131
	defb 002h,009h,003h,00ch,04dh,077h,04dh,083h,0ffh	; 4df4

; ----- proceso 18: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_18:
; _ _
	defb 0ffh,0ffh,0c6h,04ch	; 4dfd
; _ _
	defb 0ffh,0ffh,0cch,04ch	; 4e01
; _ _
	defb 0ffh,0ffh,0ddh,04ch	; 4e05
; _ _
	defb 0ffh,0ffh,0e6h,04ch	; 4e09
; _ _
	defb 0ffh,0ffh,0f0h,04ch	; 4e0d
; _ _
	defb 0ffh,0ffh,0f9h,04ch	; 4e11
; _ _
	defb 0ffh,0ffh,001h,04dh	; 4e15
; _ _
	defb 0ffh,0ffh,008h,04dh	; 4e19
; _ _
	defb 0ffh,0ffh,00fh,04dh	; 4e1d
; _ _
	defb 0ffh,0ffh,017h,04dh	; 4e21
; _ _
	defb 0ffh,0ffh,01fh,04dh	; 4e25
; _ _
	defb 0ffh,0ffh,030h,04dh	; 4e29
; _ _
	defb 0ffh,0ffh,03bh,04dh	; 4e2d
; _ _
	defb 0ffh,0ffh,046h,04dh	; 4e31
; _ _
	defb 0ffh,0ffh,051h,04dh	; 4e35
; _ _
	defb 0ffh,0ffh,05ch,04dh	; 4e39
; _ _
	defb 0ffh,0ffh,063h,04dh	; 4e3d
; _ _
	defb 0ffh,0ffh,06ah,04dh	; 4e41
; _ _
	defb 0ffh,0ffh,072h,04dh	; 4e45
; _ _
	defb 0ffh,0ffh,07ah,04dh	; 4e49
; _ _
	defb 0ffh,0ffh,081h,04dh	; 4e4d
; _ _
	defb 0ffh,0ffh,089h,04dh	; 4e51
; _ _
	defb 0ffh,0ffh,08fh,04dh	; 4e55
; _ _
	defb 0ffh,0ffh,0a0h,04dh	; 4e59
; _ _
	defb 0ffh,0ffh,0abh,04dh	; 4e5d
; _ _
	defb 0ffh,0ffh,0bah,04dh	; 4e61
; _ _
	defb 0ffh,0ffh,0c5h,04dh	; 4e65
; _ _
	defb 0ffh,0ffh,0d0h,04dh	; 4e69
; _ _
	defb 0ffh,0ffh,0dfh,04dh	; 4e6d
; _ _
	defb 0ffh,0ffh,0e6h,04dh	; 4e71
; _ _
	defb 0ffh,0ffh,0f4h,04dh	; 4e75
; fin del proceso 18
	defb 000h,000h	; 4e79
; 19, _ _: NOTZERO 0; ABSENT 0; DONE
	defb 00ch,000h,005h,000h,016h,0ffh	; 4e7b
; 19, _ _: AT 54; EQ 107,1; MESSAGE 22
	defb 000h,036h,00dh,06bh,001h,026h,016h,0ffh	; 4e81
; 19, _ _: AT 54; EQ 107,2; MESSAGE 21
	defb 000h,036h,00dh,06bh,002h,026h,015h,0ffh	; 4e89
; 19, _ _: AT 54; EQ 107,3; MESSAGE 20
	defb 000h,036h,00dh,06bh,003h,026h,014h,0ffh	; 4e91

; ----- proceso 19: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_19:
; _ _
	defb 0ffh,0ffh,07bh,04eh	; 4e99
; _ _
	defb 0ffh,0ffh,081h,04eh	; 4e9d
; _ _
	defb 0ffh,0ffh,089h,04eh	; 4ea1
; _ _
	defb 0ffh,0ffh,091h,04eh	; 4ea5
; fin del proceso 19
	defb 000h,000h	; 4ea9
; 20, DAR TORTI: AT 89; ZERO 111; CARRIED 3; LET 111,2; MESSAGE 42; DESTROY 3; DONE
	defb 000h,059h,00bh,06fh,008h,003h,033h,06fh,002h,026h,02ah,02bh,003h,016h,0ffh	; 4eab
; 20, DAR _: AT 54; WHATO; EQ 54,254; PUTO 1; MESSAGE 53; DONE
	defb 000h,036h,064h,00dh,036h,0feh,066h,001h,026h,035h,016h,0ffh	; 4eba
; 20, DAR _: AT 89; WHATO; EQ 54,254; PUTO 1; MESSAGE 53; DONE
	defb 000h,059h,064h,00dh,036h,0feh,066h,001h,026h,035h,016h,0ffh	; 4ec6
; 20, DAR _: NOTAT 75; GT 111,1; WHATO; EQ 54,254; PUTO 1; MESSAGE 53; DONE
	defb 001h,04bh,00eh,06fh,001h,064h,00dh,036h,0feh,066h,001h,026h,035h,016h,0ffh	; 4ed2
; 20, DAR _: NOTAT 75; GT 111,1; SYSMESS 28; DONE
	defb 001h,04bh,00eh,06fh,001h,036h,01ch,016h,0ffh	; 4ee1
; 20, DAR _: AT 89; SYSMESS 28; DONE
	defb 000h,059h,036h,01ch,016h,0ffh	; 4eea
; 20, DAR _: ATGT 73; ATLT 76; WHATO; NOTEQ 54,254; MESSAGE 38; DONE
	defb 002h,049h,003h,04ch,064h,04fh,036h,0feh,026h,026h,016h,0ffh	; 4ef0
; 20, DAR _: ATGT 73; ATLT 76; LT 51,16; MESSAGE 37; PUTO 1; DONE
	defb 002h,049h,003h,04ch,00fh,033h,010h,026h,025h,066h,001h,016h,0ffh	; 4efc
; 20, DAR _: ATGT 73; ATLT 76; EQ 51,255; MESSAGE 38; DONE
	defb 002h,049h,003h,04ch,00dh,033h,0ffh,026h,026h,016h,0ffh	; 4f09
; 20, DAR _: ATGT 73; ATLT 76; PUTO 1; MESSAGE 39; SET 110; DONE
	defb 002h,049h,003h,04ch,066h,001h,026h,027h,02fh,06eh,016h,0ffh	; 4f14
; 20, DAR _: WHATO; NOTEQ 54,254; SYSMESS 28; DONE
	defb 064h,04fh,036h,0feh,036h,01ch,016h,0ffh	; 4f20
; 20, DAR _: SYSMESS 8
	defb 036h,008h,0ffh	; 4f28

; ----- proceso 20: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_20:
; DAR TORTI
	defb 06ah,034h,0abh,04eh	; 4f2b
; DAR _
	defb 06ah,0ffh,0bah,04eh	; 4f2f
; DAR _
	defb 06ah,0ffh,0c6h,04eh	; 4f33
; DAR _
	defb 06ah,0ffh,0d2h,04eh	; 4f37
; DAR _
	defb 06ah,0ffh,0e1h,04eh	; 4f3b
; DAR _
	defb 06ah,0ffh,0eah,04eh	; 4f3f
; DAR _
	defb 06ah,0ffh,0f0h,04eh	; 4f43
; DAR _
	defb 06ah,0ffh,0fch,04eh	; 4f47
; DAR _
	defb 06ah,0ffh,009h,04fh	; 4f4b
; DAR _
	defb 06ah,0ffh,014h,04fh	; 4f4f
; DAR _
	defb 06ah,0ffh,020h,04fh	; 4f53
; DAR _
	defb 06ah,0ffh,028h,04fh	; 4f57
; fin del proceso 20
	defb 000h,000h	; 4f5b

; ===== LOS PROCESOS =====
DATA_procesos:
; donde empieza cada uno. La tabla no acaba aqui: tiene 21, y lo que falta no se copia de la cinta (el proceso 19 esta en 0x4E99, el proceso 20 esta en 0x4F2B)
	defw 0434eh,04723h,048a7h,04948h,04a57h,04b11h,04b46h,04b73h	; 4f5d
	defw 04b94h,04ba3h,04bc3h,04be1h,04c06h,04c27h,04c31h,04c57h	; 4f6d
	defw 04c8ch,04cb8h,04dfdh	; 4f7d
