; ==========================================================================
; LA AVENTURA ORIGINAL - MSX (Dinamic) - lleva la base de datos a su sitio (primera parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0b88d


; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte que no se copia
;   0xb88d..0xb88e  (1 bytes)
DATA_sobra_antes:
	defb 037h	; b88d

; ======================================================================
; CODIGO 0xb88e..0xb8ab  (29 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: el cargador lo llama con USR en cuanto BLOAD acaba, y lleva a su sitio lo que se acaba de cargar.
; ----------------------------------------------------------------------
sube_datos_a:		; La base de datos, a 0x0100
	di			;b88e
	ld a,(0fa77h)		;b88f   ; las ranuras con toda la RAM (0xFA77)
	out (0a8h),a		;b892
	ld a,(0fa76h)		;b894   ; y las subranuras (0xFA76)
	ld (0ffffh),a		;b897
	ld hl,08200h		;b89a   ; donde ha cargado
	ld de,00100h		;b89d   ; donde va
	ld bc,0368dh		;b8a0   ; cuanto
	ldir		;b8a3   ; copia 13965 bytes
	ld a,(0fa75h)		;b8a5   ; las ranuras del BASIC
	out (0a8h),a		;b8a8
	ret			;b8aa

; ----------------------------------------------------------------------
; DATOS sobran: Dos bytes de mas
;   0xb8ab..0xb8ad  (2 bytes)
DATA_sobran:
	defb 000h,000h	; b8ab
