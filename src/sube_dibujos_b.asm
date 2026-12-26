; ==========================================================================
; LA AVENTURA ORIGINAL - MSX (Dinamic) - lleva los dibujos a su sitio (segunda parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c31d


; ----------------------------------------------------------------------
; DATOS sobra_antes: Este byte tambien se copia, a 0xB000, y lo pisa el
;   interprete
;   0xc31d..0xc31e  (1 bytes)
DATA_sobra_antes:
	defb 02bh	; c31d

; ======================================================================
; CODIGO 0xc31e..0xc33b  (29 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: el cargador lo llama con USR en cuanto BLOAD acaba, y lleva a su sitio lo que se acaba de cargar.
; ----------------------------------------------------------------------
sube_dibujos_b:		; Los dibujos, hasta 0xB000
	di			;c31e
	ld a,(0fa77h)		;c31f   ; las ranuras con toda la RAM (0xFA77)
	out (0a8h),a		;c322
	ld a,(0fa76h)		;c324   ; y las subranuras (0xFA76)
	ld (0ffffh),a		;c327
	ld hl,08000h		;c32a   ; donde ha cargado
	ld de,06ce3h		;c32d   ; donde va
	ld bc,0431eh		;c330   ; cuanto
	ldir		;c333   ; copia 17182 bytes
	ld a,(0fa75h)		;c335   ; las ranuras del BASIC
	out (0a8h),a		;c338
	ret			;c33a

; ----------------------------------------------------------------------
; DATOS sobran: Dos bytes de mas
;   0xc33b..0xc33d  (2 bytes)
DATA_sobran:
	defb 018h,013h	; c33b
