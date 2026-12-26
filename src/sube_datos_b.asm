; ==========================================================================
; LA AVENTURA ORIGINAL - MSX (Dinamic) - lleva la base de datos a su sitio (segunda parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d083


; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte que no se copia
;   0xd083..0xd084  (1 bytes)
DATA_sobra_antes:
	defb 099h	; d083

; ======================================================================
; CODIGO 0xd084..0xd0a1  (29 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: el cargador lo llama con USR en cuanto BLOAD acaba, y lleva a su sitio lo que se acaba de cargar.
; ----------------------------------------------------------------------
sube_datos_b:		; La base de datos, a 0x0100
	di			;d084
	ld a,(0fa77h)		;d085   ; las ranuras con toda la RAM (0xFA77)
	out (0a8h),a		;d088
	ld a,(0fa76h)		;d08a   ; y las subranuras (0xFA76)
	ld (0ffffh),a		;d08d
	ld hl,08200h		;d090   ; donde ha cargado
	ld de,00100h		;d093   ; donde va
	ld bc,04e83h		;d096   ; cuanto
	ldir		;d099   ; copia 20099 bytes
	ld a,(0fa75h)		;d09b   ; las ranuras del BASIC
	out (0a8h),a		;d09e
	ret			;d0a0

; ----------------------------------------------------------------------
; DATOS sobran: Dos bytes de mas
;   0xd0a1..0xd0a3  (2 bytes)
DATA_sobran:
	defb 00eh,000h	; d0a1
