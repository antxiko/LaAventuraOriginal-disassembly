; ==========================================================================
; LA AVENTURA ORIGINAL - MSX (Dinamic) - lleva los dibujos a su sitio (primera parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0cd66


; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte que no se copia
;   0xcd66..0xcd67  (1 bytes)
DATA_sobra_antes:
	defb 088h	; cd66

; ======================================================================
; CODIGO 0xcd67..0xcd84  (29 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: el cargador lo llama con USR en cuanto BLOAD acaba, y lleva a su sitio lo que se acaba de cargar.
; ----------------------------------------------------------------------
sube_dibujos_a:		; Los dibujos, hasta 0xAFFF
	di			;cd67
	ld a,(0fa77h)		;cd68   ; las ranuras con toda la RAM (0xFA77)
	out (0a8h),a		;cd6b
	ld a,(0fa76h)		;cd6d   ; y las subranuras (0xFA76)
	ld (0ffffh),a		;cd70
	ld hl,08000h		;cd73   ; donde ha cargado
	ld de,0629ah		;cd76   ; donde va
	ld bc,04d66h		;cd79   ; cuanto
	ldir		;cd7c   ; copia 19814 bytes
	ld a,(0fa75h)		;cd7e   ; las ranuras del BASIC
	out (0a8h),a		;cd81
	ret			;cd83

; ----------------------------------------------------------------------
; DATOS sobran: Dos bytes de mas
;   0xcd84..0xcd86  (2 bytes)
DATA_sobran:
	defb 048h,058h	; cd84
