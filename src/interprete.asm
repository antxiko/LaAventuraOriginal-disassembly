; ==========================================================================
; LA AVENTURA ORIGINAL - MSX (Dinamic) - el interprete DAAD
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0b000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
mueve_objeto:	equ 0x0b5dc

; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
lb98bh:	equ 0x0b98b

; ======================================================================
; CODIGO 0xb000..0xb003  (3 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL INTERPRETE DAAD =====
; No sabe nada de La Aventura Original: es el mismo en las dos partes, menos un byte. Lee la base de datos que hay en 0x0100 (src/aventura_a.asm y aventura_b.asm) y
; los dibujos, cuya cabecera esta en 0xAFEF. IX apunta siempre a las marcas (0xD0AF): (ix+n) es la marca n, y por debajo de cero van sus variables.
; ----------------------------------------------------------------------
empieza:
	jp arranca		;b000

; ----------------------------------------------------------------------
; DATOS cuanto_ocupa: Lo que mide el interprete: 0x20C5
;   0xb003..0xb005  (2 bytes)
DATA_cuanto_ocupa:
	defw 020afh	; b003

; ======================================================================
; CODIGO 0xb005..0xb006  (1 bytes)
; ======================================================================


rutina_externa:		; La orden EXTERN llama aqui; en este juego es un ret
	ret			;b005

; ----------------------------------------------------------------------
; DATOS sin_uso: Dos ceros
;   0xb006..0xb008  (2 bytes)
DATA_sin_uso:
	defb 000h,000h	; b006

; ----------------------------------------------------------------------
; DATOS ranuras_guardadas: Las ranuras con la BIOS y con toda la RAM. Las pone
;   sube_interprete
;   0xb008..0xb00a  (2 bytes)
DATA_ranuras_guardadas:
	defb 0f0h,0ffh	; b008

; ----------------------------------------------------------------------
; DATOS colores_basic: El borde y la tinta con que se deja el BASIC
;   0xb00a..0xb00c  (2 bytes)
DATA_colores_basic:
	defb 001h,00fh	; b00a

; ======================================================================
; CODIGO 0xb00c..0xb092  (134 bytes)
; ======================================================================


error_5:		; Los errores del juego: salen como "Game Error" y un numero
	ld d,005h		;b00c
error_seguido:
	jr error_d		;b00e   ; quita lo que haya en la pila y se vuelve con el error D
error_3:
	ld d,003h		;b010
error_d:		; Quita lo que haya en la pila y se vuelve con el error D
	set 0,(ix-001h)		;b012   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	pop hl			;b016
	dec hl			;b017
	dec hl			;b018
	dec hl			;b019
	dec hl			;b01a
	ld (0cfeeh),hl		;b01b   ; guarda donde estaba el error
	ld a,d			;b01e
sale_con_error:
	ld (0cfb4h),a		;b01f   ; con que error
	ld ix,0d0afh		;b022   ; donde empiezan los datos de la partida
	res 6,(ix-001h)		;b026   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	ld a,(0cfb8h)		;b02a   ; las letras pendientes
	or a			;b02d
	jr nz,sale_con_error_1		;b02e
	ld a,008h		;b030   ; a la ventana 8
	call pon_ventana		;b032   ; la ventana A
	call borra_la_ventana		;b035   ; borra la ventana entera
sale_con_error_1:
	call di_el_error		;b038   ; escribe "BREAK", "I/O Error" o "Game Error"
	call suelta_la_palabra		;b03b   ; suelta lo que quede por escribir
	call lee_tecla		;b03e   ; espera una tecla
otra_partida:		; Vuelve al principio
	res 2,(ix-001h)		;b041   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	call olvida_la_palabra		;b045   ; vacia la palabra pendiente
	ld hl,0cf1bh		;b048   ; la linea que escribe el jugador
	ld (hl),00dh		;b04b   ; la linea, vacia
	ld (0cf94h),hl		;b04d   ; guarda donde esta el cursor en la linea
	ld (ix-007h),078h		;b050   ; 120 letras por linea
	ld hl,(0cfb7h)		;b054   ; a donde volver si hay un error; 0, al principio
	ld a,h			;b057
	or a			;b058   ; 0: no hay a donde volver, a empezar
	jp z,al_principio		;b059
	jp (hl)			;b05c
di_el_error:		; Escribe "BREAK", "I/O Error" o "Game Error"
	call salto_de_linea		;b05d   ; escribe un salto de linea
	ld a,(0cfb4h)		;b060   ; el error
	ld hl,0b0a3h		;b063
	bit 0,(ix-001h)		;b066   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr nz,di_el_error_1		;b06a
	ld hl,0b092h		;b06c
	cp 065h		;b06f   ; 101: se corto la cinta
	jr z,di_el_error_2		;b071
	ld hl,0b098h		;b073
	cp 066h		;b076   ; 102: la cinta va mal
	jr z,di_el_error_2		;b078
	ld hl,0b09ch		;b07a
di_el_error_1:
	ld e,a			;b07d
	push de			;b07e
	call escribe_texto		;b07f   ; el texto de HL
	pop de			;b082
	call escribe_byte		;b083   ; el numero E
	bit 0,(ix-001h)		;b086   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	res 0,(ix-001h)		;b08a   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	ret			;b08e
di_el_error_2:
	jp escribe_texto		;b08f   ; el texto de HL

; ----------------------------------------------------------------------
; DATOS textos_de_error: "BREAK", "I/O Error " y "Game Error ", con los bits
;   al reves
;   0xb092..0xb0af  (29 bytes)
DATA_textos_de_error:
	defb 0bdh,0adh,0bah,0beh,0b4h,0f5h	; b092
	defb 0b6h,0d0h,0b0h,0dfh,0bah	; b098
	defb 08dh,08dh,090h,08dh,0dfh,0f5h,0b8h	; b09d
	defb 09eh,092h,09ah,0dfh,0bah,08dh,08dh,090h,08dh,0dfh,0f5h	; b0a4  ...........

; ======================================================================
; CODIGO 0xb0af..0xb9c9  (2330 bytes)
; ======================================================================


al_principio:		; Pantalla, ventanas y marcas, como al arrancar
	ld sp,(0cfb5h)		;b0af   ; la pila al arrancar
	call con_la_bios		;b0b3   ; la pila del principio
	ld a,002h		;b0b6   ; SCREEN 2
	call 0005fh		;b0b8   ; BIOS CHGMOD - Switches to given screen mode
	ld a,(0b00ah)		;b0bb   ; el fondo y la tinta
	ld (0f3ebh),a		;b0be   ; los tres colores: borde, fondo y tinta
	ld (0f3eah),a		;b0c1
	ld a,(0b00bh)		;b0c4   ; la tinta
	ld (0f3e9h),a		;b0c7
	call 00062h		;b0ca   ; BIOS CHGCLR - Changes the screen colors | CHGCLR
	xor a			;b0cd
	call 000c3h		;b0ce   ; BIOS CLS - Clears the screen | CLS
	call con_toda_la_ram		;b0d1   ; pone toda la RAM
	ld de,0d003h		;b0d4
	ld a,008h		;b0d7
al_principio_1:
	ld hl,0cff3h		;b0d9   ; las fichas de las ventanas
	ld bc,00010h		;b0dc   ; las nueve primeras ventanas, como la novena
	ldir		;b0df   ; copia 16 bytes
	dec a			;b0e1
	jr nz,al_principio_1		;b0e2
	ld (0d095h),a		;b0e4   ; guarda la ventana puesta
	ld de,0d096h		;b0e7   ; la ficha de la ventana puesta
	ld hl,0cff3h		;b0ea   ; las fichas de las ventanas
	ld bc,00010h		;b0ed
	ldir		;b0f0   ; copia 16 bytes
	ld a,(0d09ah)		;b0f2   ; los colores de la ventana
	ld e,a			;b0f5
	ld d,000h		;b0f6
	ld (0cf9ch),de		;b0f8   ; guarda el color y su mascara
marcas_a_cero:
	call limpia_ventana		;b0fc   ; borra la ventana y lleva el cursor arriba
	ld hl,0d0afh		;b0ff   ; las marcas
	push hl			;b102
	pop ix		;b103
	xor a			;b105
	ld b,0f8h		;b106   ; 248 marcas a cero
marcas_a_cero_1:
	ld (hl),a			;b108
	inc hl			;b109
	djnz marcas_a_cero_1		;b10a
	ld hl,0ffffh		;b10c   ; el pronombre, sin nombre
	ld (0d0ddh),hl		;b10f   ; y su adjetivo
	ld (ix+025h),004h		;b112   ; cuatro objetos como mucho
	ld (ix+034h),00ah		;b116   ; diez de fuerza
	set 7,(ix+01dh)		;b11a   ; los dibujos, puestos
	ld hl,(00118h)		;b11e   ; donde empieza cada objeto
coloca_objetos:		; Cada objeto, donde dice la base de datos
	ld de,0d1afh		;b121   ; donde esta cada objeto
coloca_objetos_1:
	ld a,(hl)			;b124
	ldi		;b125
	cp 0feh		;b127   ; 254: encima
	jr c,coloca_objetos_1		;b129   ; 255: se acabo la lista
	jr nz,describe		;b12b   ; la orden DESC
	inc (ix+001h)		;b12d   ; uno mas
	jr coloca_objetos_1		;b130
describe:		; La orden DESC: la localidad donde se esta, y despues el proceso 1
	xor a			;b132
	call pon_ventana		;b133   ; la ventana 0
	cp (ix+002h)		;b136   ; una cuenta atras
	jr z,describe_1		;b139
	dec (ix+002h)		;b13b   ; la marca 2, cuenta atras
describe_1:
	cp (ix+000h)		;b13e   ; hay luz?
	jr z,con_luz		;b141   ; el dibujo y la descripcion
	cp (ix+003h)		;b143   ; la marca 3, cuenta atras a oscuras
	jr z,describe_2		;b146
	dec (ix+003h)		;b148   ; la marca 3, cuenta atras a oscuras
describe_2:
	ld a,(0d1afh)		;b14b   ; el objeto 0 es la luz: aqui, encima o puesto
	cp (ix+026h)		;b14e   ; la 38: la localidad
	jr z,con_luz		;b151   ; el dibujo y la descripcion
	cp 0fdh		;b153
	jr nc,con_luz		;b155   ; el dibujo y la descripcion
	ld e,(ix+026h)		;b157   ; la 38: la localidad
	call ventana_del_dibujo		;b15a   ; prepara la ventana del dibujo E
	ld a,001h		;b15d
	call pon_ventana		;b15f   ; la ventana A
	call limpia_si_toca		;b162   ; borra la ventana, si la marca 29 lo pide
a_oscuras:		; Dice el mensaje del sistema 0
	ld l,000h		;b165
	call mensaje_del_sistema		;b167   ; el mensaje del sistema L
	xor a			;b16a
	cp (ix+004h)		;b16b   ; solo si no hay luz
	jr z,procesos_1_y_2		;b16e
	dec (ix+004h)		;b170   ; la marca 4, cuenta atras a oscuras sin luz
	jr procesos_1_y_2		;b173
con_luz:		; El dibujo y la descripcion
	ld e,(ix+026h)		;b175   ; la 38: la localidad
	call dibujo_de_localidad		;b178   ; el dibujo de la localidad E, si lo tiene
	ld hl,(0010eh)		;b17b   ; las localidades
	ld bc,(0d0d5h)		;b17e   ; la localidad
	ld b,000h		;b182   ; la localidad, por dos
	add hl,bc			;b184
	add hl,bc			;b185
	ld e,(hl)			;b186
	inc hl			;b187
	ld d,(hl)			;b188
	ex de,hl			;b189
	push hl			;b18a
	ld a,001h		;b18b   ; la ventana 1
	call pon_ventana		;b18d   ; la ventana A
	call limpia_si_toca		;b190   ; borra la ventana, si la marca 29 lo pide
	pop hl			;b193
	call escribe_texto		;b194   ; el texto de HL
procesos_1_y_2:
	ld a,001h		;b197
	call ejecuta_proceso		;b199   ; ejecuta el proceso A desde el principio
turno:		; El proceso 2, las cuentas atras y a pedir una orden
	ld a,002h		;b19c
	call ejecuta_proceso		;b19e   ; ejecuta el proceso A desde el principio
	xor a			;b1a1   ; las cuentas atras: marcas 5 a 10
	cp (ix+005h)		;b1a2   ; la marca 5, cuenta atras
	jr z,turno_1		;b1a5
	dec (ix+005h)		;b1a7   ; la marca 5, cuenta atras
turno_1:
	cp (ix+006h)		;b1aa   ; la marca 6, cuenta atras
	jr z,turno_2		;b1ad
	dec (ix+006h)		;b1af   ; la marca 6, cuenta atras
turno_2:
	cp (ix+007h)		;b1b2   ; la marca 7, cuenta atras
	jr z,turno_3		;b1b5
	dec (ix+007h)		;b1b7   ; la marca 7, cuenta atras
turno_3:
	cp (ix+008h)		;b1ba   ; la marca 8, cuenta atras
	jr z,turno_4		;b1bd
	dec (ix+008h)		;b1bf   ; la marca 8, cuenta atras
turno_4:
	cp (ix+000h)		;b1c2   ; la marca 0: a oscuras
	jr z,pide_orden		;b1c5   ; pide la orden al jugador, o sigue con la que quedaba
	cp (ix+009h)		;b1c7   ; a oscuras
	jr z,turno_5		;b1ca
	dec (ix+009h)		;b1cc   ; la marca 9, cuenta atras a oscuras
turno_5:
	cp (ix+00ah)		;b1cf   ; y sin luz
	jr z,pide_orden		;b1d2   ; pide la orden al jugador, o sigue con la que quedaba
	ld a,(0d1afh)		;b1d4   ; donde esta cada objeto
	cp (ix+026h)		;b1d7   ; la 38: la localidad
	jr z,pide_orden		;b1da   ; pide la orden al jugador, o sigue con la que quedaba
	cp 0fdh		;b1dc
	jr nc,pide_orden		;b1de   ; pide la orden al jugador, o sigue con la que quedaba
	dec (ix+00ah)		;b1e0   ; la marca 10, cuenta atras a oscuras sin luz
pide_orden:		; Pide la orden al jugador, o sigue con la que quedaba
	call lee_orden		;b1e3   ; saca de la frase el verbo, los nombres, los adjetivos y lo demas
	jr nc,pide_orden_2		;b1e6
	ld l,023h		;b1e8
	bit 7,(ix+031h)		;b1ea   ; se acabo el tiempo?
	jr nz,pide_orden_1		;b1ee   ; "el tiempo pasa..."
	ld l,006h		;b1f0   ; no se ha entendido
pide_orden_1:
	call mensaje_del_sistema		;b1f2   ; el mensaje del sistema L
	jr turno		;b1f5
pide_orden_2:
	ld hl,(0d0ceh)		;b1f7   ; un turno mas
	inc hl			;b1fa
	ld (0d0ceh),hl		;b1fb   ; guarda los turnos
	xor a			;b1fe
	res 4,(ix-001h)		;b1ff   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	call ejecuta_proceso		;b203   ; ejecuta el proceso A desde el principio
	bit 4,(ix-001h)		;b206   ; alguien ha hecho caso?
	jp nz,turno		;b20a
mira_conexiones:		; Si nadie ha hecho caso a la orden, prueba con las conexiones de la localidad
	ld a,(0d0d5h)		;b20d   ; la localidad
	call busca_conexion		;b210   ; C, la hay
	jr nc,no_puedes		;b213   ; "No puedes ir" o "No puedes hacer eso", mensajes 7 y 8
	ld (0d0d5h),a		;b215   ; guarda la localidad
	jp describe		;b218   ; la orden DESC
no_puedes:		; "No puedes ir" o "No puedes hacer eso", mensajes 7 y 8
	ld l,007h		;b21b
	ld a,(0d0d0h)		;b21d   ; de la 14 en adelante no son direcciones
	cp 00eh		;b220
	jr c,no_puedes_1		;b222
	inc l			;b224
no_puedes_1:
	call mensaje_del_sistema		;b225   ; el mensaje del sistema L
	res 2,(ix-001h)		;b228   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp turno		;b22c   ; el proceso 2, las cuentas atras y a pedir una orden
ejecuta_proceso:		; Ejecuta el proceso A desde el principio
	ld (0cfeah),sp		;b22f   ; guarda la pila: DESC la recupera de golpe
	ld (0cfedh),a		;b233   ; cual
	call sitio_del_proceso		;b236   ; donde empieza
	xor a			;b239
	push af			;b23a   ; un cero en la pila: aqui se acaba
	ld (0cff0h),a		;b23b   ; sin DOALL
	ld (0cfech),a		;b23e   ; el primero
fila_siguiente:		; La fila siguiente del proceso: verbo, nombre y donde estan sus ordenes
	xor a			;b241
	cp (hl)			;b242   ; un cero: se acabo el proceso
	jr nz,mira_verbo		;b243
se_acaba_el_proceso:		; Vuelve al que lo llamo, o a DOALL
	pop de			;b245   ; el proceso que llamo
	ld a,d			;b246
	or a			;b247
	jr z,fin_de_procesos		;b248   ; cero: no lo llamo nadie
	pop hl			;b24a   ; la fila y la orden donde estaba
	pop bc			;b24b
	jp doall_siguiente		;b24c   ; el objeto siguiente de los que hay en ese sitio
fin_de_procesos:
	ld hl,0cfech		;b24f   ; cuantos procesos hay abiertos
	cp (hl)			;b252
	ret z			;b253
	ld a,e			;b254
	ld (0cfedh),a		;b255   ; guarda el proceso de ahora
	dec (hl)			;b258   ; uno menos abierto
	pop bc			;b259
	pop hl			;b25a   ; y a la fila siguiente
	jr orden_siguiente		;b25b   ; ejecuta la orden de
mira_verbo:
	ld a,(hl)			;b25d   ; el verbo de la fila
	inc hl			;b25e
	cp 0ffh		;b25f   ; 255: vale cualquiera
	jr z,mira_verbo_1		;b261   ; cualquiera
	cp (ix+021h)		;b263   ; la marca 33: el verbo
	jr nz,mira_nombre_1		;b266   ; es el que se ha escrito?
mira_verbo_1:
	ld a,(hl)			;b268   ; el nombre
	cp 0ffh		;b269   ; cualquiera
	jr z,fila_que_si		;b26b
mira_nombre:
	cp (ix+022h)		;b26d   ; es el que se ha escrito?
	jr z,fila_que_si		;b270
mira_nombre_1:
	inc hl			;b272   ; los tres bytes que quedan
fila_que_no_es:
	inc hl			;b273
	inc hl			;b274
	jp fila_siguiente		;b275   ; la fila siguiente del proceso
fila_que_si:
	inc hl			;b278
	ld c,(hl)			;b279   ; donde estan sus ordenes
	inc hl			;b27a
	ld b,(hl)			;b27b   ; BC, sus ordenes
	inc hl			;b27c
orden_siguiente:		; Ejecuta la orden de (BC): busca su rutina en la tabla 0xB9D8
	ld a,(bc)			;b27d
	cp 0ffh		;b27e   ; 255: se acabaron las ordenes
	jr z,fila_siguiente		;b280
	ld (0d0aah),a		;b282   ; la apunta
	push hl			;b285   ; donde va la fila
	and 07fh		;b286
	cp 06dh		;b288   ; no hay mas de 109
	jp nc,error_5		;b28a
	ld d,000h		;b28d
	ld e,a			;b28f
	inc bc			;b290
	ld a,(bc)			;b291   ; el parametro
	ld hl,0b9d8h		;b292
	add hl,de			;b295   ; dos bytes por orden
	add hl,de			;b296
	ld e,(hl)			;b297
	inc hl			;b298   ; la rutina
	ld d,(hl)			;b299
	push de			;b29a   ; y se mete en la pila para saltar con el ret
	ld d,000h		;b29b
	ld e,a			;b29d
	bit 7,(ix-005h)		;b29e   ; lleva el bit 7? el parametro es una marca
	jr z,orden_siguiente_1		;b2a2
	ld hl,0d0afh		;b2a4   ; la marca que dice el parametro
	add hl,de			;b2a7
	ld a,(hl)			;b2a8
	ld e,a			;b2a9
orden_siguiente_1:
	ld hl,0d1afh		;b2aa   ; donde esta el objeto A
	add hl,de			;b2ad
	push hl			;b2ae
	ld hl,0d0afh		;b2af   ; y la marca A
	add hl,de			;b2b2
	pop de			;b2b3
	ret			;b2b4   ; salta a la rutina

; ----------------------------------------------------------------------
; ===== LAS ORDENES =====
; A, el primer parametro (ya leido de la marca si la orden lleva el bit 7); HL, la marca A; DE, donde esta el objeto A. Las que preguntan siguen
; en 0xB31C si es que si y en 0xB2C8 si es que no; las que hacen algo acaban en 0xB558, o en 0xB559 si no llevan parametro.
; ----------------------------------------------------------------------
o_at:		; Cierta si se esta en la localidad A
	cp (ix+026h)		;b2b5   ; la 38: la localidad
	jr z,cierta_salta_uno		;b2b8
	jr condicion_falsa		;b2ba   ; no se cumple
o_notat:		; Cierta si no
	cp (ix+026h)		;b2bc   ; la 38: la localidad
	jr nz,cierta_salta_uno		;b2bf
	jr condicion_falsa		;b2c1   ; no se cumple
o_atgt:		; Cierta si la localidad es mayor
	cp (ix+026h)		;b2c3   ; la 38: la localidad
	jr c,cierta_salta_uno		;b2c6
condicion_falsa:		; No se cumple: a la fila siguiente
	pop hl			;b2c8
	jp fila_siguiente		;b2c9   ; la fila siguiente del proceso
o_atlt:		; Cierta si es menor
	cp (ix+026h)		;b2cc   ; la 38: la localidad
	jr c,condicion_falsa		;b2cf
	jr z,condicion_falsa		;b2d1
	jr cierta_salta_uno		;b2d3
o_present:		; Cierta si el objeto esta aqui o encima
	ld a,(de)			;b2d5   ; donde esta
	cp (ix+026h)		;b2d6   ; la 38: la localidad
	jr z,cierta_salta_uno		;b2d9
	cp 0fdh		;b2db   ; encima o puesto
	jr nc,cierta_salta_uno		;b2dd
	jr condicion_falsa		;b2df
o_absent:		; Cierta si no
	ld a,(de)			;b2e1   ; donde esta
	cp (ix+026h)		;b2e2   ; la 38: la localidad
	jr z,condicion_falsa		;b2e5
	cp 0fdh		;b2e7   ; encima o puesto
	jr nc,condicion_falsa		;b2e9
	jr cierta_salta_uno		;b2eb
o_worn:		; Cierta si va puesto
	ld a,(de)			;b2ed
	cp 0fdh		;b2ee
	jr z,cierta_salta_uno		;b2f0
	jr condicion_falsa		;b2f2
o_notworn:		; Cierta si no
	ld a,(de)			;b2f4
	cp 0fdh		;b2f5
	jr nz,cierta_salta_uno		;b2f7
	jr condicion_falsa		;b2f9
o_carried:		; Cierta si se lleva encima
	ld a,(de)			;b2fb
	cp 0feh		;b2fc   ; 254: encima
	jr nz,condicion_falsa		;b2fe
	jr cierta_salta_uno		;b300
o_notcarr:		; Cierta si no
	ld a,(de)			;b302
	cp 0feh		;b303   ; 254: encima
	jr z,condicion_falsa		;b305
	jr cierta_salta_uno		;b307
o_chance:		; Cierta A veces de cada cien
	call al_azar		;b309   ; menor que el numero al azar?
	cp h			;b30c
	jr nc,cierta_salta_uno		;b30d   ; no ha tocado
	jr condicion_falsa		;b30f
o_zero:		; Cierta si la marca vale 0
	ld a,(hl)			;b311
	or a			;b312
	jr nz,condicion_falsa		;b313
	jr cierta_salta_uno		;b315
o_notzero:		; Cierta si no
	ld a,(hl)			;b317
	or a			;b318
	jr z,condicion_falsa		;b319
cierta_salta_uno:
	inc bc			;b31b
condicion_cierta:		; Se cumple: la orden siguiente
	pop hl			;b31c
	jp orden_siguiente		;b31d   ; ejecuta la orden de
o_eq:		; Cierta si la marca vale eso
	inc bc			;b320
	ld a,(bc)			;b321
o_eq_1:
	cp (hl)			;b322
	jr nz,condicion_falsa		;b323
	jr cierta_salta_uno		;b325
o_same:		; Cierta si las dos marcas son iguales
	call segunda_marca		;b327   ; la marca del segundo parametro
	jr o_eq_1		;b32a
o_noteq:		; Cierta si no lo vale
	inc bc			;b32c
	ld a,(bc)			;b32d
o_noteq_1:
	cp (hl)			;b32e
	jr z,condicion_falsa		;b32f   ; no se cumple
	jr cierta_salta_uno		;b331
o_notsame:		; Cierta si son distintas
	call segunda_marca		;b333   ; la marca del segundo parametro
	jr o_noteq_1		;b336
o_gt:		; Cierta si vale mas
	inc bc			;b338
	ld a,(bc)			;b339
	cp (hl)			;b33a
	jr c,cierta_salta_uno		;b33b
	jr condicion_falsa		;b33d   ; no se cumple
o_lt:		; Cierta si vale menos
	inc bc			;b33f
	ld a,(bc)			;b340
	cp (hl)			;b341
	jr c,condicion_falsa		;b342   ; no se cumple
	jr z,condicion_falsa		;b344   ; no se cumple
	jr cierta_salta_uno		;b346
o_adject1:
	cp (ix+023h)		;b348   ; la 35: su adjetivo
o_adject1_1:
	jr z,cierta_salta_uno		;b34b
	jp condicion_falsa		;b34d   ; no se cumple
o_adverb:
	cp (ix+024h)		;b350   ; la 36: el adverbio
	jr o_adject1_1		;b353
o_prep:
	cp (ix+02bh)		;b355   ; la 43: la preposicion
	jr o_adject1_1		;b358
o_noun2:
	cp (ix+02ch)		;b35a   ; la 44: el segundo nombre
	jr o_adject1_1		;b35d
o_adject2:
	cp (ix+02dh)		;b35f   ; la 45: su adjetivo
	jr o_adject1_1		;b362
o_nada:		; La 18 no hace nada
	jp orden_hecha_0		;b364   ; sin el
o_desc:		; Vuelve a describir la localidad
	ld sp,(0cfeah)		;b367   ; la pila del proceso
	pop hl			;b36b
	jp describe		;b36c   ; la orden DESC
o_quit:		; Pregunta si se quiere dejar
	ld l,00ch		;b36f   ; la pregunta
	push bc			;b371
	call edita_linea		;b372   ; lo escrito
	pop bc			;b375
	ld a,(hl)			;b376   ; la primera letra
	ld l,01eh		;b377   ; la "S" de si
	call sitio_del_sistema		;b379   ; el mensaje del sistema L
	cpl			;b37c
	cp (hl)			;b37d
	jp nz,condicion_falsa		;b37e   ; no es la "S"
	jp orden_hecha_0		;b381   ; sin el
dice_y_acaba:		; El mensaje del sistema L, y se acaba
	res 2,(ix-001h)		;b384   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
dice_y_acaba_1:
	call mensaje_del_sistema		;b388   ; el mensaje del sistema L
o_done:		; Acaba el proceso
	pop hl			;b38b
	set 4,(ix-001h)		;b38c   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp se_acaba_el_proceso		;b390   ; vuelve al que lo llamo, o a DOALL
o_ok:		; "Vale", y acaba
	ld l,00fh		;b393
	jr dice_y_acaba_1		;b395
o_anykey:		; Espera una tecla
	push bc			;b397
	call pulsa_una_tecla		;b398
	pop bc			;b39b
	jp orden_hecha_0		;b39c   ; sin el
o_turns:		; Dice los turnos que van
	ld l,011h		;b39f
	call mensaje_del_sistema		;b3a1   ; el mensaje del sistema L
	ld de,(0d0ceh)		;b3a4   ; los turnos
	call escribe_numero		;b3a8   ; el numero DE
	ld l,012h		;b3ab   ; "jugadas"
	call mensaje_del_sistema		;b3ad   ; el mensaje del sistema L
	ld a,d			;b3b0
	or a			;b3b1
	jr nz,o_turns_1		;b3b2
	ld a,e			;b3b4   ; "jugada", y una "s" si son mas
	dec a			;b3b5
	jr z,o_turns_2		;b3b6
o_turns_1:
	ld l,013h		;b3b8   ; en plural
	call mensaje_del_sistema		;b3ba   ; el mensaje del sistema L
o_turns_2:
	ld l,014h		;b3bd
o_turns_3:
	call mensaje_del_sistema		;b3bf   ; el mensaje del sistema L
	jp orden_hecha_0		;b3c2   ; sin el
o_score:		; Dice la puntuacion
	ld l,015h		;b3c5
	call mensaje_del_sistema		;b3c7   ; el mensaje del sistema L
	ld de,(0d0cdh)		;b3ca   ; la puntuacion
	call escribe_byte		;b3ce   ; el numero E
	ld l,016h		;b3d1
	jr o_turns_3		;b3d3
o_cls:		; Borra la ventana
	call limpia_ventana		;b3d5   ; borra la ventana y lleva el cursor arriba
	jp orden_hecha_0		;b3d8   ; sin el
o_dropall:		; Deja todo
	ld (ix+001h),000h		;b3db   ; cuantos objetos se llevan
	ld hl,0d1afh		;b3df   ; donde esta cada objeto
o_dropall_1:
	ld a,(hl)			;b3e2
	cp 0ffh		;b3e3   ; 255: no hay mas objetos
	jp z,orden_hecha_0		;b3e5
	cp 0fdh		;b3e8   ; puesto o encima
	jr c,o_dropall_2		;b3ea
	ld a,(0d0d5h)		;b3ec   ; aqui
	ld (hl),a			;b3ef
o_dropall_2:
	inc hl			;b3f0   ; el siguiente
	jr o_dropall_1		;b3f1
o_autog:		; Coge lo que nombra la orden
	push bc			;b3f3
	ld a,(0d0d5h)		;b3f4   ; la localidad
	ld bc,0fefdh		;b3f7   ; primero aqui, luego encima y luego puesto
	call busca_en_dos_sitios_2		;b3fa
	pop bc			;b3fd
	ld l,01ah		;b3fe   ; "no hay de eso"
	jp z,no_lo_tienes		;b400
	dec bc			;b403
o_get:		; Coge el objeto A
	call este_es_el_objeto		;b404   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld a,(de)			;b407
	ld l,019h		;b408
	cp 0fdh		;b40a   ; ya lo tienes
	jr nc,no_lo_tienes_2		;b40c
	inc l			;b40e
	cp (ix+026h)		;b40f   ; ya no esta aqui
	jr nz,no_lo_tienes_2		;b412
mira_lo_que_pesa:		; Mira si se puede con el
	ld a,(0d0e2h)		;b414   ; lo que pesa
	call peso_de_objeto_1		;b417   ; con lo que lleve dentro
	call peso_que_llevas		;b41a   ; y lo que ya se lleva
	ld l,02bh		;b41d
	add a,h			;b41f   ; no puedes con tanto peso
	jr c,no_lo_tienes_2		;b420   ; mas de 255
	ld hl,0d0e3h		;b422   ; la fuerza
	cp (hl)			;b425
	jr z,coge_si_cabe		;b426   ; mira si cabe
	ld l,02bh		;b428
	jr nc,no_lo_tienes_2		;b42a   ; pasa de lo que se aguanta
coge_si_cabe:		; Mira si cabe
	ld l,024h		;b42c
	ld h,01bh		;b42e
coge_si_cabe_1:
	push hl			;b430
	ld a,(0d0b0h)		;b431   ; cuantos llevas
	ld hl,0d0d4h		;b434   ; cuantos objetos caben
	cp (hl)			;b437   ; ya no te caben mas
	jr nc,dice_y_sigue_1		;b438
	ex de,hl			;b43a
	ld (hl),0feh		;b43b   ; encima
	inc (ix+001h)		;b43d   ; uno mas
	pop hl			;b440
dice_y_sigue:		; Dice el mensaje L y sigue
	call mensaje_del_sistema		;b441   ; "has cogido"
	jp orden_hecha		;b444   ; con un parametro
dice_y_sigue_1:
	pop hl			;b447
	ld l,h			;b448
	ld a,(00103h)		;b449   ; hace que el DOALL acabe
	ld (0cff0h),a		;b44c   ; el tope, y no hay mas
dice_y_sigue_2:
	jp dice_y_acaba		;b44f   ; el mensaje del sistema L, y se acaba
o_autod:		; Deja lo que nombra la orden
	call busca_lo_que_llevas		;b452   ; busca el objeto entre lo que llevas
	jr z,no_lo_tienes		;b455
	dec bc			;b457
o_drop:		; Deja el objeto A
	call este_es_el_objeto		;b458   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld a,(de)			;b45b
	cp 0fdh		;b45c   ; puesto?
	ld l,018h		;b45e
	jr z,dice_y_sigue_2		;b460
	ld l,031h		;b462
	cp (ix+026h)		;b464   ; esta en el suelo?
	jr z,dice_y_sigue_2		;b467
	ld l,01ch		;b469
	cp 0feh		;b46b
	jr nz,dice_y_sigue_2		;b46d   ; no lo tienes
	ld a,(0d0d5h)		;b46f   ; aqui se queda
	ld (de),a			;b472
	dec (ix+001h)		;b473   ; uno menos
	ld l,027h		;b476   ; "has dejado"
	jr dice_y_sigue		;b478
o_autor:		; Se quita lo que nombra la orden
	push bc			;b47a
	ld a,0fdh		;b47b   ; primero puesto, y si no (0xFE), encima
	ld b,0feh		;b47d
	call busca_en_dos_sitios_1		;b47f
	pop bc			;b482
	dec bc			;b483
	jr nz,o_remove_1		;b484
	ld l,017h		;b486   ; "no lo llevas puesto"
no_lo_tienes:
	jr c,no_lo_tienes_2		;b488
no_lo_tienes_1:
	ld l,008h		;b48a
no_lo_tienes_2:
	jp dice_y_acaba		;b48c   ; el mensaje del sistema L, y se acaba
o_remove:		; Se quita el objeto A
	call este_es_el_objeto		;b48f   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
o_remove_1:
	ld a,(de)			;b492
	ld l,032h		;b493   ; lo llevas, pero no puesto
	cp 0feh		;b495
	jr z,no_lo_tienes_2		;b497
	cp (ix+026h)		;b499   ; la 38: la localidad
	jr z,no_lo_tienes_2		;b49c
	ld l,017h		;b49e
	cp 0fdh		;b4a0
	jr nz,no_lo_tienes_2		;b4a2
	call se_puede_poner		;b4a4   ; el objeto se puede quitar?
	inc l			;b4a7
	jr nc,no_lo_tienes_2		;b4a8   ; no
	ld l,026h		;b4aa   ; "te has quitado"
	ld h,02ah		;b4ac
	jr coge_si_cabe_1		;b4ae
o_autow:		; Se pone lo que nombra la orden
	push bc			;b4b0
	ld b,0fdh		;b4b1   ; primero encima, y si no, puesto
	call busca_en_dos_sitios		;b4b3   ; busca el objeto que nombra la orden, por orden de sitios
	pop bc			;b4b6
	ld l,01ch		;b4b7
	jr z,no_lo_tienes		;b4b9   ; no lo tienes
	dec bc			;b4bb
o_wear:		; Se pone el objeto A
	call este_es_el_objeto		;b4bc   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld a,(de)			;b4bf
	ld l,031h		;b4c0
	cp (ix+026h)		;b4c2   ; la 38: la localidad
	jr z,no_lo_tienes_2		;b4c5
	ld l,01dh		;b4c7
	cp 0fdh		;b4c9   ; ya esta puesto
	jr z,no_lo_tienes_2		;b4cb
	dec l			;b4cd
	jr c,no_lo_tienes_2		;b4ce
	call se_puede_poner		;b4d0   ; se puede poner?
	jr nc,no_lo_tienes_2		;b4d3
	ex de,hl			;b4d5
	ld (hl),0fdh		;b4d6   ; queda puesto
	dec (ix+001h)		;b4d8   ; cuantos objetos se llevan
	ld l,025h		;b4db   ; "te has puesto"
	jp dice_y_sigue		;b4dd   ; dice el mensaje L y sigue
o_pause:		; Espera A interrupciones, o una tecla
	ld e,a			;b4e0
	ld d,000h		;b4e1
	call espera_DE		;b4e3   ; DE interrupciones, o una tecla
	jr orden_hecha		;b4e6   ; con un parametro
o_timeout:
	bit 7,(ix+031h)		;b4e8   ; la 49: como se cuenta
	jp nz,condicion_cierta		;b4ec
	jp condicion_falsa		;b4ef   ; no se cumple
o_goto:		; Va a la localidad A
	ld (0d0d5h),a		;b4f2   ; guarda la localidad
	jr orden_hecha		;b4f5   ; con un parametro
o_message:		; El mensaje A, con un salto detras
	set 6,(ix-001h)		;b4f7   ; con un salto detras
o_mes:		; El mensaje A
	ld hl,00105h		;b4fb   ; cuantos mensajes hay
	cp (hl)			;b4fe
	jr nc,escribe_el_texto_n_1		;b4ff   ; no hay tantos
	ld hl,(00110h)		;b501   ; los mensajes
	jr escribe_el_texto_n		;b504   ; escribe el texto A de la tabla HL
o_sysmess:		; El mensaje del sistema A
	ld hl,00106h		;b506   ; cuantos mensajes del sistema hay
	cp (hl)			;b509
	jr nc,escribe_el_texto_n_1		;b50a
	ld hl,(00112h)		;b50c   ; los mensajes del sistema
escribe_el_texto_n:		; Escribe el texto A de la tabla HL
	ld d,000h		;b50f
	ld e,a			;b511   ; dos bytes por texto
	add hl,de			;b512
	add hl,de			;b513
	ld e,(hl)			;b514
	inc hl			;b515
	ld d,(hl)			;b516
	ex de,hl			;b517
	call escribe_texto		;b518   ; escribe
	jr orden_hecha		;b51b   ; con un parametro
escribe_el_texto_n_1:
	ld d,007h		;b51d
	jp error_d		;b51f   ; quita lo que haya en la pila y se vuelve con el error D
o_destroy:		; El objeto, a ninguna parte
	call este_es_el_objeto		;b522   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ex de,hl			;b525
	ld a,(hl)			;b526
	cp 0feh		;b527
	ld (hl),0fch		;b529   ; 252: en ninguna parte
o_destroy_1:
	jr nz,orden_hecha		;b52b   ; con un parametro
	dec (ix+001h)		;b52d   ; cuantos objetos se llevan
	jr orden_hecha		;b530   ; con un parametro
o_create:		; El objeto, aqui
	call este_es_el_objeto		;b532   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld a,(de)			;b535
	cp 0feh		;b536
	ld a,(0d0d5h)		;b538   ; aqui
	ld (de),a			;b53b
	jr o_destroy_1		;b53c
o_swap:		; Cambia de sitio dos objetos
	inc bc			;b53e   ; el segundo
	ld a,(bc)			;b53f
	call este_es_el_objeto		;b540   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld l,a			;b543
	ld h,000h		;b544
	ld a,(de)			;b546   ; su sitio
	push de			;b547
	ld de,0d1afh		;b548   ; donde esta cada objeto
	add hl,de			;b54b
	ld d,(hl)			;b54c
	ld (hl),a			;b54d   ; el del primero
	pop hl			;b54e
	ld (hl),d			;b54f
	jr orden_hecha		;b550   ; cambia uno por otro
o_set:		; La marca, a 255
	ld (hl),0ffh		;b552
	jr orden_hecha		;b554   ; con un parametro
o_clear:		; La marca, a 0
	ld (hl),000h		;b556
orden_hecha:		; Con un parametro: lo salta
	inc bc			;b558
orden_hecha_0:		; Sin el
	pop hl			;b559
	set 4,(ix-001h)		;b55a   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp orden_siguiente		;b55e   ; ejecuta la orden de
o_plus:		; Suma a la marca
	inc bc			;b561
	ld d,a			;b562
	ld a,(bc)			;b563
o_plus_1:
	add a,(hl)			;b564
	jr nc,marca_nueva		;b565   ; pone E en la marca A
	ld a,0ffh		;b567   ; el tope es 255
	jr marca_nueva		;b569   ; pone E en la marca A
o_minus:		; Resta de la marca
	inc bc			;b56b
	ld a,(bc)			;b56c
o_minus_1:
	ld d,a			;b56d
	ld a,(hl)			;b56e
	sub d			;b56f
	jr nc,o_minus_2		;b570   ; y el suelo, cero
	xor a			;b572
o_minus_2:
	ld (hl),a			;b573
	jr orden_hecha		;b574
o_let:		; Pone la marca
	inc bc			;b576
	ld d,a			;b577
	ld a,(bc)			;b578
marca_nueva:		; Pone E en la marca A; si es la 38, mira que la localidad exista
	ld e,a			;b579
	ld a,d			;b57a
	cp 026h		;b57b   ; la marca 38 es la localidad
	jr nz,marca_nueva_1		;b57d
	ld a,(00104h)		;b57f   ; cuantas localidades hay
	cp e			;b582
	ld d,001h		;b583
	jp c,error_d		;b585   ; no existe
	jp z,error_d		;b588
marca_nueva_1:
	ld (hl),e			;b58b
	jr orden_hecha		;b58c
o_newline:
	call salto_de_linea		;b58e   ; escribe un salto de linea
	jr orden_hecha_0		;b591
o_print:		; El numero de la marca A
	ld e,(hl)			;b593
	call escribe_byte		;b594   ; el numero E
	jr orden_hecha		;b597
o_isat:		; Cierta si el objeto esta en ese sitio
	inc bc			;b599
	ex de,hl			;b59a
	ld a,(bc)			;b59b
	call o_255_es_aqui		;b59c   ; un 255 quiere decir la localidad donde se esta
	cp (hl)			;b59f
	jp nz,condicion_falsa		;b5a0
	jp cierta_salta_uno		;b5a3
o_isnotat:		; Cierta si no
	inc bc			;b5a6
	ex de,hl			;b5a7
	ld a,(bc)			;b5a8
	call o_255_es_aqui		;b5a9   ; un 255 quiere decir la localidad donde se esta
	cp (hl)			;b5ac
	jp nz,cierta_salta_uno		;b5ad
	jp condicion_falsa		;b5b0   ; no se cumple
o_place:		; Lleva el objeto A al sitio del segundo parametro
	call este_es_el_objeto		;b5b3   ; el objeto
	inc bc			;b5b6
	ex de,hl			;b5b7
	ld a,(bc)			;b5b8
	call o_255_es_aqui		;b5b9   ; un 255 quiere decir la localidad donde se esta
	push af			;b5bc
	ld a,(hl)			;b5bd
	jr o_copyoo_3		;b5be
o_puto:
	call o_255_es_aqui		;b5c0   ; un 255 quiere decir la localidad donde se esta
	push af			;b5c3
	ld a,(0d0e2h)		;b5c4   ; el ultimo nombrado
	jr o_copyoo_2		;b5c7
o_copyfo:		; Un objeto, a donde diga una marca
	ld a,(hl)			;b5c9
	cp 0ffh		;b5ca
	jr nz,o_copyoo_1		;b5cc
	ld d,002h		;b5ce
	jp error_d		;b5d0   ; quita lo que haya en la pila y se vuelve con el error D
o_copyoo:		; Un objeto, a donde este otro
	ld a,(de)			;b5d3   ; el sitio del primero
o_copyoo_1:
	push af			;b5d4
	inc bc			;b5d5   ; el segundo
	ld a,(bc)			;b5d6
	call este_es_el_objeto		;b5d7   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
o_copyoo_2:
	call donde_esta		;b5da   ; donde esta el objeto A
o_copyoo_3:
	cp 0feh		;b5dd   ; se llevaba?
	jr nz,o_copyoo_4		;b5df
	dec (ix+001h)		;b5e1   ; uno menos
o_copyoo_4:
	pop af			;b5e4
	cp 0feh		;b5e5   ; 252 a 255: los que se llevan encima
	jr nz,o_copyoo_5		;b5e7
	inc (ix+001h)		;b5e9   ; uno mas
o_copyoo_5:
	ld (hl),a			;b5ec
	jp orden_hecha		;b5ed   ; con un parametro
o_copyff:		; Una marca, en otra
	ex de,hl			;b5f0
o_copyof:		; Donde esta el objeto, a una marca
	call segunda_marca_1		;b5f1
	jp marca_nueva		;b5f4   ; pone E en la marca A
segunda_marca:		; La marca del segundo parametro
	ex de,hl			;b5f7
segunda_marca_1:
	inc bc			;b5f8
	ld a,(bc)			;b5f9   ; el segundo parametro
	push bc			;b5fa
	ld c,a			;b5fb
	ld b,000h		;b5fc
	ld hl,0d0afh		;b5fe   ; las marcas
	add hl,bc			;b601
	ld a,(de)			;b602   ; donde esta el primero
	ld e,a			;b603
	ld d,c			;b604
	pop bc			;b605
	ret			;b606
o_add:		; Suma una marca a otra
	call segunda_marca		;b607   ; la marca del segundo parametro
	jp o_plus_1		;b60a
o_sub:		; Resta una marca de otra
	call segunda_marca		;b60d   ; la marca del segundo parametro
	jp o_minus_1		;b610
o_listobj:		; Lista lo que hay aqui
	ld d,(ix+026h)		;b613   ; la 38: la localidad
	set 1,(ix-001h)		;b616   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	call lista_objetos		;b61a   ; "Aqui hay
	jp orden_hecha_0		;b61d   ; sin el
o_extern:
	push bc			;b620
	call rutina_externa		;b621   ; la orden EXTERN llama aqui
	pop bc			;b624
	jp orden_hecha		;b625   ; con un parametro
o_beep:		; Aqui no suena
	jp orden_hecha		;b628   ; con un parametro
o_paper:
	call color_de_la_tabla		;b62b   ; el color A de la tabla de los dibujos
	rlca			;b62e
	rlca			;b62f
	rlca			;b630
	rlca			;b631
	and 0f0h		;b632
	ld e,00fh		;b634
	jr o_ink_1		;b636
o_ink:
	call color_de_la_tabla		;b638   ; el color A de la tabla de los dibujos
	ld e,0f0h		;b63b
o_ink_1:
	ld d,a			;b63d
	ld a,(0d09ah)		;b63e   ; los colores de la ventana
	and e			;b641
	or d			;b642
	ld (0d09ah),a		;b643   ; guarda los colores de la ventana
	ld (0cf9ch),a		;b646   ; guarda el color y su mascara
	jp orden_hecha		;b649   ; con un parametro
o_border:
	and 00fh		;b64c
	call pon_borde		;b64e   ; el borde, de color A
	jp orden_hecha		;b651   ; con un parametro
color_de_la_tabla:		; El color A de la tabla de los dibujos
	and 00fh		;b654
	ld e,a			;b656
	ld d,000h		;b657
	ld hl,(0aff9h)		;b659   ; los colores
	inc hl			;b65c
	add hl,de			;b65d   ; detras del cero
	ld a,(hl)			;b65e
	ret			;b65f
o_parse:		; Lee lo que se le ha dicho a otro personaje
	push bc			;b660
	call lee_entre_comillas		;b661   ; PARSE
	pop bc			;b664
	jp c,condicion_cierta		;b665
	set 4,(ix-001h)		;b668   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp condicion_falsa		;b66c   ; no se cumple
o_listat:		; Lista lo que hay en el sitio A
	call o_255_es_aqui		;b66f   ; un 255 quiere decir la localidad donde se esta
	ld d,a			;b672
	res 1,(ix-001h)		;b673   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	call lista_objetos		;b677   ; "Aqui hay
	jp orden_hecha		;b67a   ; con un parametro
o_process:		; Ejecuta el proceso A y vuelve
	inc bc			;b67d
	ld hl,00107h		;b67e   ; cuantos procesos hay
	cp (hl)			;b681
	jr nc,error_6		;b682   ; no hay tantos
	cp 003h		;b684
	jr c,error_6		;b686
	call sitio_del_proceso		;b688   ; donde empieza
	ex af,af'			;b68b
	ld a,(0cfech)		;b68c   ; cuantos procesos hay abiertos
	inc a			;b68f   ; uno mas abierto
	ld (0cfech),a		;b690   ; guarda cuantos procesos hay abiertos
	cp 00ah		;b693
	jp z,error_3		;b695
	push bc			;b698
	ld de,(0cfedh)		;b699   ; el proceso de ahora
	ld d,000h		;b69d
	push de			;b69f
	ex af,af'			;b6a0
	ld (0cfedh),a		;b6a1   ; guarda el proceso de ahora
	jp fila_siguiente		;b6a4   ; la fila siguiente del proceso
error_6:
	ld d,006h		;b6a7
	jp error_d		;b6a9   ; quita lo que haya en la pila y se vuelve con el error D
o_redo:		; El mismo proceso, desde el principio
	pop hl			;b6ac
	ld a,(0cfedh)		;b6ad   ; el proceso de ahora
	call sitio_del_proceso		;b6b0   ; donde empieza el proceso A
	jp fila_siguiente		;b6b3   ; la fila siguiente del proceso
o_mode:
	and 007h		;b6b6
	ld e,a			;b6b8
	ld a,(0d0a5h)		;b6b9   ; como escribe la ventana
	and 0f8h		;b6bc   ; los tres bits de abajo, el juego de letras
	or e			;b6be
	ld (0d0a5h),a		;b6bf   ; guarda como escribe la ventana
	jp orden_hecha		;b6c2   ; con un parametro
o_time:
	ld (0d0dfh),a		;b6c5   ; guarda el tiempo para escribir
	inc bc			;b6c8
	ld a,(bc)			;b6c9
	ld e,a			;b6ca
	ld d,0f8h		;b6cb
	jr junta_bits		;b6cd
o_prompt:
	ld (0d0d9h),a		;b6cf   ; guarda que mensaje pide la orden
	jp orden_hecha		;b6d2   ; con un parametro
o_graphic:
	rlca			;b6d5
	rlca			;b6d6
	ld e,a			;b6d7
	inc bc			;b6d8
	ld a,(bc)			;b6d9
	or e			;b6da
	rlca			;b6db
	rlca			;b6dc
	rlca			;b6dd
	and 078h		;b6de
	ld e,a			;b6e0
	ld a,(0d0cch)		;b6e1   ; bits 3 a 6 de la marca 29
	and 087h		;b6e4
	or e			;b6e6
	ld (0d0cch),a		;b6e7   ; guarda la marca 29, los dibujos
	jp orden_hecha		;b6ea   ; con un parametro
o_ability:
	ld (0d0d4h),a		;b6ed   ; guarda cuantos objetos caben
	inc bc			;b6f0
	ld a,(bc)			;b6f1
	ld (0d0e3h),a		;b6f2   ; guarda la fuerza
	jp orden_hecha		;b6f5   ; con un parametro
o_input:
	ld (0d0d8h),a		;b6f8   ; guarda la ventana donde se escribe
	inc bc			;b6fb
	ld a,(bc)			;b6fc
	rlca			;b6fd
	rlca			;b6fe
	rlca			;b6ff
	ld e,a			;b700
	ld d,0c7h		;b701
junta_bits:
	ld a,(0d0e0h)		;b703   ; como se cuenta el tiempo
	xor e			;b706
	and d			;b707
	xor e			;b708
	ld (0d0e0h),a		;b709   ; guarda como se cuenta el tiempo
	jp orden_hecha		;b70c   ; con un parametro
o_picture:		; Pinta el dibujo A en su ventana
	ld e,a			;b70f
	ld a,(0affdh)		;b710   ; cuantos dibujos hay
	cp e			;b713   ; no hay tantos dibujos
	ld d,008h		;b714
	jp c,error_d		;b716
	jp z,error_d		;b719
	push bc			;b71c
	call suelta_la_palabra		;b71d   ; escribe la palabra que estaba esperando
	ld a,(0d0a5h)		;b720   ; los apunta
	push af			;b723
	res 6,(ix-00ah)		;b724   ; sin partir palabras
	set 7,(ix-004h)		;b728   ; de fuera de las localidades
	call pinta_dibujo		;b72c   ; el dibujo E
	pop af			;b72f
	ld (0d0a5h),a		;b730   ; guarda como escribe la ventana
	pop bc			;b733
	jp orden_hecha		;b734   ; con un parametro
o_saveat:
	push bc			;b737
	call suelta_la_palabra		;b738   ; escribe la palabra que estaba esperando
	res 5,(ix-00ah)		;b73b   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 7,(ix-00ah)		;b73f   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld hl,(0d0a3h)		;b743   ; donde esta el cursor
	ld (0d098h),hl		;b746   ; guarda el cursor guardado
	jr pon_el_cursor_1		;b749
o_backat:
	push bc			;b74b
	call suelta_la_palabra		;b74c   ; escribe la palabra que estaba esperando
	res 5,(ix-00ah)		;b74f   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 7,(ix-00ah)		;b753   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld de,(0d098h)		;b757   ; el cursor guardado
pon_el_cursor:
	call mueve_el_cursor		;b75b   ; lleva el cursor a la fila D y la columna E, si caen dentro
pon_el_cursor_1:
	pop bc			;b75e
	jp orden_hecha_0		;b75f   ; sin el
o_printat:		; Lleva el cursor a esa fila y esa columna
	push bc			;b762
	call suelta_la_palabra		;b763   ; escribe la palabra que estaba esperando
	res 5,(ix-00ah)		;b766   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 7,(ix-00ah)		;b76a   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	pop hl			;b76e
	ld a,(0d0a1h)		;b76f   ; la primera fila
	add a,(hl)			;b772   ; la fila
	ld d,a			;b773
	inc hl			;b774
	ld a,(0d0a2h)		;b775   ; la primera columna
	add a,(hl)			;b778   ; la columna
	ld e,a			;b779
	push hl			;b77a
	call mueve_el_cursor		;b77b   ; lleva el cursor a la fila D y la columna E, si caen dentro
	pop bc			;b77e
	jp orden_hecha		;b77f   ; con un parametro
o_window:		; Escribe en la ventana A
	push bc			;b782
	call pon_ventana		;b783   ; la ventana A
	pop bc			;b786
	jp orden_hecha		;b787   ; con un parametro
o_winat:		; Donde empieza la ventana
	cp 018h		;b78a   ; 24 filas
	jr c,o_winat_1		;b78c
	xor a			;b78e
o_winat_1:
	ld (0d0a1h),a		;b78f   ; guarda la primera fila
	inc bc			;b792
	push bc			;b793
	ld a,(bc)			;b794
	cp 02ah		;b795   ; 42 columnas
	jr c,o_winat_2		;b797
	xor a			;b799
o_winat_2:
	ld (0d0a2h),a		;b79a   ; guarda la primera columna
	jr o_winsize_1		;b79d
o_winsize:		; Lo que mide
	dec a			;b79f
	ld (0d0a0h),a		;b7a0   ; guarda las filas de la ventana
	inc bc			;b7a3
	push bc			;b7a4
	ld a,(bc)			;b7a5
	ld (0d09fh),a		;b7a6   ; guarda las columnas de la ventana
o_winsize_1:
	call recorta_la_ventana		;b7a9   ; que la ventana no se salga de la pantalla
	call cursor_al_principio		;b7ac   ; lleva el cursor a la esquina de la ventana
	pop bc			;b7af
	jp orden_hecha		;b7b0   ; con un parametro
o_notdone:
	res 2,(ix-001h)		;b7b3   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp orden_hecha_0		;b7b7   ; sin el
o_doall:		; Repite la orden con cada objeto de un sitio
	call o_255_es_aqui		;b7ba   ; un 255 quiere decir la localidad donde se esta
	ld (0d0e1h),a		;b7bd   ; guarda el sitio del DOALL
	ld a,(0cff0h)		;b7c0   ; el objeto de DOALL; 0, no hay
	or a			;b7c3   ; un DOALL dentro de otro: error
	ld d,004h		;b7c4
	jp nz,error_d		;b7c6
	pop hl			;b7c9
	res 4,(ix-001h)		;b7ca   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
doall_siguiente:		; El objeto siguiente de los que hay en ese sitio
	push bc			;b7ce
	push hl			;b7cf
	ld de,0ff00h		;b7d0   ; 255 y 0: la senial de DOALL
	push de			;b7d3
	push hl			;b7d4
	push bc			;b7d5
	ld a,(0cff0h)		;b7d6   ; el objeto de DOALL; 0, no hay
	ld e,a			;b7d9   ; el objeto
doall_siguiente_1:
	ld a,(0d0e1h)		;b7da   ; el sitio
	call busca_nombre		;b7dd   ; el objeto siguiente que se llame asi
	jr nc,doall_siguiente_4		;b7e0   ; no quedan mas
	ld (0d0d1h),a		;b7e2   ; guarda el primer nombre
	cp (ix+02ch)		;b7e5   ; menos el que se haya exceptuado
	inc hl			;b7e8
	ld a,(hl)			;b7e9   ; su adjetivo
	ld (0d0d2h),a		;b7ea   ; para el que venga despues
	jr nz,doall_siguiente_3		;b7ed
	ld a,(0d0dch)		;b7ef   ; su adjetivo
	cp 0ffh		;b7f2
	jr z,doall_siguiente_2		;b7f4
	cp (hl)			;b7f6
	jr nz,doall_siguiente_3		;b7f7
doall_siguiente_2:
	pop hl			;b7f9
	jr doall_siguiente_1		;b7fa
doall_siguiente_3:
	ld a,e			;b7fc
	ld (0cff0h),a		;b7fd   ; guarda el objeto de DOALL; 0, no hay
	dec a			;b800
	call este_es_el_objeto		;b801   ; el objeto, como si se hubiera nombrado
	pop de			;b804
	pop bc			;b805
	jp orden_hecha		;b806   ; con un parametro
doall_siguiente_4:
	xor a			;b809
	ld (0cff0h),a		;b80a   ; ya no hay DOALL
	pop bc			;b80d
	pop hl			;b80e
	pop hl			;b80f
	pop hl			;b810
	pop hl			;b811
	jp se_acaba_el_proceso		;b812   ; vuelve al que lo llamo, o a DOALL
o_weigh:		; El peso del objeto A, en otra marca
	ex af,af'			;b815
	call segunda_marca_1		;b816
	push hl			;b819
	call peso_de_objeto		;b81a   ; lo que pesa el objeto L, con lo que lleve dentro
	ld a,h			;b81d
	pop hl			;b81e
	jp marca_nueva		;b81f   ; pone E en la marca A
o_weight:
	ld d,a			;b822
	call peso_que_llevas		;b823   ; en H, lo que pesan los objetos que llevas y los puestos
	jp marca_nueva		;b826   ; pone E en la marca A
o_random:		; Un numero al azar en la marca A
	push hl			;b829
	call al_azar		;b82a   ; un numero de 1 a 100 en H
	ld d,a			;b82d
	ld a,h			;b82e
	pop hl			;b82f
	jp marca_nueva		;b830   ; pone E en la marca A
o_autop:		; Mete en A lo que nombra la orden
	call busca_lo_que_llevas		;b833   ; busca el objeto entre lo que llevas
	jp z,no_lo_tienes		;b836
	dec bc			;b839
o_putin:		; Mete el objeto A en otro
	call este_es_el_objeto		;b83a   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld a,(de)			;b83d
	cp 0fdh		;b83e   ; puesto?
	ld l,018h		;b840
	jp z,dice_y_acaba		;b842
	ld l,031h		;b845
	cp (ix+026h)		;b847   ; esta aqui?
	jp z,dice_y_acaba		;b84a
	cp 0feh		;b84d   ; se lleva encima?
	ld l,01ch		;b84f
	jp nz,dice_y_acaba		;b851
	inc bc			;b854   ; el otro objeto
	ld a,(bc)			;b855
	ld (de),a			;b856
	dec (ix+001h)		;b857   ; uno menos
	ld l,02ch		;b85a   ; "en"
	call dice_el_sitio		;b85c   ; escribe el mensaje L y el nombre del objeto A
	jp dice_y_sigue		;b85f   ; dice el mensaje L y sigue
o_autot:		; Saca de A lo que nombra la orden
	push bc			;b862
	ld bc,0fefdh		;b863
	call busca_en_dos_sitios_2		;b866
	jr nz,o_autot_1		;b869
	ld a,(0d0d5h)		;b86b   ; aqui
	ld b,a			;b86e
	call busca_en_dos_sitios_1		;b86f
o_autot_1:
	pop bc			;b872
	jr nz,o_autot_2		;b873
	ld a,(bc)			;b875
	jr c,o_takeout_2		;b876
	jp no_lo_tienes_1		;b878
o_autot_2:
	dec bc			;b87b
o_takeout:		; Saca el objeto A de otro
	call este_es_el_objeto		;b87c   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	inc bc			;b87f
	ld a,(bc)			;b880
	ld h,a			;b881
	ld a,(de)			;b882
	ld l,019h		;b883
	cp 0fdh		;b885
	jp nc,dice_y_acaba		;b887
	cp h			;b88a   ; esta dentro?
	jr nz,o_takeout_1		;b88b
	ld a,h			;b88d
	push de			;b88e
	call donde_esta		;b88f   ; donde esta ese
	pop de			;b892
	cp 0fdh		;b893
	jp nc,coge_si_cabe		;b895
	jp mira_lo_que_pesa		;b898   ; mira si se puede con el
o_takeout_1:
	ld l,02dh		;b89b
	cp (ix+026h)		;b89d   ; la 38: la localidad
	ld a,h			;b8a0
	jr z,o_takeout_3		;b8a1   ; "en" o "de"
o_takeout_2:
	ld l,034h		;b8a3
o_takeout_3:
	call dice_el_sitio		;b8a5   ; escribe el mensaje L y el nombre del objeto A
	jp dice_y_acaba		;b8a8   ; el mensaje del sistema L, y se acaba
dice_el_sitio:		; Escribe el mensaje L y el nombre del objeto A
	push af			;b8ab
	call mensaje_del_sistema		;b8ac   ; el mensaje del sistema L
	pop af			;b8af
	set 4,(ix-003h)		;b8b0   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, el nombre del objeto, en minusculas
	call nombre_del_objeto		;b8b4   ; escribe el nombre del objeto A cambiando "un" por "el"
	ld l,033h		;b8b7
	ret			;b8b9
o_whato:		; Busca el objeto que nombra la orden
	push bc			;b8ba
	ld b,0fdh		;b8bb
	call busca_en_dos_sitios		;b8bd   ; busca el objeto que nombra la orden, por orden de sitios
	pop bc			;b8c0
	jp orden_hecha_0		;b8c1   ; sin el
o_reset:		; Los objetos, a su sitio
	ld hl,0d1afh		;b8c4   ; donde esta cada objeto
	ld de,(00118h)		;b8c7   ; donde empieza cada objeto
	ld c,(ix+026h)		;b8cb   ; la 38: la localidad
	ld (0d0d5h),a		;b8ce   ; guarda la localidad
	ld b,a			;b8d1
o_reset_1:
	ld a,(hl)			;b8d2
	cp 0fdh		;b8d3
	jr nc,o_reset_3		;b8d5   ; encima o puesto se quedan
	push hl			;b8d7
	ld hl,00103h		;b8d8   ; cuantos objetos hay
	cp (hl)			;b8db
	call c,peso_de_objeto_1		;b8dc
	pop hl			;b8df
	jr c,o_reset_3		;b8e0
	cp c			;b8e2   ; estaba aqui? se lleva alla
	ld a,b			;b8e3
	jr z,o_reset_2		;b8e4
	ld a,(de)			;b8e6
o_reset_2:
	ld (hl),a			;b8e7
o_reset_3:
	inc hl			;b8e8
	inc de			;b8e9
	ld a,(de)			;b8ea
	inc a			;b8eb
	jp z,o_desc		;b8ec
	jr o_reset_1		;b8ef
o_notdone_2:
	res 4,(ix-001h)		;b8f1   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	pop hl			;b8f5
	jp se_acaba_el_proceso		;b8f6   ; vuelve al que lo llamo, o a DOALL
o_move:		; Lleva la marca A por la conexion del verbo
	push bc			;b8f9
	ld a,(hl)			;b8fa
	push hl			;b8fb
	ld hl,00104h		;b8fc   ; cuantas localidades hay
	cp (hl)			;b8ff
	call c,busca_conexion		;b900   ; C, la hay
	pop hl			;b903
	pop bc			;b904
	jp nc,condicion_falsa		;b905
	ld (hl),a			;b908
	jp orden_hecha		;b909   ; con un parametro
o_end:		; Se acaba: otra partida, o al BASIC
	ld l,00dh		;b90c   ; "vas a jugar otra vez?"
	call edita_linea		;b90e   ; pide una linea al jugador, con el mensaje L
	ld a,(hl)			;b911
	ld l,01fh		;b912   ; la "N"
	call sitio_del_sistema		;b914   ; el mensaje del sistema L
	cpl			;b917
	cp (hl)			;b918
	jp nz,otra_partida		;b919   ; si: otra partida
	ld l,00eh		;b91c   ; "adios"
	call mensaje_del_sistema		;b91e   ; el mensaje del sistema L
	call suelta_la_palabra		;b921   ; escribe la palabra que estaba esperando
	call con_la_bios		;b924   ; pone la BIOS
	ld a,032h		;b927   ; un segundo
o_end_1:
	call un_halt		;b929   ; espera una interrupcion
	dec a			;b92c
	jr nz,o_end_1		;b92d
	rst 0			;b92f   ; y al BASIC
o_ramsave:		; Guarda la partida en la memoria
	ld de,0d2afh		;b930   ; la partida guardada en la memoria
	set 0,(ix-003h)		;b933   ; ya hay algo guardado
	push bc			;b937
	ld hl,0d0afh		;b938   ; las marcas
	ld bc,00200h		;b93b   ; las 256 marcas y los objetos
	jr copia_objetos_1		;b93e
o_ramload:		; Vuelve a la guardada, hasta la marca A
	bit 0,(ix-003h)		;b940   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, el nombre del objeto, en minusculas
	jr nz,o_ramload_1		;b944
	res 2,(ix-001h)		;b946   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp condicion_falsa		;b94a   ; no se cumple
o_ramload_1:
	inc bc			;b94d
	push bc			;b94e
	ld hl,0d2afh		;b94f   ; la partida guardada en la memoria
	ld de,0d0afh		;b952   ; las marcas
	ld c,a			;b955   ; hasta la marca que diga
	ld b,000h		;b956
	inc bc			;b958
	ldir		;b959
copia_objetos:		; Copia los 256 sitios de los objetos
	ld hl,0d3afh		;b95b   ; los objetos de esa partida
	ld de,0d1afh		;b95e   ; donde esta cada objeto
	ld bc,00100h		;b961
copia_objetos_1:
	ldir		;b964   ; copia 256 bytes
	pop bc			;b966
	jp orden_hecha_0		;b967   ; sin el
o_save:		; Graba la partida
	push bc			;b96a
	ld hl,(0cfb7h)		;b96b   ; a donde volver si hay un error; 0, al principio
	push hl			;b96e
	ld hl,lb98bh		;b96f   ; si falla, aqui se sigue
	ld (0cfb7h),hl		;b972   ; guarda a donde volver si hay un error; 0, al principio
	call pide_el_nombre		;b975   ; pide el nombre del fichero y lo apunta en su ficha
	res 6,(ix-004h)		;b978   ; bit 6, sin (mas...); 7, dibujo pedido
	ld l,03dh		;b97c   ; "prepara la cinta"
	call mensaje_del_sistema		;b97e   ; el mensaje del sistema L
	call lee_tecla		;b981   ; espera una tecla
	set 6,(ix-004h)		;b984   ; bit 6, sin (mas...); 7, dibujo pedido
	call graba		;b988   ; graba la partida en la cinta
L_B98B:
	pop hl			;b98b
	ld (0cfb7h),hl		;b98c   ; guarda a donde volver si hay un error; 0, al principio
	pop bc			;b98f
	jp orden_hecha_0		;b990   ; sin el
o_load:		; Carga una partida
	push bc			;b993
	call pide_el_nombre		;b994   ; pide el nombre del fichero y lo apunta en su ficha
	call carga		;b997   ; carga la partida de la cinta
	res 2,(ix-001h)		;b99a   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	pop bc			;b99e
	jp orden_hecha_0		;b99f   ; sin el
pide_el_nombre:		; Pide el nombre del fichero y lo apunta en su ficha
	ld l,03ch		;b9a2
	call edita_linea		;b9a4   ; pide una linea al jugador, con el mensaje L
	ld de,0b9d0h		;b9a7
	ld bc,00008h		;b9aa
pide_el_nombre_1:
	ld a,(hl)			;b9ad
	cp 00dh		;b9ae   ; RETURN
	jr z,pide_el_nombre_2		;b9b0
	cp 020h		;b9b2
	jr z,pide_el_nombre_2		;b9b4
	ldi		;b9b6
	jp pe,pide_el_nombre_1		;b9b8
	jr pide_el_nombre_4		;b9bb
pide_el_nombre_2:
	ex de,hl			;b9bd
pide_el_nombre_3:
	ld (hl),020h		;b9be   ; con espacios
	inc hl			;b9c0
	dec c			;b9c1
	jr nz,pide_el_nombre_3		;b9c2
pide_el_nombre_4:
	ld iy,0b9c9h		;b9c4
	ret			;b9c8

; ----------------------------------------------------------------------
; DATOS ficha_de_cinta: "TJG" (Tim Gilberts, el autor), 0x200 bytes desde
;   0xD0AF
;   0xb9c9..0xb9d0  (7 bytes)
DATA_ficha_de_cinta:
	defb 054h,04ah,047h,000h,002h,0afh,0d0h	; b9c9

; ----------------------------------------------------------------------
; DATOS nombre_de_fichero: "DAADV1.0", hasta que se pide otro
;   0xb9d0..0xb9d8  (8 bytes)
DATA_nombre_de_fichero:
	defb 044h,041h,041h,044h,056h,031h,02eh,030h	; b9d0  DAADV1.0

; ----------------------------------------------------------------------
; DATOS tabla_de_ordenes: Las 109 rutinas, por su numero
;   0xb9d8..0xbab2  (218 bytes)
DATA_tabla_de_ordenes:
	defw 0b2b5h,0b2bch,0b2c3h,0b2cch,0b2d5h,0b2e1h,0b2edh,0b2f4h	; b9d8
	defw 0b2fbh,0b302h,0b309h,0b311h,0b317h,0b320h,0b338h,0b33fh	; b9e8
	defw 0b348h,0b350h,0b364h,0b367h,0b36fh,0b90ch,0b38bh,0b393h	; b9f8
	defw 0b397h,0b96ah,0b993h,0b39fh,0b3c5h,0b3d5h,0b3dbh,0b3f3h	; ba08
	defw 0b452h,0b4b0h,0b47ah,0b4e0h,0b4e8h,0b4f2h,0b4f7h,0b48fh	; ba18
	defw 0b404h,0b458h,0b4bch,0b522h,0b532h,0b53eh,0b5b3h,0b552h	; ba28
	defw 0b556h,0b561h,0b56bh,0b576h,0b58eh,0b593h,0b506h,0b599h	; ba38
	defw 0b5f1h,0b5d3h,0b5c9h,0b5f0h,0b613h,0b620h,0b930h,0b940h	; ba48
	defw 0b628h,0b62bh,0b638h,0b64ch,0b355h,0b35ah,0b35fh,0b607h	; ba58
	defw 0b60dh,0b660h,0b66fh,0b67dh,0b327h,0b4fbh,0b782h,0b32ch	; ba68
	defw 0b333h,0b6b6h,0b78ah,0b6c5h,0b70fh,0b7bah,0b6cfh,0b6d5h	; ba78
	defw 0b5a6h,0b815h,0b83ah,0b87ch,0b7b3h,0b6edh,0b822h,0b829h	; ba88
	defw 0b6f8h,0b737h,0b74bh,0b762h,0b8bah,0b8c4h,0b5c0h,0b8f1h	; ba98
	defw 0b833h,0b862h,0b8f9h,0b79fh,0b6ach	; baa8

; ======================================================================
; CODIGO 0xbab2..0xbfbe  (1292 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== OBJETOS =====
; ----------------------------------------------------------------------
peso_que_llevas:		; En H, lo que pesan los objetos que llevas y los puestos
	xor a			;bab2
	push hl			;bab3
	push de			;bab4
	push bc			;bab5
	ld bc,(00102h)		;bab6   ; la palabra vacia
	ld c,a			;baba
	ld de,0d1afh		;babb   ; donde esta cada objeto
peso_que_llevas_1:
	push af			;babe
	ld a,(de)			;babf
	cp 0fdh		;bac0   ; encima o puesto
	ld l,c			;bac2
	ld h,000h		;bac3
	call nc,peso_de_objeto_2		;bac5   ; con lo que tenga dentro
	pop af			;bac8
	add a,h			;bac9
	jr nc,peso_que_llevas_2		;baca
	ld a,0ffh		;bacc
	jr peso_que_llevas_3		;bace
peso_que_llevas_2:
	inc c			;bad0
	inc de			;bad1   ; el siguiente
	djnz peso_que_llevas_1		;bad2
peso_que_llevas_3:
	pop bc			;bad4
	pop de			;bad5
	pop hl			;bad6
	ret			;bad7
peso_de_objeto:		; Lo que pesa el objeto L, con lo que lleve dentro
	ex af,af'			;bad8   ; en A', cuantos van uno dentro de otro
peso_de_objeto_1:
	ld l,a			;bad9
peso_de_objeto_2:
	ex de,hl			;bada
	xor a			;badb
	ld d,a			;badc
	ex af,af'			;badd
	call pesa_con_lo_de_dentro		;bade
	ex de,hl			;bae1
	ld a,l			;bae2
	ret			;bae3
pesa_con_lo_de_dentro:
	push hl			;bae4
	push de			;bae5
	push bc			;bae6
	call ficha_del_peso		;bae7   ; el peso y las clases del objeto E
	and 07fh		;baea   ; seis bits
	add a,0c0h		;baec
	res 6,a		;baee
	res 7,a		;baf0
	jr nc,pesa_con_lo_de_dentro_4		;baf2
	and 03fh		;baf4
	jr z,pesa_con_lo_de_dentro_3		;baf6   ; pesa cero, y no cuenta lo de dentro
	ex af,af'			;baf8
	inc a			;baf9
	cp 00ah		;bafa   ; diez como mucho
	jr z,pesa_con_lo_de_dentro_2		;bafc
	ex af,af'			;bafe
	ld bc,(00102h)		;baff   ; la palabra vacia
	ld c,e			;bb03
	ld e,000h		;bb04
	ld d,a			;bb06
	ld hl,0d1afh		;bb07   ; donde esta cada objeto
pesa_con_lo_de_dentro_1:
	ld a,(hl)			;bb0a   ; donde esta cada uno
	cp c			;bb0b   ; lo que hay dentro
	call z,pesa_con_lo_de_dentro		;bb0c
	inc hl			;bb0f
	inc e			;bb10
	djnz pesa_con_lo_de_dentro_1		;bb11
	ex af,af'			;bb13
pesa_con_lo_de_dentro_2:
	dec a			;bb14
	ex af,af'			;bb15
	ld a,d			;bb16
pesa_con_lo_de_dentro_3:
	scf			;bb17
pesa_con_lo_de_dentro_4:
	pop bc			;bb18
	pop de			;bb19
	pop hl			;bb1a
	push af			;bb1b
	add a,d			;bb1c   ; con el tope en 255
	ld d,a			;bb1d
	jr nc,pesa_con_lo_de_dentro_5		;bb1e
	ld d,0ffh		;bb20
pesa_con_lo_de_dentro_5:
	pop af			;bb22
	ret			;bb23
o_255_es_aqui:		; Un 255 quiere decir la localidad donde se esta
	cp 0ffh		;bb24
	ret nz			;bb26
	ld a,(0d0d5h)		;bb27   ; la localidad
	ret			;bb2a
se_puede_poner:		; C, el objeto se puede poner
	push de			;bb2b
	ld e,(ix+033h)		;bb2c   ; la 51: el ultimo objeto
	call ficha_del_peso		;bb2f   ; el peso y las clases del objeto E
	pop de			;bb32
	ld l,028h		;bb33
	rlca			;bb35
	ret			;bb36
ficha_del_peso:		; El peso y las clases del objeto E
	ld d,000h		;bb37
	ld hl,(0011ch)		;bb39   ; el peso de cada objeto
	add hl,de			;bb3c
	ld a,(hl)			;bb3d
	ret			;bb3e
donde_esta:		; Donde esta el objeto A
	ld e,a			;bb3f
	ld d,000h		;bb40
donde_esta_1:
	ld hl,0d1afh		;bb42   ; donde esta cada objeto
	add hl,de			;bb45
	ld a,(hl)			;bb46
	ret			;bb47
busca_lo_que_llevas:		; Busca el objeto entre lo que llevas; Z, no
	push bc			;bb48
	ld b,0fdh		;bb49
	call busca_en_dos_sitios		;bb4b   ; busca el objeto que nombra la orden, por orden de sitios
	pop bc			;bb4e
	ld l,01ch		;bb4f
	ret			;bb51
busca_en_dos_sitios:		; Busca el objeto que nombra la orden, por orden de sitios
	ld a,0feh		;bb52
busca_en_dos_sitios_1:
	ld c,(ix+026h)		;bb54   ; la 38: la localidad
busca_en_dos_sitios_2:
	ld (0d0e2h),a		;bb57   ; guarda el ultimo objeto
	ld a,(0d0d1h)		;bb5a   ; el primer nombre
	inc a			;bb5d
	scf			;bb5e
	jr z,busca_en_dos_sitios_3		;bb5f   ; 255: no se ha nombrado ninguno
	push bc			;bb61
	ld b,(ix+033h)		;bb62   ; la 51: el ultimo objeto
	call busca_en_un_sitio		;bb65   ; busca el objeto en el sitio B
	jr c,busca_en_dos_sitios_4		;bb68
	pop bc			;bb6a
	call busca_en_un_sitio		;bb6b   ; busca el objeto en el sitio B
	jr c,busca_en_dos_sitios_5		;bb6e
	ld b,c			;bb70
	call busca_en_un_sitio		;bb71   ; busca el objeto en el sitio B
	jr c,busca_en_dos_sitios_5		;bb74
	ld b,0ffh		;bb76
	call busca_en_un_sitio		;bb78   ; busca el objeto en el sitio B
	jr c,busca_en_dos_sitios_6		;bb7b
busca_en_dos_sitios_3:
	ld a,0ffh		;bb7d   ; en ningun sitio
	jr este_es_el_objeto		;bb7f   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
busca_en_dos_sitios_4:
	pop bc			;bb81   ; esta
busca_en_dos_sitios_5:
	or a			;bb82
busca_en_dos_sitios_6:
	dec hl			;bb83
	ex de,hl			;bb84
	dec hl			;bb85
	ld a,l			;bb86
	jr este_es_el_objeto		;bb87   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
busca_en_un_sitio:		; Busca el objeto en el sitio B; C, esta
	ld e,000h		;bb89
busca_en_un_sitio_1:
	call busca_nombre_1		;bb8b
	ret nc			;bb8e
	call mismo_adjetivo		;bb8f   ; mira que el adjetivo coincida
	pop hl			;bb92
	jr nz,busca_en_un_sitio_1		;bb93
	scf			;bb95
	ret			;bb96
mismo_adjetivo:		; Mira que el adjetivo coincida; Z, si
	cp (ix+022h)		;bb97   ; la 34: el primer nombre
	ret nz			;bb9a
	ld a,(0d0d2h)		;bb9b   ; su adjetivo
	cp 0ffh		;bb9e
	ret z			;bba0
	inc hl			;bba1
	cp (hl)			;bba2
	ret			;bba3
este_es_el_objeto:		; Apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	push af			;bba4
	push hl			;bba5
	push de			;bba6
	ld hl,00000h		;bba7
	ld (0d0e5h),hl		;bbaa   ; guarda donde esta el objeto
	ld (0d0e7h),hl		;bbad   ; guarda si guarda cosas y si se puede poner
	ld e,a			;bbb0
	ld (0d0e2h),a		;bbb1   ; guarda el ultimo objeto
	cp 0ffh		;bbb4
	jr z,este_es_el_objeto_1		;bbb6
	ld hl,00103h		;bbb8   ; cuantos objetos hay
	cp (hl)			;bbbb   ; no hay tantos: error
	jr nc,este_es_el_objeto_2		;bbbc
	call ficha_del_peso		;bbbe   ; el peso y las clases del objeto E
	rla			;bbc1   ; el bit 7: se puede poner
	rr (ix+039h)		;bbc2   ; la 57: 128, se puede poner
	rla			;bbc6   ; el 6: guarda cosas
	rr (ix+038h)		;bbc7   ; la 56: 128, guarda cosas
	call donde_esta_1		;bbcb
	ld (0d0e5h),a		;bbce   ; guarda donde esta el objeto
	ex de,hl			;bbd1
	call peso_de_objeto_2		;bbd2
	ld (ix+037h),h		;bbd5   ; la 55: lo que pesa
este_es_el_objeto_1:
	pop de			;bbd8
	pop hl			;bbd9
	pop af			;bbda
	ret			;bbdb
este_es_el_objeto_2:
	pop de			;bbdc
	pop hl			;bbdd
	pop af			;bbde
	pop af			;bbdf
	ld d,000h		;bbe0
	jp error_d		;bbe2   ; quita lo que haya en la pila y se vuelve con el error D
busca_nombre:		; El objeto siguiente que se llame asi; C, lo hay
	ld b,a			;bbe5
busca_nombre_1:
	ld hl,0d1afh		;bbe6   ; donde esta cada objeto
	ld d,000h		;bbe9
	add hl,de			;bbeb
busca_nombre_2:
	ld a,(00103h)		;bbec   ; cuantos objetos hay
	cp e			;bbef
	ret z			;bbf0
	ld a,b			;bbf1
	inc de			;bbf2
	cp 0ffh		;bbf3
	jr z,busca_nombre_3		;bbf5
	cp (hl)			;bbf7
busca_nombre_3:
	inc hl			;bbf8
	jr nz,busca_nombre_2		;bbf9
	ex (sp),hl			;bbfb
	push hl			;bbfc
	push de			;bbfd
	dec e			;bbfe
	ld hl,(0011ah)		;bbff   ; el nombre de cada objeto
	add hl,de			;bc02
	add hl,de			;bc03
	ld a,(hl)			;bc04
	cp 0ffh		;bc05
	pop de			;bc07
	ret c			;bc08   ; sin adjetivo, vale
	pop hl			;bc09
	ex (sp),hl			;bc0a
	jr busca_nombre_2		;bc0b
lista_objetos:		; "Aqui hay...", con comas y una "y" al final
	push bc			;bc0d
	ld bc,00000h		;bc0e
	push bc			;bc11
	res 7,(ix+035h)		;bc12   ; la 53: como se listan los objetos
	set 4,(ix-003h)		;bc16   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, el nombre del objeto, en minusculas
lista_objetos_1:
	ld hl,0d1afh		;bc1a   ; donde esta cada objeto
	add hl,bc			;bc1d   ; donde esta el objeto C
	ld a,(hl)			;bc1e
	cp 0ffh		;bc1f   ; se acabaron
	jr z,uno_de_la_lista_3		;bc21
	cp d			;bc23   ; es del sitio que se lista?
	jr nz,lista_objetos_4		;bc24
	ld h,c			;bc26
	ld l,000h		;bc27
	ex (sp),hl			;bc29
	push hl			;bc2a
	pop af			;bc2b
	bit 7,(ix+035h)		;bc2c   ; el primero?
	jr nz,lista_objetos_3		;bc30
	set 7,(ix+035h)		;bc32   ; la 53: como se listan los objetos
	bit 1,(ix-001h)		;bc36   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr z,lista_objetos_2		;bc3a   ; "aqui hay", si toca
	ld l,001h		;bc3c
	call mensaje_del_sistema		;bc3e   ; el mensaje del sistema L
	bit 6,(ix+035h)		;bc41   ; la 53: como se listan los objetos
	call z,salto_de_linea		;bc45   ; en columna o seguidos
lista_objetos_2:
	ex (sp),hl			;bc48
	ld l,001h		;bc49
	ex (sp),hl			;bc4b
	jr lista_objetos_4		;bc4c
lista_objetos_3:
	call uno_de_la_lista		;bc4e   ; un objeto de la lista, con su coma si toca
lista_objetos_4:
	inc bc			;bc51
	jr lista_objetos_1		;bc52
uno_de_la_lista:		; Un objeto de la lista, con su coma si toca
	bit 6,(ix+035h)		;bc54   ; la 53: como se listan los objetos
	jr nz,uno_de_la_lista_1		;bc58
	ld l,a			;bc5a
	call sitio_del_objeto_1		;bc5b
	jp con_salto_detras		;bc5e
uno_de_la_lista_1:
	jr c,uno_de_la_lista_2		;bc61
	push af			;bc63
	ld l,02eh		;bc64   ; la coma
	call mensaje_del_sistema		;bc66   ; el mensaje del sistema L
	pop af			;bc69
uno_de_la_lista_2:
	jp nombre_del_objeto		;bc6a   ; escribe el nombre del objeto A cambiando "un" por "el"
uno_de_la_lista_3:
	pop af			;bc6d
	pop bc			;bc6e
	bit 7,(ix+035h)		;bc6f   ; la 53: como se listan los objetos
	jr z,fin_de_la_lista_1		;bc73
	bit 6,(ix+035h)		;bc75   ; la 53: como se listan los objetos
	jr z,uno_de_la_lista		;bc79
	jr c,uno_de_la_lista_4		;bc7b
	push af			;bc7d
	ld l,02fh		;bc7e   ; la "y"
	call mensaje_del_sistema		;bc80   ; el mensaje del sistema L
	pop af			;bc83
	scf			;bc84
uno_de_la_lista_4:
	call uno_de_la_lista		;bc85   ; un objeto de la lista, con su coma si toca
fin_de_la_lista:		; El punto final
	ld l,030h		;bc88   ; y el punto
	jp mensaje_del_sistema		;bc8a   ; "nada"
fin_de_la_lista_1:
	bit 1,(ix-001h)		;bc8d   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	ret nz			;bc91
	ld l,035h		;bc92
	jp mensaje_del_sistema		;bc94   ; el mensaje del sistema L
busca_conexion:		; C, la hay: en A, a donde lleva
	ld hl,(00114h)		;bc97   ; las conexiones
	ld c,a			;bc9a
	ld b,000h		;bc9b
	add hl,bc			;bc9d   ; dos bytes por localidad
	add hl,bc			;bc9e
	ld e,(hl)			;bc9f
	inc hl			;bca0
	ld d,(hl)			;bca1
	ex de,hl			;bca2
busca_conexion_1:
	ld a,(hl)			;bca3
	cp 0ffh		;bca4   ; 255: no hay mas
	ret z			;bca6
	cp (ix+021h)		;bca7   ; es la palabra?
	inc hl			;bcaa   ; la palabra siguiente
	ld a,(hl)			;bcab
	scf			;bcac
	ret z			;bcad
	inc hl			;bcae
	jr busca_conexion_1		;bcaf

; ----------------------------------------------------------------------
; ===== LEER LO QUE ESCRIBE EL JUGADOR =====
; ----------------------------------------------------------------------
lee_entre_comillas:		; PARSE: lo que se le dice a alguien
	ld hl,(0cfe8h)		;bcb1   ; donde empieza lo que va entre comillas
	ld a,l			;bcb4
	or h			;bcb5
	jr z,palabra_a_palabra_2		;bcb6   ; no hay comillas
	ld d,001h		;bcb8
	xor a			;bcba
	jr marcas_de_la_frase		;bcbb   ; pone a 255 las marcas de la frase
lee_orden:		; Saca de la frase el verbo, los nombres, los adjetivos y lo demas
	bit 2,(ix-001h)		;bcbd   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr z,lee_orden_1		;bcc1
	ld hl,(0cfe6h)		;bcc3   ; por donde va la frase
	ld a,(hl)			;bcc6
	cp 00dh		;bcc7
lee_orden_1:
	push af			;bcc9
	scf			;bcca
	call z,pide_linea		;bccb   ; y pide otra linea
	jr nc,marcas_de_la_frase_2		;bcce
	ld (0cfe6h),hl		;bcd0   ; guarda por donde va la frase
	pop af			;bcd3
	ld de,00000h		;bcd4
	ld (0cfe8h),de		;bcd7   ; guarda donde empieza lo que va entre comillas
marcas_de_la_frase:		; Pone a 255 las marcas de la frase
	ld (ix-002h),d		;bcdb   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	ld de,0ffffh		;bcde
	ld a,e			;bce1
	jr nz,marcas_de_la_frase_1		;bce2
	ld (0d0d0h),a		;bce4   ; guarda el verbo
	ld (0d0d3h),a		;bce7   ; guarda el adverbio
marcas_de_la_frase_1:
	ld (0d0d1h),de		;bcea   ; el nombre y su adjetivo
	ld (0d0dah),de		;bcee   ; el segundo y el suyo
	ld (0d0dch),a		;bcf2   ; guarda su adjetivo
	jr palabra_a_palabra_1		;bcf5
marcas_de_la_frase_2:
	pop af			;bcf7
	jr palabra_a_palabra_2		;bcf8
palabra_a_palabra:
	inc hl			;bcfa
palabra_a_palabra_1:
	call salta_espacios		;bcfb   ; salta los espacios
	cp 022h		;bcfe   ; una comilla: lo que sigue es para otro
	jr z,palabra_a_palabra_2		;bd00
	call es_letra_1		;bd02
	jr c,palabra_a_palabra_4		;bd05
	cp 00dh		;bd07   ; el final de la linea
	jr nz,palabra_a_palabra		;bd09
	bit 2,(ix-001h)		;bd0b   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr z,palabra_a_palabra_2		;bd0f
	res 2,(ix-001h)		;bd11   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr lee_orden		;bd15
palabra_a_palabra_2:
	res 2,(ix-001h)		;bd17   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	scf			;bd1b
	ret			;bd1c
palabra_a_palabra_3:
	pop hl			;bd1d
palabra_a_palabra_4:
	call busca_palabra		;bd1e   ; las cinco primeras letras, en el vocabulario
	or a			;bd21
	jp nz,clase_de_palabra		;bd22
palabra_a_palabra_5:
	call es_letra		;bd25   ; C, es una letra
	jr c,palabra_a_palabra_4		;bd28
	cp 022h		;bd2a
	jr nz,fin_de_frase		;bd2c
	bit 0,(ix-002h)		;bd2e   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,fin_de_frase		;bd32
	ld de,(0cfe8h)		;bd34   ; lo que va entre comillas
	ld a,d			;bd38
	or e			;bd39
	jr nz,palabra_a_palabra_2		;bd3a
	inc hl			;bd3c
	ld (0cfe8h),hl		;bd3d   ; guarda donde empieza lo que va entre comillas
palabra_a_palabra_6:
	ld a,(hl)			;bd40
	cp 00dh		;bd41
	jr z,palabra_a_palabra_2		;bd43
	inc hl			;bd45
	cp 022h		;bd46   ; la segunda comilla
	jr nz,palabra_a_palabra_6		;bd48
	call salta_espacios		;bd4a   ; salta los espacios
	jr palabra_a_palabra_5		;bd4d
fin_de_frase:
	set 2,(ix-001h)		;bd4f   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	bit 0,(ix-002h)		;bd53   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,fin_de_frase_1		;bd57
	ld (0cfe6h),hl		;bd59   ; guarda por donde va la frase
	jr fin_de_frase_2		;bd5c
fin_de_frase_1:
	ld (0cfe8h),hl		;bd5e   ; guarda donde empieza lo que va entre comillas
fin_de_frase_2:
	ld a,(hl)			;bd61
	cp 00dh		;bd62
	jr nz,fin_de_frase_3		;bd64   ; no hay mas ordenes
	res 2,(ix-001h)		;bd66   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
fin_de_frase_3:
	bit 1,(ix-002h)		;bd6a   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,guarda_el_pronombre		;bd6e
	ld a,(0d0d1h)		;bd70   ; el primer nombre
	cp 0ffh		;bd73
	jr z,palabra_a_palabra_2		;bd75
	cp 014h		;bd77   ; de la 20 en adelante no valen como verbo
	ret nc			;bd79
	ld (0d0d0h),a		;bd7a   ; guarda el verbo
	or a			;bd7d
	ret			;bd7e
guarda_el_pronombre:
	bit 5,(ix-002h)		;bd7f   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,guarda_el_pronombre_1		;bd83
	ld a,0ffh		;bd85
	ld (0d0d3h),a		;bd87   ; guarda el adverbio
guarda_el_pronombre_1:
	ld de,(0d0dbh)		;bd8a   ; el segundo nombre
	call guarda_el_pronombre_2		;bd8e
	ld de,(0d0d1h)		;bd91   ; el del segundo nombre
guarda_el_pronombre_2:
	ld a,e			;bd95
	cp 0ffh		;bd96
	jr z,guarda_el_pronombre_3		;bd98
	cp 032h		;bd9a   ; los nombres de menos de 50 no cuentan para el pronombre
	jr c,guarda_el_pronombre_3		;bd9c
	ld (0d0ddh),de		;bd9e   ; el pronombre sera este
guarda_el_pronombre_3:
	xor a			;bda2
	ret			;bda3
clase_de_palabra:		; Que hacer segun sea verbo, adverbio, nombre...
	ld e,a			;bda4
	ld a,(bc)			;bda5
	cp 005h		;bda6   ; 5: conjuncion, se acaba la frase
	jr z,fin_de_frase		;bda8
	or a			;bdaa
	jr nz,es_adverbio		;bdab
	bit 1,(ix-002h)		;bdad   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jp nz,palabra_a_palabra_4		;bdb1
	ld (ix+021h),e		;bdb4   ; la marca 33: el verbo
	set 1,(ix-002h)		;bdb7   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
acaba_en_lo:		; Los verbos que acaban en LO, LA, LOS o LAS llevan dentro el nombre de antes
	push hl			;bdbb
	ld hl,(0cff1h)		;bdbc   ; donde acaba la palabra
	dec hl			;bdbf
	ld a,(hl)			;bdc0
	cp 053h		;bdc1   ; la "s" del plural
	jr nz,acaba_en_lo_1		;bdc3
	dec hl			;bdc5
	ld a,(hl)			;bdc6
acaba_en_lo_1:
	cp 041h		;bdc7   ; "a" u "o"
	jr z,acaba_en_lo_2		;bdc9
	cp 04fh		;bdcb
	jr nz,acaba_en_lo_3		;bdcd
acaba_en_lo_2:
	dec hl			;bdcf
	ld a,(hl)			;bdd0
	cp 04ch		;bdd1   ; y una "l" delante
	ld a,006h		;bdd3   ; y se lee otra vez, como nombre
acaba_en_lo_3:
	pop hl			;bdd5
	jr z,es_nombre		;bdd6
	jp palabra_a_palabra_4		;bdd8
es_adverbio:
	cp 001h		;bddb
	jr nz,es_preposicion		;bddd
	bit 5,(ix-002h)		;bddf   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jp nz,palabra_a_palabra_4		;bde3
	ld (ix+024h),e		;bde6   ; la 36: el adverbio
	set 5,(ix-002h)		;bde9   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jp palabra_a_palabra_4		;bded
es_preposicion:
	cp 004h		;bdf0
	jr nz,es_nombre		;bdf2
	ld a,(0d0dah)		;bdf4   ; solo cuenta la primera
	cp 0ffh		;bdf7
	jp nz,palabra_a_palabra_4		;bdf9
	ld (ix+02bh),e		;bdfc   ; la 43: la preposicion
	jp palabra_a_palabra_4		;bdff
es_nombre:
	push hl			;be02
	ld hl,0d0adh		;be03   ; el estado de la frase
	bit 2,(hl)		;be06
	jr nz,es_nombre_3		;be08
	cp 003h		;be0a   ; adjetivo
	jr z,es_nombre_2		;be0c
	cp 002h		;be0e   ; nombre
	jr z,es_nombre_1		;be10
	ld a,(0d0ddh)		;be12   ; pronombre
	cp 0ffh		;be15
	jr z,es_nombre_2		;be17
	ld e,a			;be19
	ld a,(0d0deh)		;be1a   ; su adjetivo
	ld (0d0d2h),a		;be1d   ; guarda su adjetivo
	set 6,(hl)		;be20
es_nombre_1:
	ld a,e			;be22
	ld (0d0d1h),a		;be23   ; el nombre
	set 2,(hl)		;be26
es_nombre_2:
	jp palabra_a_palabra_3		;be28
es_nombre_3:
	bit 6,(hl)		;be2b
	jr nz,segundo_nombre		;be2d
	set 6,(hl)		;be2f
	cp 003h		;be31
	jr nz,segundo_nombre		;be33
	ld (ix+023h),e		;be35   ; la 35: su adjetivo
	jr es_nombre_2		;be38
segundo_nombre:
	bit 3,(hl)		;be3a
	jr nz,segundo_nombre_2		;be3c
	cp 003h		;be3e
	jr z,es_nombre_2		;be40
	cp 002h		;be42
	jr z,segundo_nombre_1		;be44
	ld a,(0d0ddh)		;be46   ; el pronombre
	cp 0ffh		;be49
	jr z,es_nombre_2		;be4b
	ld e,a			;be4d
	ld a,(0d0deh)		;be4e   ; su adjetivo
	ld (0d0dch),a		;be51   ; guarda su adjetivo
	set 7,(hl)		;be54
segundo_nombre_1:
	ld a,e			;be56
	ld (0d0dbh),a		;be57   ; y el segundo
	set 3,(hl)		;be5a
	jr es_nombre_2		;be5c
segundo_nombre_2:
	bit 7,(hl)		;be5e
	jr nz,es_nombre_2		;be60
	set 7,(hl)		;be62
	cp 003h		;be64
	jr nz,es_nombre_2		;be66
	ld (ix+02dh),e		;be68   ; la 45: su adjetivo
	jr es_nombre_2		;be6b
busca_palabra:		; Las cinco primeras letras, en el vocabulario
	ld a,0dfh		;be6d
	ld de,0cfb4h		;be6f   ; donde se junta
	ld b,005h		;be72   ; cinco letras
busca_palabra_1:
	dec de			;be74
	ld (de),a			;be75
	djnz busca_palabra_1		;be76
	ld b,005h		;be78
busca_palabra_2:
	call es_letra		;be7a   ; de cinco en cinco
	jr nc,busca_palabra_4		;be7d
	cpl			;be7f   ; con los bits al reves, como el vocabulario
	ld (de),a			;be80
	inc de			;be81
	inc hl			;be82
	djnz busca_palabra_2		;be83
busca_palabra_3:
	call es_letra		;be85   ; C, es una letra
	inc hl			;be88   ; las demas letras se saltan
	jr c,busca_palabra_3		;be89
	dec hl			;be8b
busca_palabra_4:
	ld (0cff1h),hl		;be8c   ; guarda donde acaba la palabra
	call salta_espacios		;be8f   ; salta los espacios
	ld bc,(00116h)		;be92   ; el vocabulario
	push hl			;be96
busca_palabra_5:
	ld hl,0cfafh		;be97   ; las cinco letras de la palabra
	res 5,(ix-001h)		;be9a   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
compara_palabra:
	ld d,005h		;be9e
compara_palabra_1:
	ld a,(bc)			;bea0
	or a			;bea1
	jr nz,compara_palabra_2		;bea2   ; un cero: no esta
	pop hl			;bea4
	ret			;bea5
compara_palabra_2:
	cp (hl)			;bea6
	jr z,compara_palabra_3		;bea7
	set 5,(ix-001h)		;bea9   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
compara_palabra_3:
	inc bc			;bead
	inc hl			;beae
	dec d			;beaf
	jr nz,compara_palabra_1		;beb0
	bit 5,(ix-001h)		;beb2   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr nz,compara_palabra_4		;beb6   ; no es esta: a la siguiente
	ld a,(bc)			;beb8
	inc bc			;beb9
	pop hl			;beba
	ret			;bebb
compara_palabra_4:
	inc bc			;bebc
	inc bc			;bebd
	jr busca_palabra_5		;bebe
salta_espacios:		; Salta los espacios
	ld a,(hl)			;bec0
	cp 020h		;bec1
	ret nz			;bec3
	inc hl			;bec4
	jr salta_espacios		;bec5
es_letra:		; C, es una letra
	ld a,(hl)			;bec7   ; letras, cifras y las del espaniol
es_letra_1:
	call es_cifra		;bec8   ; NC, es una cifra
	ccf			;becb
	ret c			;becc
	cp 015h		;becd   ; las letras con acento, de la 16 a la 31
	ccf			;becf
	ret nc			;bed0
	cp 020h		;bed1
	ret c			;bed3
	cp 041h		;bed4   ; de la A
	ccf			;bed6
	ret nc			;bed7
	cp 05bh		;bed8   ; a la Z
	ret			;beda
es_cifra:		; NC, es una cifra
	cp 030h		;bedb   ; del 0
	ret c			;bedd
	cp 03ah		;bede   ; al 9
	ccf			;bee0
	ret			;bee1

; ----------------------------------------------------------------------
; ===== ESCRIBIR =====
; ----------------------------------------------------------------------
nombre_del_objeto:		; Escribe el nombre del objeto A cambiando "un" por "el"
	push hl			;bee2
	ld hl,00103h		;bee3   ; hay tantos?
	cp (hl)			;bee6
	jr nc,letra_del_nombre_2		;bee7
	call sitio_del_objeto		;bee9   ; el nombre del objeto L
nombre_del_objeto_1:
	call letra_del_nombre		;beec   ; las dos primeras letras se saltan
	jr z,nombre_del_objeto_1		;beef
	cp 0aah		;bef1   ; "U"
	jr z,nombre_del_objeto_2		;bef3
	cp 08ah		;bef5   ; "u"
	jr nz,un_por_el_2		;bef7
nombre_del_objeto_2:
	call letra_del_nombre		;bef9   ; y la "n"
	call letra_del_nombre		;befc   ; la letra siguiente del nombre
	jr nz,un_por_el		;beff
	push af			;bf01
	ld a,065h		;bf02   ; "el"
	call letra_quiza_mayuscula		;bf04   ; escribe la letra, en mayuscula si toca
	ld a,06ch		;bf07
	call escribe_letra		;bf09   ; la letra A
	jr un_por_el_1		;bf0c
letra_quiza_mayuscula:		; Escribe la letra, en mayuscula si toca
	bit 4,(ix-003h)		;bf0e   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, el nombre del objeto, en minusculas
	jr nz,letra_quiza_mayuscula_1		;bf12
	and 0dfh		;bf14
letra_quiza_mayuscula_1:
	jp escribe_letra		;bf16   ; la letra A
un_por_el:
	push af			;bf19
	ld a,06ch		;bf1a   ; "la"
	call letra_quiza_mayuscula		;bf1c   ; escribe la letra, en mayuscula si toca
un_por_el_1:
	pop af			;bf1f   ; la letra de antes
un_por_el_2:
	cpl			;bf20
	call escribe_letra		;bf21   ; la letra A
	call letra_del_nombre		;bf24   ; la letra siguiente del nombre
	jr un_por_el_2		;bf27
letra_del_nombre:		; La letra siguiente del nombre; Z, un espacio
	ld a,(hl)			;bf29
	cp 0f5h		;bf2a   ; el final
	jr z,letra_del_nombre_1		;bf2c
	cp 0d1h		;bf2e   ; o un punto
	jr z,letra_del_nombre_1		;bf30
	inc hl			;bf32
	cp 0dfh		;bf33
	ret			;bf35
letra_del_nombre_1:
	pop hl			;bf36
letra_del_nombre_2:
	pop hl			;bf37
	ret			;bf38
sitio_del_proceso:		; Donde empieza el proceso A
	ld l,a			;bf39
	push de			;bf3a
	ld de,(0010ah)		;bf3b   ; los procesos
	jr lee_de_la_tabla		;bf3f   ; la direccion L de la tabla DE
sitio_del_objeto:		; El nombre del objeto L
	ld l,a			;bf41
sitio_del_objeto_1:
	push de			;bf42
	ld de,(0010ch)		;bf43   ; los nombres de los objetos
	jr lee_de_la_tabla		;bf47   ; la direccion L de la tabla DE
sitio_del_sistema:		; El mensaje del sistema L
	push de			;bf49
	ld de,(00112h)		;bf4a   ; los mensajes del sistema
lee_de_la_tabla:		; La direccion L de la tabla DE
	ld h,000h		;bf4e
	add hl,hl			;bf50
	add hl,de			;bf51
	ld e,(hl)			;bf52
	inc hl			;bf53
	ld d,(hl)			;bf54
	ex de,hl			;bf55
	pop de			;bf56
	ret			;bf57
al_azar:		; Un numero de 1 a 100 en H
	push af			;bf58
	push bc			;bf59
al_azar_1:
	ld bc,00865h		;bf5a   ; por 101
	ld hl,00000h		;bf5d
	ld de,(0d093h)		;bf60   ; la semilla
	inc e			;bf64
	ld d,h			;bf65
al_azar_2:
	srl c		;bf66
	jr nc,al_azar_3		;bf68
	add hl,de			;bf6a
al_azar_3:
	sla e		;bf6b
	rl d		;bf6d
	djnz al_azar_2		;bf6f
	ld (0d093h),hl		;bf71   ; guarda la semilla del azar
	ld a,h			;bf74
	or a			;bf75   ; hasta que no sea cero
	jr z,al_azar_1		;bf76
	pop bc			;bf78
	pop af			;bf79
	ret			;bf7a
escribe_byte:		; El numero E
	ld d,000h		;bf7b
escribe_numero:		; El numero DE
	push hl			;bf7d
	push de			;bf7e
	res 1,(ix-003h)		;bf7f   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, el nombre del objeto, en minusculas
	ex de,hl			;bf83
	ld de,02710h		;bf84   ; de diez mil en diez mil
	call una_cifra		;bf87   ; una cifra
	ld de,003e8h		;bf8a
	call una_cifra		;bf8d   ; una cifra
	ld de,00064h		;bf90
	call una_cifra		;bf93   ; una cifra
	ld de,0000ah		;bf96
	call una_cifra		;bf99   ; una cifra
	ld a,l			;bf9c   ; la ultima, siempre
	add a,030h		;bf9d
	call escribe_letra		;bf9f   ; la letra A
	pop de			;bfa2
	pop hl			;bfa3
	ret			;bfa4
una_cifra:		; Una cifra: las veces que cabe DE
	xor a			;bfa5
una_cifra_1:
	inc a			;bfa6
	or a			;bfa7
	sbc hl,de		;bfa8
	jr nc,una_cifra_1		;bfaa
	add hl,de			;bfac   ; lo que sobra
	dec a			;bfad   ; uno de mas
	jr nz,una_cifra_2		;bfae
	bit 1,(ix-003h)		;bfb0   ; los ceros de delante no se escriben
	ret z			;bfb4
una_cifra_2:
	set 1,(ix-003h)		;bfb5   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, el nombre del objeto, en minusculas
	add a,030h		;bfb9
	jp escribe_letra		;bfbb   ; la letra A

; ----------------------------------------------------------------------
; DATOS sin_uso_2: Un trozo de codigo al que nadie salta
;   0xbfbe..0xbfc3  (5 bytes)
DATA_sin_uso_2:
	defb 0cdh,049h,0bfh,018h,005h	; bfbe

; ======================================================================
; CODIGO 0xbfc3..0xc0ea  (295 bytes)
; ======================================================================


mensaje_del_sistema:		; El mensaje del sistema L
	call sitio_del_sistema		;bfc3   ; el mensaje del sistema L
	jr escribe_texto		;bfc6   ; el texto de HL
con_salto_detras:
	set 6,(ix-001h)		;bfc8   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
escribe_texto:		; El texto de HL: al reves de bits; el "_" y la "@" se cambian por el objeto
	ld a,(hl)			;bfcc
	cpl			;bfcd
	cp 00ah		;bfce   ; el final
	jr z,fin_del_texto		;bfd0
	set 4,(ix-003h)		;bfd2   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, el nombre del objeto, en minusculas
	cp (ix-006h)		;bfd6   ; el "_": el objeto, en minusculas
	jr z,escribe_texto_1		;bfd9
	cp 040h		;bfdb   ; la "@": en mayusculas
	jr nz,escribe_texto_2		;bfdd
	res 4,(ix-003h)		;bfdf   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, el nombre del objeto, en minusculas
escribe_texto_1:
	ld a,(0d0e2h)		;bfe3   ; el ultimo objeto
	call nombre_del_objeto		;bfe6   ; escribe el nombre del objeto A cambiando "un" por "el"
	jr letra_siguiente		;bfe9
escribe_texto_2:
	call escribe_letra		;bfeb   ; la letra A
letra_siguiente:
	inc hl			;bfee
	jr escribe_texto		;bfef
fin_del_texto:
	bit 6,(ix-001h)		;bff1   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	ret z			;bff5
	res 6,(ix-001h)		;bff6   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp salto_de_linea		;bffa   ; escribe un salto de linea

; ----------------------------------------------------------------------
; ===== PEDIR UNA LINEA =====
; ----------------------------------------------------------------------
pide_linea:		; Con uno de los cuatro mensajes de peticion, al azar
	res 4,(ix-002h)		;bffd   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	ld a,(0d0d9h)		;c001   ; que mensaje pide la orden
	or a			;c004
	jr z,pide_linea_1		;c005
	ld l,a			;c007
	ld a,(00106h)		;c008   ; cuantos mensajes del sistema hay
	cp l			;c00b
	jr z,pide_linea_1		;c00c
	jr nc,edita_linea_1		;c00e
pide_linea_1:
	call al_azar		;c010   ; un numero de 1 a 100 en H
	ld a,h			;c013
	ld l,002h		;c014
	cp 01eh		;c016   ; tres de cada diez, el primero
	jr c,edita_linea_1		;c018
	inc l			;c01a
	cp 03ch		;c01b   ; tres de cada diez, el segundo
	jr c,edita_linea_1		;c01d
	inc l			;c01f
	cp 05ah		;c020   ; tres de cada diez, el tercero
	jr c,edita_linea_1		;c022
	inc l			;c024   ; y uno de cada diez, el cuarto
	jr edita_linea_1		;c025
edita_linea:		; Pide una linea al jugador, con el mensaje L
	res 2,(ix-001h)		;c027   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	set 4,(ix-002h)		;c02b   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	ld (ix-007h),00ch		;c02f   ; las letras que caben en la linea
edita_linea_1:
	push hl			;c033
	ld a,(0d095h)		;c034   ; la ventana puesta
	ld (0cfe5h),a		;c037   ; la ventana de antes
	ld a,(0d0d8h)		;c03a   ; la ventana donde se escribe
	and 007h		;c03d
	call nz,pon_ventana		;c03f   ; la ventana donde se escribe
	pop hl			;c042
	call mensaje_del_sistema		;c043   ; el mensaje del sistema L
	call suelta_la_palabra		;c046   ; escribe la palabra que estaba esperando
	res 6,(ix-00ah)		;c049   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 3,(ix-003h)		;c04d   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, el nombre del objeto, en minusculas
	ld a,080h		;c051
	ld (0d09dh),a		;c053   ; guarda las lineas que quedan para el (mas...)
	ld l,021h		;c056
	call mensaje_del_sistema		;c058   ; el mensaje del sistema L
	call cuanto_cabe		;c05b   ; las letras que caben en lo que queda de ventana
	call cursor_visible		;c05e   ; enseniar el cursor
	ld a,(0d0a3h)		;c061   ; la columna del cursor
	ld (0cfe4h),a		;c064   ; guarda la columna donde empieza la linea
	bit 4,(ix-002h)		;c067   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,edita_linea_2		;c06b
	ld a,(0d0e0h)		;c06d   ; como se cuenta el tiempo
	rlca			;c070
	jr nc,edita_linea_2		;c071
	rlca			;c073
	jr nc,edita_linea_2		;c074   ; sigue la linea que quedo a medias?
	rlca			;c076
	jr nc,edita_linea_2		;c077
	ld hl,0cf1bh		;c079   ; la linea que escribe el jugador
	call escribe_el_resto		;c07c   ; escribe lo que queda de linea desde HL
	call vuelve_atras		;c07f   ; lleva el cursor a su sitio
	jr espera_tecla_1		;c082
edita_linea_2:
	xor a			;c084
	ld (0cf96h),a		;c085   ; ninguna letra
	ld hl,0cf1bh		;c088   ; la linea que escribe el jugador
	ld a,00dh		;c08b
	ld (hl),a			;c08d
	ld (0cf94h),hl		;c08e   ; guarda donde esta el cursor en la linea
	jr espera_tecla_1		;c091
espera_tecla:
	bit 0,(ix+031h)		;c093   ; la 49: como se cuenta
	jr nz,mira_tecla		;c097
espera_tecla_1:
	bit 4,(ix-002h)		;c099   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,mira_tecla		;c09d
	ld a,(0d0dfh)		;c09f   ; el tiempo para escribir
	or a			;c0a2
	jr z,mira_tecla		;c0a3   ; sin tiempo
	call lee_tecla_o_tiempo		;c0a5
	jr c,mira_tecla_1		;c0a8
	ld hl,(0cf94h)		;c0aa   ; donde esta el cursor en la linea
	call escribe_el_resto		;c0ad   ; escribe lo que queda de linea desde HL
	call cuantas_lineas		;c0b0   ; las lineas que ocupa lo escrito
	ld a,(0d0e0h)		;c0b3   ; como se cuenta el tiempo
	or 0c0h		;c0b6
	jp linea_acabada_1		;c0b8   ; se acabo el tiempo
mira_tecla:
	call lee_tecla		;c0bb   ; espera una tecla
mira_tecla_1:
	cp 008h		;c0be   ; borrar
	jp z,borra_letra		;c0c0
	cp 01dh		;c0c3   ; cursor a la izquierda
	jp z,cursor_izquierda		;c0c5
	cp 01ch		;c0c8   ; y a la derecha
	jp z,cursor_derecha		;c0ca
	cp 00dh		;c0cd   ; RETURN
	jr nz,mira_tecla_2		;c0cf
	ld a,(0cf96h)		;c0d1   ; cuantas letras lleva
	or a			;c0d4
	jp nz,linea_acabada		;c0d5
	jp espera_tecla		;c0d8
mira_tecla_2:
	ld e,a			;c0db
	ld hl,0c0eah		;c0dc
mira_tecla_3:
	ld a,(hl)			;c0df   ; busca la tecla en la tabla
	inc hl			;c0e0
	or a			;c0e1
	jr z,$+29		;c0e2
	cp e			;c0e4   ; es esa?
	jr z,$+25		;c0e5   ; mete la letra E donde esta el cursor
	inc hl			;c0e7
	jr mira_tecla_3		;c0e8

; ----------------------------------------------------------------------
; DATOS letras_espaniolas: Las letras con acento: la del MSX y la del juego
;   0xc0ea..0xc0fe  (20 bytes)
DATA_letras_espaniolas:
	defb 0a4h,01ah	; c0ea
	defb 0a5h,01bh	; c0ec
	defb 0a0h,015h	; c0ee
	defb 082h,016h	; c0f0
	defb 0a1h,017h	; c0f2
	defb 0a2h,018h	; c0f4
	defb 0a3h,019h	; c0f6
	defb 0b7h,01eh	; c0f8
	defb 0b6h,01fh	; c0fa
	defb 000h,000h	; c0fc

; ======================================================================
; CODIGO 0xc0fe..0xc683  (1413 bytes)
; ======================================================================


mete_letra:		; Mete la letra E donde esta el cursor
	ld e,(hl)			;c0fe   ; la del juego
mete_letra_1:
	ld a,(0cf96h)		;c0ff   ; cuantas letras lleva
	cp (ix-007h)		;c102   ; ya no caben mas
	jp z,espera_tecla		;c105
	ld a,e			;c108
	cp 011h		;c109   ; de la 17
	jp c,espera_tecla		;c10b
	cp 05bh		;c10e   ; a la Z
	jr c,mete_letra_2		;c110
	cp 061h		;c112   ; de la a
	jp c,espera_tecla		;c114
	cp 07bh		;c117   ; a la z
	jp nc,espera_tecla		;c119
mete_letra_2:
	ld hl,(0cf94h)		;c11c   ; donde esta el cursor en la linea
	push hl			;c11f
	ld a,00dh		;c120
	ld b,0ffh		;c122
	cpir		;c124
	pop bc			;c126
	ld a,e			;c127
	push hl			;c128
	pop de			;c129
	or a			;c12a
	sbc hl,bc		;c12b
	push hl			;c12d
	pop bc			;c12e
	push de			;c12f
	pop hl			;c130
	dec hl			;c131
	lddr		;c132   ; hace sitio
	ld hl,0cf96h		;c134   ; una letra mas
	inc (hl)			;c137
	ld hl,(0cf94h)		;c138   ; donde esta el cursor en la linea
	ld (hl),a			;c13b
	inc hl			;c13c
	ld (0cf94h),hl		;c13d   ; guarda donde esta el cursor en la linea
	dec hl			;c140
	call escribe_el_resto		;c141   ; escribe lo que queda de linea desde HL
	call vuelve_atras		;c144   ; lleva el cursor a su sitio
	jp espera_tecla		;c147
linea_acabada:
	ld hl,(0cf94h)		;c14a   ; donde esta el cursor en la linea
	call escribe_el_resto		;c14d   ; escribe lo que queda de linea desde HL
	call cuantas_lineas		;c150   ; las lineas que ocupa lo escrito
	call salto_de_linea		;c153   ; escribe un salto de linea
	ld a,(0d0e0h)		;c156   ; como se cuenta el tiempo
	and 03fh		;c159
	scf			;c15b
linea_acabada_1:
	ld (0d0e0h),a		;c15c   ; en la cara B de la cinta que se ha usado aqui, este byte es E1 y no E0: escribe en la marca 50. En las demas copias vistas es E0
	push af			;c15f
	call cursor_oculto		;c160   ; esconder el cursor
	bit 3,(ix+031h)		;c163   ; la 49: como se cuenta
	call nz,limpia_ventana		;c167   ; borra la ventana y lleva el cursor arriba
	set 6,(ix-00ah)		;c16a   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld a,(0cfe5h)		;c16e   ; la ventana de antes
	call pon_ventana		;c171   ; la ventana A
	pop af			;c174
	push af			;c175
	jr nc,linea_acabada_7		;c176
	bit 4,(ix+031h)		;c178   ; la 49: como se cuenta
	ld l,021h		;c17c
	call nz,mensaje_del_sistema		;c17e   ; el mensaje del sistema L
	ld hl,0cf1bh		;c181   ; la linea que escribe el jugador
linea_acabada_2:
	ld a,(hl)			;c184
	cp 00dh		;c185
	jr z,linea_acabada_6		;c187
	push af			;c189
	bit 4,(ix+031h)		;c18a   ; la 49: como se cuenta
	call nz,escribe_letra		;c18e   ; la letra A
	pop af			;c191
	cp 01ah		;c192   ; las cinco vocales con acento
	jr c,linea_acabada_3		;c194
	cp 020h		;c196   ; las letras con acento, en mayuscula
	jr nc,linea_acabada_3		;c198
	or 001h		;c19a
	jr linea_acabada_4		;c19c
linea_acabada_3:
	cp 061h		;c19e
	jr c,linea_acabada_5		;c1a0
	cp 07bh		;c1a2
	jr nc,linea_acabada_5		;c1a4
	and 0dfh		;c1a6   ; a mayusculas
linea_acabada_4:
	ld (hl),a			;c1a8
linea_acabada_5:
	inc hl			;c1a9
	jr linea_acabada_2		;c1aa
linea_acabada_6:
	bit 4,(ix+031h)		;c1ac   ; la 49: como se cuenta
	call nz,salto_de_linea		;c1b0   ; escribe un salto de linea
linea_acabada_7:
	pop af			;c1b3
	ld (ix-007h),078h		;c1b4   ; las letras que caben en la linea
	ld hl,0cf1bh		;c1b8   ; la linea que escribe el jugador
	ret			;c1bb
cursor_izquierda:
	ld de,(0cf94h)		;c1bc   ; donde esta el cursor en la linea
	ld hl,0cf1bh		;c1c0   ; la linea que escribe el jugador
	or a			;c1c3
	sbc hl,de		;c1c4
	jr z,cursor_izquierda_1		;c1c6
	dec de			;c1c8
	ld (0cf94h),de		;c1c9   ; el cursor, una menos
	ld a,008h		;c1cd
	call pinta_letra		;c1cf   ; pinta la letra A, o hace el salto o el borrado
cursor_izquierda_1:
	jp espera_tecla		;c1d2
cursor_derecha:
	ld hl,(0cf94h)		;c1d5   ; donde esta el cursor en la linea
	ld a,(hl)			;c1d8
	cp 00dh		;c1d9
	jr z,cursor_izquierda_1		;c1db
	inc hl			;c1dd
	ld (0cf94h),hl		;c1de   ; una mas
	call pinta_letra		;c1e1   ; pinta la letra A, o hace el salto o el borrado
	jr cursor_izquierda_1		;c1e4
borra_letra:
	ld de,(0cf94h)		;c1e6   ; donde esta el cursor en la linea
	ld hl,0cf1bh		;c1ea   ; la linea que escribe el jugador
	or a			;c1ed
	sbc hl,de		;c1ee
	jr z,cursor_izquierda_1		;c1f0
	push de			;c1f2
	pop hl			;c1f3
	ld a,00dh		;c1f4   ; hasta el final de la linea
	ld b,0ffh		;c1f6
	cpir		;c1f8
	or a			;c1fa
	sbc hl,de		;c1fb
	push hl			;c1fd
	pop bc			;c1fe
	push de			;c1ff
	pop hl			;c200
	dec de			;c201
	ldir		;c202   ; junta lo de detras
	ld a,008h		;c204
	call pinta_letra		;c206   ; pinta la letra A, o hace el salto o el borrado
	ld hl,0cf96h		;c209   ; cuantas letras lleva
	dec (hl)			;c20c
	ld hl,(0cf94h)		;c20d   ; donde esta el cursor en la linea
	dec hl			;c210
	ld (0cf94h),hl		;c211   ; guarda donde esta el cursor en la linea
	call escribe_el_resto		;c214   ; escribe lo que queda de linea desde HL
	push hl			;c217
	ld a,020h		;c218   ; un espacio donde estaba la ultima
	call pinta_letra		;c21a   ; pinta la letra A, o hace el salto o el borrado
	pop hl			;c21d
	inc hl			;c21e
	call vuelve_atras		;c21f   ; lleva el cursor a su sitio
	jp espera_tecla		;c222
escribe_el_resto:		; Escribe lo que queda de linea desde HL
	call cursor_oculto		;c225   ; esconder el cursor
escribe_el_resto_1:
	ld a,(hl)			;c228
	cp 00dh		;c229
	jp z,cursor_visible		;c22b
	call pinta_letra		;c22e   ; pinta la letra A, o hace el salto o el borrado
	inc hl			;c231
	jr escribe_el_resto_1		;c232
vuelve_atras:		; Lleva el cursor a su sitio
	ld de,(0cf94h)		;c234   ; donde esta el cursor en la linea
	xor a			;c238
	sbc hl,de		;c239
	ret z			;c23b
	call cursor_oculto		;c23c   ; esconder el cursor
	ld b,l			;c23f
vuelve_atras_1:
	ld a,008h		;c240
	call pinta_letra		;c242   ; pinta la letra A, o hace el salto o el borrado
	djnz vuelve_atras_1		;c245
	jp cursor_visible		;c247   ; enseniar el cursor
cuantas_lineas:		; Las lineas que ocupa lo escrito
	ld de,0cf1bh		;c24a   ; la linea que escribe el jugador
	or a			;c24d
	sbc hl,de		;c24e
	ld a,(0cfe4h)		;c250   ; la columna donde empieza la linea
	add a,l			;c253
	sub (ix-00dh)		;c254   ; la primera columna
	ld l,(ix-00fh)		;c257   ; las filas
cuantas_lineas_1:
	sub (ix-010h)		;c25a   ; las columnas
	jr c,cuantas_lineas_2		;c25d
	dec l			;c25f
	jr nz,cuantas_lineas_1		;c260
	ld l,(ix-00fh)		;c262   ; las filas
cuantas_lineas_2:
	ld a,l			;c265
	ld (0d09dh),a		;c266   ; guarda las lineas que quedan para el (mas...)
	ret			;c269
cuanto_cabe:		; Las letras que caben en lo que queda de ventana
	ld de,(0d09fh)		;c26a   ; las columnas de la ventana
	ld d,000h		;c26e
	ld h,d			;c270
	ld l,d			;c271
	ld bc,(0d09fh)		;c272   ; las columnas de la ventana
	inc b			;c276
cuanto_cabe_1:
	add hl,de			;c277   ; columnas por filas
	djnz cuanto_cabe_1		;c278
	ld a,(0d0a2h)		;c27a   ; la primera columna
	inc a			;c27d
	sub (ix-00dh)		;c27e   ; la primera columna
	ld e,a			;c281
	or a			;c282
	sbc hl,de		;c283
	ld e,(ix-007h)		;c285   ; las letras que caben en la linea
	push hl			;c288
	or a			;c289
	sbc hl,de		;c28a
	pop hl			;c28c
	ret nc			;c28d
	ld (ix-007h),l		;c28e   ; las letras que caben en la linea
	ret			;c291
pulsa_una_tecla:
	call suelta_la_palabra		;c292   ; escribe la palabra que estaba esperando
	ld l,010h		;c295
	call mensaje_del_sistema		;c297   ; el mensaje del sistema L
	call suelta_la_palabra		;c29a   ; escribe la palabra que estaba esperando
	ld a,(0d0a0h)		;c29d   ; las filas de la ventana
	inc a			;c2a0
pulsa_una_tecla_1:
	ld (0d09dh),a		;c2a1   ; guarda las lineas que quedan para el (mas...)
	bit 2,(ix+031h)		;c2a4   ; la 49: como se cuenta
	jr z,lee_tecla		;c2a8   ; espera una tecla
	ld a,(0d0dfh)		;c2aa   ; el tiempo para escribir
	or a			;c2ad
	jr nz,lee_tecla_o_tiempo		;c2ae
lee_tecla:		; Espera una tecla
	push de			;c2b0
	call con_la_bios		;c2b1   ; pone la BIOS
lee_tecla_1:
	call 0009ch		;c2b4   ; BIOS CHSNS - Tests the status of the keyboard buffer | CHGET
	jr z,lee_tecla_1		;c2b7
	jr espera_DE_3		;c2b9
lee_tecla_o_tiempo:
	push de			;c2bb
	ld d,(ix+030h)		;c2bc   ; la 48: el tiempo para escribir
	ld e,000h		;c2bf
	srl d		;c2c1   ; por 64
	rr e		;c2c3
	srl d		;c2c5
	rr e		;c2c7
	jr espera_DE_1		;c2c9
espera_DE:		; DE interrupciones, o una tecla
	push de			;c2cb
espera_DE_1:
	call con_la_bios		;c2cc   ; pone la BIOS
	halt			;c2cf   ; una interrupcion
espera_DE_2:
	call 0009ch		;c2d0   ; BIOS CHSNS - Tests the status of the keyboard buffer | CHSNS
	jr nz,espera_DE_3		;c2d3   ; hay una tecla
	call un_halt		;c2d5   ; espera una interrupcion
	dec de			;c2d8
	ld a,d			;c2d9
	or e			;c2da   ; se acabo el tiempo
	jr nz,espera_DE_2		;c2db
	jr espera_DE_4		;c2dd
espera_DE_3:
	call 0009fh		;c2df   ; BIOS CHGET - One character input (waiting)
	scf			;c2e2
espera_DE_4:
	push af			;c2e3
	call con_toda_la_ram		;c2e4   ; pone toda la RAM
	pop af			;c2e7
	pop de			;c2e8
	ret			;c2e9

; ----------------------------------------------------------------------
; ===== LAS VENTANAS =====
; ----------------------------------------------------------------------
pon_ventana:		; La ventana A: guarda los 16 bytes de la de ahora y trae los suyos
	cp (ix-01ah)		;c2ea   ; la ventana que esta puesta
	ret z			;c2ed
	push af			;c2ee
	call suelta_la_palabra		;c2ef   ; escribe la palabra que estaba esperando
	ld a,(0d095h)		;c2f2   ; la guarda
	call ficha_de_ventana		;c2f5   ; donde se guarda la ventana A
	ex de,hl			;c2f8   ; se guarda la de ahora
	ld hl,0d096h		;c2f9   ; la ficha de la ventana puesta
	ld bc,00010h		;c2fc   ; 16 bytes
	ldir		;c2ff   ; copia 16 bytes
	pop af			;c301
	push af			;c302
	ld (0d095h),a		;c303   ; guarda la ventana puesta
	call ficha_de_ventana		;c306   ; donde se guarda la ventana A
	ld de,0d096h		;c309   ; la ficha de la ventana puesta
	ld bc,00010h		;c30c   ; y trae la otra
	ldir		;c30f   ; copia 16 bytes
	ld a,(0d09ah)		;c311   ; los colores de la ventana
	ld (0cf9ch),a		;c314   ; los colores de la nueva
	pop af			;c317
	ret			;c318
ficha_de_ventana:		; Donde se guarda la ventana A
	ld hl,0d003h		;c319
	rlca			;c31c
	rlca			;c31d
	rlca			;c31e
	rlca			;c31f
	ld e,a			;c320
	ld d,000h		;c321
	add hl,de			;c323
	ret			;c324
limpia_si_toca:		; Borra la ventana, si la marca 29 lo pide
	bit 6,(ix+01dh)		;c325   ; la marca 29: que se hace con los dibujos
	ret nz			;c329
limpia_ventana:		; Borra la ventana y lleva el cursor arriba
	push bc			;c32a
	push hl			;c32b
	push de			;c32c
	call olvida_la_palabra		;c32d   ; vacia la palabra pendiente
	call cursor_al_principio		;c330   ; lleva el cursor a la esquina de la ventana
	call borra_la_ventana		;c333   ; borra la ventana entera
	pop de			;c336
	pop hl			;c337
	pop bc			;c338
	ret			;c339
cursor_al_principio:		; Lleva el cursor a la esquina de la ventana
	ld a,(0d0a1h)		;c33a   ; la primera fila
	ld (0d0a4h),a		;c33d   ; guarda la fila del cursor
	call fila_a_direccion		;c340   ; la fila A, como direccion de la VRAM
	ld (0d09bh),hl		;c343   ; guarda la fila de la VRAM
	ld a,(0d0a2h)		;c346   ; la primera columna
	ld (0d0a3h),a		;c349   ; guarda la columna del cursor
	ld a,(0d0a0h)		;c34c   ; las filas de la ventana
	ld (0d09dh),a		;c34f   ; guarda las lineas que quedan para el (mas...)
	ret			;c352
mueve_el_cursor:		; Lleva el cursor a la fila D y la columna E, si caen dentro
	ld a,d			;c353
	cp (ix-00eh)		;c354   ; mas arriba que la ventana?
	jr c,mueve_el_cursor_1		;c357
	ld a,(0d0a1h)		;c359   ; la primera fila
	add a,(ix-00fh)		;c35c   ; las filas
	cp d			;c35f   ; mas abajo?
	jr c,mueve_el_cursor_1		;c360
	ld a,e			;c362
	cp (ix-00dh)		;c363   ; a la izquierda?
	jr c,mueve_el_cursor_1		;c366
	ld a,(0d0a2h)		;c368   ; la primera columna
	add a,(ix-010h)		;c36b   ; las columnas
	dec a			;c36e
	cp e			;c36f   ; a la derecha?
	jr nc,mueve_el_cursor_2		;c370
mueve_el_cursor_1:
	ld e,(ix-00dh)		;c372   ; fuera: en la esquina
	ld d,(ix-00eh)		;c375   ; la primera fila
mueve_el_cursor_2:
	ld (ix-00ch),e		;c378   ; la columna
	ld a,d			;c37b
	ld (0d0a4h),a		;c37c   ; guarda la fila del cursor
	call fila_a_direccion		;c37f   ; la fila A, como direccion de la VRAM
	ld (0d09bh),hl		;c382   ; guarda la fila de la VRAM
	ret			;c385
recorta_la_ventana:		; Que la ventana no se salga de la pantalla
	ld a,(0d0a1h)		;c386   ; la primera fila
	add a,(ix-00fh)		;c389   ; las filas
	cp 018h		;c38c   ; 24 filas
	jr c,recorta_la_ventana_1		;c38e
	ld a,017h		;c390
	sub (ix-00eh)		;c392   ; la primera fila
	ld (0d0a0h),a		;c395   ; guarda las filas de la ventana
recorta_la_ventana_1:
	ld a,(0d0a2h)		;c398   ; la primera columna
	add a,(ix-010h)		;c39b   ; las columnas
	cp 02bh		;c39e   ; 42 columnas
	ret c			;c3a0
	ld a,02ah		;c3a1
	sub (ix-00dh)		;c3a3   ; la primera columna
	ld (0d09fh),a		;c3a6   ; guarda las columnas de la ventana
	ret			;c3a9
salto_de_linea:		; Escribe un salto de linea
	ld a,00dh		;c3aa
escribe_letra:		; La letra A; de la 128 en adelante, un trozo de los que se repiten
	push ix		;c3ac
	ld ix,0d0afh		;c3ae   ; las marcas
	cp 080h		;c3b2   ; de la 128 en adelante, un trozo
	jr c,letra_suelta_1		;c3b4
	bit 2,(ix-003h)		;c3b6   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, el nombre del objeto, en minusculas
	jr z,letra_suelta_1		;c3ba
	push hl			;c3bc
	ld hl,(00108h)		;c3bd   ; los trozos de texto repetidos
	sub 07fh		;c3c0
escribe_letra_1:
	bit 7,(hl)		;c3c2   ; busca su principio
	inc hl			;c3c4
	jr z,escribe_letra_1		;c3c5
	dec a			;c3c7
	jr nz,escribe_letra_1		;c3c8
escribe_letra_2:
	ld a,(hl)			;c3ca
	add a,080h		;c3cb   ; la ultima letra lleva el bit 7
	jr c,letra_suelta_2		;c3cd
	add a,080h		;c3cf
	call letra_suelta		;c3d1   ; junta las letras hasta tener la palabra, para no partirla
	inc hl			;c3d4
	jr escribe_letra_2		;c3d5
letra_suelta:		; Junta las letras hasta tener la palabra, para no partirla
	push ix		;c3d7
letra_suelta_1:
	push hl			;c3d9
letra_suelta_2:
	push de			;c3da
	push bc			;c3db
	cp 00dh		;c3dc   ; un salto
	jr z,es_un_salto		;c3de
	cp 010h		;c3e0   ; un mando
	jr c,es_un_mando		;c3e2
	bit 0,(ix-00ah)		;c3e4   ; las letras de arriba
	jr z,letra_suelta_3		;c3e8
	or 080h		;c3ea
letra_suelta_3:
	bit 6,(ix-00ah)		;c3ec   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr z,letra_suelta_5		;c3f0
	cp 020h		;c3f2   ; un espacio: la palabra esta entera
	jr z,letra_suelta_4		;c3f4
	cp 0a0h		;c3f6
	jr z,letra_suelta_4		;c3f8
	push af			;c3fa
	ld a,(0cfb9h)		;c3fb   ; cuantas letras hay pendientes
	cp 028h		;c3fe   ; cuarenta letras, sin espacios
	call z,suelta_la_palabra		;c400   ; escribe la palabra que estaba esperando
	pop af			;c403
	res 5,(ix-00ah)		;c404   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld hl,(0cfe2h)		;c408   ; donde va la letra siguiente
	ld (hl),a			;c40b   ; la aniade
	inc hl			;c40c
	ld (0cfe2h),hl		;c40d   ; guarda donde va la letra siguiente
	ld hl,0cfb9h		;c410   ; cuantas letras hay pendientes
	inc (hl)			;c413
	jr es_un_salto_1		;c414
letra_suelta_4:
	bit 5,(ix-00ah)		;c416   ; recien saltada, los espacios no cuentan
	jr nz,es_un_salto_1		;c41a
	push af			;c41c
	call suelta_la_palabra		;c41d   ; escribe la palabra que estaba esperando
	pop af			;c420
	bit 5,(ix-00ah)		;c421   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
letra_suelta_5:
	call z,letra_a_la_ventana		;c425   ; escribe la letra y mira si se ha llenado la linea
	jr es_un_salto_1		;c428
es_un_salto:
	call suelta_la_palabra		;c42a   ; escribe la palabra que estaba esperando
	bit 7,(ix-00ah)		;c42d   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 7,(ix-00ah)		;c431   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	call z,linea_nueva		;c435   ; baja de linea y cuenta las que van
es_un_salto_1:
	pop bc			;c438
	pop de			;c439
	pop hl			;c43a
	pop ix		;c43b
	ret			;c43d
es_un_mando:
	cp 00fh		;c43e   ; 0x0F: la letra de siempre
	jr nz,es_un_mando_1		;c440
	res 0,(ix-00ah)		;c442   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr es_un_salto_1		;c446
es_un_mando_1:
	cp 00eh		;c448   ; 0x0E: la otra
	jr nz,es_un_mando_2		;c44a
	set 0,(ix-00ah)		;c44c   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr es_un_salto_1		;c450
es_un_mando_2:
	push af			;c452
	call suelta_la_palabra		;c453   ; escribe la palabra que estaba esperando
	pop af			;c456
	cp 00bh		;c457   ; 0x0B: limpia la ventana
	jr nz,es_un_mando_3		;c459
	call limpia_ventana		;c45b   ; borra la ventana y lleva el cursor arriba
	jr es_un_salto_1		;c45e
es_un_mando_3:
	cp 00ch		;c460   ; 0x0C: espera una tecla
	jr nz,es_un_salto_1		;c462
	ld a,(0d0a0h)		;c464   ; las filas de la ventana
	call pulsa_una_tecla_1		;c467
	jr es_un_salto_1		;c46a
linea_nueva:		; Baja de linea y cuenta las que van
	ld a,00dh		;c46c
	call pinta_letra		;c46e   ; pinta la letra A, o hace el salto o el borrado
cuenta_lineas:		; "(mas...)" al llenarse la ventana
	ld hl,0d09dh		;c471   ; las lineas que quedan para el (mas...)
	dec (hl)			;c474
	ret nz			;c475
	ld a,(0d0a0h)		;c476   ; otra pantalla de lineas
	ld (hl),a			;c479
	bit 6,(ix-004h)		;c47a   ; bit 6, sin (mas...); 7, dibujo pedido
	ret nz			;c47e
	bit 1,(ix-00ah)		;c47f   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ret nz			;c483
	ld l,020h		;c484
	call sitio_del_sistema		;c486   ; el mensaje del sistema L
	ld a,(0d0a5h)		;c489   ; como escribe la ventana
	push af			;c48c
	ld a,002h		;c48d   ; con la letra normal
	ld (0d0a5h),a		;c48f   ; guarda como escribe la ventana
cuenta_lineas_1:
	ld a,(hl)			;c492
	cpl			;c493
	cp 00ah		;c494
	jr z,cuenta_lineas_2		;c496
	inc hl			;c498
	call escribe_letra		;c499   ; la letra A
	jr cuenta_lineas_1		;c49c
cuenta_lineas_2:
	pop af			;c49e
	ld (0d0a5h),a		;c49f   ; guarda como escribe la ventana
	bit 1,(ix+031h)		;c4a2   ; la 49: como se cuenta
	jr z,cuenta_lineas_3		;c4a6
	ld a,(0d0dfh)		;c4a8   ; el tiempo para escribir
	or a			;c4ab
	jr z,cuenta_lineas_3		;c4ac
	call lee_tecla_o_tiempo		;c4ae   ; con tiempo
	jr cuenta_lineas_4		;c4b1
cuenta_lineas_3:
	call lee_tecla		;c4b3   ; sin el
cuenta_lineas_4:
	ld a,(0d0a3h)		;c4b6   ; la columna del cursor
	cp (ix-00dh)		;c4b9   ; la primera columna
	ret z			;c4bc
	ld a,008h		;c4bd
	call pinta_letra		;c4bf   ; pinta la letra A, o hace el salto o el borrado
	ld a,020h		;c4c2
	call pinta_letra		;c4c4   ; pinta la letra A, o hace el salto o el borrado
	ld a,008h		;c4c7
	call pinta_letra		;c4c9   ; pinta la letra A, o hace el salto o el borrado
	jr cuenta_lineas_4		;c4cc
letra_a_la_ventana:		; Escribe la letra y mira si se ha llenado la linea
	ld e,a			;c4ce
	push de			;c4cf
	call pinta_letra		;c4d0   ; pinta la letra A, o hace el salto o el borrado
	pop de			;c4d3
	res 7,(ix-00ah)		;c4d4   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld a,(0d0a3h)		;c4d8   ; la columna del cursor
	cp (ix-00dh)		;c4db   ; la primera columna
	ret nz			;c4de
	ld a,e			;c4df
	cp 020h		;c4e0   ; un espacio al final no pasa a la otra linea
	jr nz,letra_a_la_ventana_1		;c4e2
	bit 6,(ix-00ah)		;c4e4   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr z,letra_a_la_ventana_1		;c4e8
	set 5,(ix-00ah)		;c4ea   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
letra_a_la_ventana_1:
	call cuenta_lineas		;c4ee   ; "
	set 7,(ix-00ah)		;c4f1   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ret			;c4f5
suelta_la_palabra:		; Escribe la palabra que estaba esperando; si no cabe, en la linea siguiente
	bit 6,(ix-00ah)		;c4f6   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ret z			;c4fa
	ld a,(0cfb9h)		;c4fb   ; cuantas letras hay pendientes
	or a			;c4fe
	ret z			;c4ff
	ld a,(0d0a2h)		;c500   ; la primera columna
	add a,(ix-010h)		;c503   ; las columnas
	ld hl,0d0a3h		;c506   ; la columna del cursor
	sub (hl)			;c509   ; lo que queda de linea
	ld hl,0cfb9h		;c50a   ; cuantas letras hay pendientes
	cp (hl)			;c50d
	jr z,suelta_la_palabra_1		;c50e   ; cabe justo?
	jr nc,suelta_la_palabra_2		;c510
	ld a,(0d0a3h)		;c512   ; no cabe: a la linea siguiente
	cp (ix-00dh)		;c515   ; la primera columna
	call nz,linea_nueva		;c518   ; baja de linea y cuenta las que van
	jr suelta_la_palabra_2		;c51b
suelta_la_palabra_1:
	set 5,(ix-00ah)		;c51d   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
suelta_la_palabra_2:
	ld bc,(0cfb8h)		;c521   ; las letras pendientes
	ld hl,0cfbah		;c525   ; la palabra pendiente
suelta_la_palabra_3:
	ld a,(hl)			;c528   ; letra a letra
	push hl			;c529
	push bc			;c52a
	call letra_a_la_ventana		;c52b   ; escribe la letra y mira si se ha llenado la linea
	pop bc			;c52e
	pop hl			;c52f
	inc hl			;c530
	djnz suelta_la_palabra_3		;c531
	jr olvida_la_palabra_1		;c533
olvida_la_palabra:		; Vacia la palabra pendiente
	res 5,(ix-00ah)		;c535   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
olvida_la_palabra_1:
	ld hl,0cfbah		;c539   ; la palabra pendiente
	ld (0cfe2h),hl		;c53c   ; guarda donde va la letra siguiente
	xor a			;c53f
	ld (0cfb9h),a		;c540   ; guarda cuantas letras hay pendientes
	ret			;c543
pinta_letra:		; Pinta la letra A, o hace el salto o el borrado
	push hl			;c544
	push de			;c545
	push bc			;c546
	push af			;c547
	call quita_el_cursor		;c548   ; quita el cursor, si estaba
	pop af			;c54b
	cp 008h		;c54c
	call z,atras		;c54e   ; una letra hacia atras
	cp 00dh		;c551
	call z,baja_de_linea		;c553   ; al principio de la linea siguiente
	or a			;c556
	call nz,dibuja_letra		;c557   ; letras de seis puntos
	call quita_el_cursor		;c55a   ; quita el cursor, si estaba
	pop bc			;c55d
	pop de			;c55e
	pop hl			;c55f
	ret			;c560
quita_el_cursor:		; Quita el cursor, si estaba
	bit 3,(ix-00ah)		;c561   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ret z			;c565
pon_cursor:		; Pinta un "_" en el sitio de la letra
	set 4,(ix-00ah)		;c566   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld a,05fh		;c56a
	call dibuja_letra		;c56c   ; letras de seis puntos
	res 4,(ix-00ah)		;c56f   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
atras:		; Una letra hacia atras
	ld hl,0d0a3h		;c573   ; la columna del cursor
	ld a,(0d0a2h)		;c576   ; la primera columna
	cp (hl)			;c579
	jr z,atras_1		;c57a
	dec (hl)			;c57c
	jr atras_2		;c57d
atras_1:
	ld hl,0d0a1h		;c57f   ; la primera fila
	ld a,(0d0a4h)		;c582   ; la fila del cursor
	cp (hl)			;c585
	jr z,atras_2		;c586
	dec a			;c588
	ld (0d0a4h),a		;c589   ; a la linea de arriba
	call fila_a_direccion		;c58c   ; la fila A, como direccion de la VRAM
	ld (0d09bh),hl		;c58f   ; guarda la fila de la VRAM
	ld a,(0d0a2h)		;c592   ; la primera columna
	add a,(ix-010h)		;c595   ; las columnas
	dec a			;c598
	ld (0d0a3h),a		;c599   ; guarda la columna del cursor
atras_2:
	xor a			;c59c
	ret			;c59d
baja_de_linea:		; Al principio de la linea siguiente
	ld a,(0d0a2h)		;c59e   ; la primera columna
	add a,(ix-010h)		;c5a1   ; las columnas
	cp (ix-00ch)		;c5a4   ; la columna
	jr z,baja_de_linea_1		;c5a7
	ld a,020h		;c5a9
	call dibuja_letra		;c5ab   ; letras de seis puntos
	jr baja_de_linea		;c5ae
baja_de_linea_1:
	ld hl,0d0a4h		;c5b0   ; la fila del cursor
	ld a,(0d0a1h)		;c5b3   ; la primera fila
	add a,(ix-00fh)		;c5b6   ; las filas
	cp (hl)			;c5b9
	jr z,baja_de_linea_2		;c5ba
	inc (hl)			;c5bc   ; una linea mas
	ld a,(hl)			;c5bd
	call fila_a_direccion		;c5be   ; la fila A, como direccion de la VRAM
	ld (0d09bh),hl		;c5c1   ; guarda la fila de la VRAM
baja_de_linea_2:
	call z,sube_la_ventana		;c5c4   ; la ultima: sube todo
	ld a,(0d0a2h)		;c5c7   ; la primera columna
	ld (0d0a3h),a		;c5ca   ; guarda la columna del cursor
	xor a			;c5cd
	ret			;c5ce
dibuja_letra:		; Letras de seis puntos: caben 42 por linea, a caballo entre dos bytes
	push af			;c5cf
	ld a,(0d0a2h)		;c5d0   ; la primera columna
	add a,(ix-010h)		;c5d3   ; las columnas
	cp (ix-00ch)		;c5d6   ; se ha acabado la linea?
	jp nz,dibuja_letra_1		;c5d9
	call baja_de_linea		;c5dc   ; al principio de la linea siguiente
dibuja_letra_1:
	ld a,(0d0a3h)		;c5df   ; la columna del cursor
	call letra_a_punto		;c5e2   ; la columna A, en casillas
	and 003h		;c5e5
	bit 1,a		;c5e7   ; seis puntos por letra: cuatro letras, tres casillas
	jr z,dibuja_letra_2		;c5e9
	inc hl			;c5eb
dibuja_letra_2:
	sla l		;c5ec
	rl h		;c5ee
	sla l		;c5f0
	rl h		;c5f2
	sla l		;c5f4
	rl h		;c5f6   ; por ocho
	ld de,(0d09bh)		;c5f8   ; la fila de la VRAM
	add hl,de			;c5fc
	push af			;c5fd
	call para_leer		;c5fe   ; lee de la VRAM las dos casillas
	ld b,010h		;c601   ; dos casillas, dieciseis lineas
	ld de,0cf9fh		;c603   ; las dos casillas de la letra
dibuja_letra_3:
	in a,(098h)		;c606   ; las lee
	ld (de),a			;c608
	inc de			;c609
	djnz dibuja_letra_3		;c60a
	pop af			;c60c
	ex (sp),hl			;c60d
	push hl			;c60e
	rlca			;c60f
	ld d,000h		;c610
	ld e,a			;c612
	ld bc,0ffffh		;c613
	bit 4,(ix-00ah)		;c616   ; el cursor no borra
	jr nz,dibuja_letra_4		;c61a
	ld hl,0c6a3h		;c61c
	add hl,de			;c61f
	ld c,(hl)			;c620
	inc hl			;c621
	ld b,(hl)			;c622
dibuja_letra_4:
	rlc e		;c623
	rlc e		;c625
	ld hl,0c683h		;c627
	add hl,de			;c62a
	ld (0c642h),hl		;c62b   ; cambia el "call" de 0xC641
	ld de,(0aff7h)		;c62e   ; la letra
	pop af			;c632   ; la letra, por ocho
	ld l,a			;c633
	ld h,000h		;c634
	add hl,hl			;c636
	add hl,hl			;c637
	add hl,hl			;c638
	add hl,de			;c639
	ld de,0cf9fh		;c63a   ; las dos casillas de la letra
	ld a,008h		;c63d   ; ocho lineas
dibuja_letra_5:
	ex af,af'			;c63f
una_linea_de_letra:
	push hl			;c640
	call 0c683h		;c641
	ld a,(de)			;c644   ; el hueco de la letra
	and b			;c645
	xor h			;c646   ; y la letra
	ld (de),a			;c647
	inc de			;c648
	inc de			;c649   ; la casilla de al lado
	inc de			;c64a
	inc de			;c64b
	inc de			;c64c
	inc de			;c64d
	inc de			;c64e
	inc de			;c64f
	ld a,(de)			;c650
	and c			;c651
	xor l			;c652
	ld (de),a			;c653
	dec de			;c654
	dec de			;c655
	dec de			;c656
	dec de			;c657
	dec de			;c658
	dec de			;c659
	dec de			;c65a
	pop hl			;c65b
	inc hl			;c65c
	ex af,af'			;c65d
	dec a			;c65e
	jr nz,dibuja_letra_5		;c65f
	pop hl			;c661
	call para_escribir		;c662   ; y las escribe
	ld de,0cf9fh		;c665   ; las dos casillas de la letra
	ld b,010h		;c668
una_linea_de_letra_1:
	ld a,(de)			;c66a
	out (098h),a		;c66b   ; las escribe
	inc de			;c66d
	djnz una_linea_de_letra_1		;c66e
	set 5,h		;c670   ; los colores
	call para_escribir		;c672   ; prepara la VRAM para escribir en HL
	ld a,(0cf9ch)		;c675   ; el color y su mascara
	ld b,010h		;c678
una_linea_de_letra_2:
	out (098h),a		;c67a   ; a la VRAM
	djnz una_linea_de_letra_2		;c67c
	ld hl,0d0a3h		;c67e   ; la columna del cursor
	inc (hl)			;c681
	ret			;c682

; ----------------------------------------------------------------------
; DATOS corre_letra: Cuatro trozos de codigo, uno por cada manera de caer la
;   letra
;   0xc683..0xc6a3  (32 bytes)
DATA_corre_letra:
	defb 066h,02eh,000h,0c9h,000h,000h,000h,000h	; c683  f.......
	defb 06eh,026h,000h,029h,029h,0c9h,000h,000h	; c68b  n&.))...
	defb 06eh,026h,000h,029h,029h,029h,029h,0c9h	; c693  n&.)))).
	defb 06eh,026h,000h,0cbh,03dh,0cbh,03dh,0c9h	; c69b  n&..=.=.

; ----------------------------------------------------------------------
; DATOS mascaras_de_letra: Lo que se borra en cada caso
;   0xc6a3..0xc6ab  (8 bytes)
DATA_mascaras_de_letra:
	defb 0ffh,003h	; c6a3
	defb 00fh,0fch	; c6a5
	defb 03fh,0f0h	; c6a7
	defb 0c0h,0ffh	; c6a9

; ======================================================================
; CODIGO 0xc6ab..0xc78d  (226 bytes)
; ======================================================================


cursor_visible:		; Enseniar el cursor
	push hl			;c6ab
	bit 3,(ix-00ah)		;c6ac   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr nz,cursor_oculto_1		;c6b0
	set 3,(ix-00ah)		;c6b2   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	call pon_cursor		;c6b6   ; pinta un "_" en el sitio de la letra
	jr cursor_oculto_1		;c6b9
cursor_oculto:		; Esconder el cursor
	push hl			;c6bb
	call quita_el_cursor		;c6bc   ; quita el cursor, si estaba
	res 3,(ix-00ah)		;c6bf   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
cursor_oculto_1:
	pop hl			;c6c3
	ret			;c6c4
sube_la_ventana:		; Corre el texto una linea hacia arriba, leyendo y escribiendo en la VRAM
	call ancho_en_bytes		;c6c5   ; cuantas casillas ocupa la ventana a lo ancho
	ld a,(0d0a0h)		;c6c8   ; las filas de la ventana
	ld c,(ix-00eh)		;c6cb   ; la primera fila
	or a			;c6ce
	jr z,sube_la_ventana_6		;c6cf
	ld b,a			;c6d1   ; fila a fila
	ld a,(0d09eh)		;c6d2   ; las casillas de ancho
	sla a		;c6d5   ; por ocho
	sla a		;c6d7
	sla a		;c6d9
sube_la_ventana_1:
	push bc			;c6db
	push af			;c6dc
	ld a,c			;c6dd
	inc a			;c6de   ; la de abajo
	call sitio_de_la_fila		;c6df   ; la direccion donde empieza la fila en la ventana
	call para_leer		;c6e2   ; prepara la VRAM para leer de HL
	pop af			;c6e5
	push af			;c6e6
	ld b,a			;c6e7
	ld de,0d4b8h		;c6e8   ; sitio de paso
sube_la_ventana_2:
	in a,(098h)		;c6eb   ; los puntos de la fila de abajo
	ld (de),a			;c6ed
	inc de			;c6ee
	djnz sube_la_ventana_2		;c6ef
	set 5,h		;c6f1
	call para_leer		;c6f3   ; prepara la VRAM para leer de HL
	pop af			;c6f6
	push af			;c6f7
	ld b,a			;c6f8
sube_la_ventana_3:
	in a,(098h)		;c6f9   ; y sus colores
	ld (de),a			;c6fb
	inc de			;c6fc
	djnz sube_la_ventana_3		;c6fd
	ld a,c			;c6ff
	call sitio_de_la_fila		;c700   ; la direccion donde empieza la fila en la ventana
	call para_escribir		;c703   ; prepara la VRAM para escribir en HL
	pop af			;c706
	push af			;c707
	ld b,a			;c708
	ld de,0d4b8h		;c709   ; sitio de paso
sube_la_ventana_4:
	ld a,(de)			;c70c   ; y las escribe en la de arriba
	out (098h),a		;c70d   ; a la VRAM
	inc de			;c70f
	djnz sube_la_ventana_4		;c710
	set 5,h		;c712
	call para_escribir		;c714   ; prepara la VRAM para escribir en HL
	pop af			;c717
	push af			;c718
	ld b,a			;c719
sube_la_ventana_5:
	ld a,(de)			;c71a
	out (098h),a		;c71b   ; a la VRAM
	inc de			;c71d
	djnz sube_la_ventana_5		;c71e
	pop af			;c720
	pop bc			;c721
	inc c			;c722
	djnz sube_la_ventana_1		;c723
sube_la_ventana_6:
	ld b,001h		;c725
	jr borra_la_ventana_1		;c727
borra_la_ventana:		; Borra la ventana entera
	ld b,(ix-00fh)		;c729   ; las filas
	inc b			;c72c
	ld c,(ix-00eh)		;c72d   ; la primera fila
borra_la_ventana_1:
	call ancho_en_bytes		;c730   ; cuantas casillas ocupa la ventana a lo ancho
borra_filas:		; Borra B filas desde la C
	ld (0d09eh),a		;c733   ; guarda las casillas de ancho
	sla a		;c736
	sla a		;c738
	sla a		;c73a
borra_filas_1:
	push bc			;c73c
	push af			;c73d
	ld a,c			;c73e
	call sitio_de_la_fila		;c73f   ; la direccion donde empieza la fila en la ventana
	call para_escribir		;c742   ; prepara la VRAM para escribir en HL
	pop af			;c745
	push af			;c746
	ld b,a			;c747
	xor a			;c748   ; a cero
borra_filas_2:
	out (098h),a		;c749   ; a cero
	djnz borra_filas_2		;c74b
	set 5,h		;c74d   ; los colores
	call para_escribir		;c74f   ; prepara la VRAM para escribir en HL
	pop af			;c752
	push af			;c753
	ld b,a			;c754
	ld a,(0cf9ch)		;c755   ; el color y su mascara
borra_filas_3:
	out (098h),a		;c758   ; y su color
	djnz borra_filas_3		;c75a
	pop af			;c75c
	pop bc			;c75d
	inc c			;c75e
	djnz borra_filas_1		;c75f
	ret			;c761
ancho_en_bytes:		; Cuantas casillas ocupa la ventana a lo ancho
	push bc			;c762
	push hl			;c763
	ld a,(0d09fh)		;c764   ; las columnas de la ventana
	ld b,a			;c767
	srl a		;c768
	srl a		;c76a
	ld c,a			;c76c
	add a,a			;c76d
	add a,c			;c76e
	ld c,a			;c76f   ; por tres
	ld a,(0d0a2h)		;c770   ; la primera columna
	and 003h		;c773
	sla a		;c775
	sla a		;c777
	ld e,a			;c779
	ld a,b			;c77a
	and 003h		;c77b
	add a,e			;c77d
	ld e,a			;c77e
	ld d,000h		;c77f
	ld hl,0c78dh		;c781
	add hl,de			;c784
	ld a,(hl)			;c785   ; las que tocan por los lados
	add a,c			;c786
	ld (0d09eh),a		;c787   ; guarda las casillas de ancho
	pop hl			;c78a
	pop bc			;c78b
	ret			;c78c

; ----------------------------------------------------------------------
; DATOS casillas: Las casillas de mas segun donde empiece y acabe la ventana
;   0xc78d..0xc79d  (16 bytes)
DATA_casillas:
	defb 000h,001h,002h,003h	; c78d
	defb 001h,002h,003h,003h	; c791
	defb 001h,002h,002h,003h	; c795
	defb 001h,001h,002h,003h	; c799

; ======================================================================
; CODIGO 0xc79d..0xc7cb  (46 bytes)
; ======================================================================


sitio_de_la_fila:		; La direccion donde empieza la fila en la ventana
	call fila_a_direccion		;c79d   ; la fila A, como direccion de la VRAM
	push hl			;c7a0
	ld a,(0d0a2h)		;c7a1   ; la primera columna
	call letra_a_punto		;c7a4   ; la columna A, en casillas
	and 003h		;c7a7
	jr z,sitio_de_la_fila_1		;c7a9
	dec a			;c7ab
	ld e,a			;c7ac
	add hl,de			;c7ad
sitio_de_la_fila_1:
	sla l		;c7ae   ; por ocho
	rl h		;c7b0
	sla l		;c7b2
	rl h		;c7b4
	sla l		;c7b6
	rl h		;c7b8
	pop de			;c7ba
	add hl,de			;c7bb
	ret			;c7bc
letra_a_punto:		; La columna A, en casillas: tres por cada cuatro letras
	ld e,a			;c7bd
	srl e		;c7be
	srl e		;c7c0
	ld d,000h		;c7c2
	ld hl,00000h		;c7c4
	add hl,de			;c7c7
	add hl,de			;c7c8
	add hl,de			;c7c9
	ret			;c7ca

; ----------------------------------------------------------------------
; DATOS un_ret: Un ret suelto, al que nadie salta
;   0xc7cb..0xc7cc  (1 bytes)
DATA_un_ret:
	defb 0c9h	; c7cb

; ======================================================================
; CODIGO 0xc7cc..0xc947  (379 bytes)
; ======================================================================


fila_a_direccion:		; La fila A, como direccion de la VRAM
	ld h,a			;c7cc
	ld l,000h		;c7cd
	ret			;c7cf
para_escribir:		; Prepara la VRAM para escribir en HL
	ld a,l			;c7d0
	out (099h),a		;c7d1   ; el puerto de mandos
	ld a,h			;c7d3
	and 03fh		;c7d4
	or 040h		;c7d6
	out (099h),a		;c7d8   ; la direccion de la VRAM
	ex (sp),hl			;c7da   ; una espera para el VDP
	ex (sp),hl			;c7db
	ret			;c7dc
para_leer:		; Prepara la VRAM para leer de HL
	ld a,l			;c7dd
	out (099h),a		;c7de   ; la direccion de la VRAM
	ld a,h			;c7e0
	and 03fh		;c7e1
	out (099h),a		;c7e3   ; la direccion de la VRAM
	ex (sp),hl			;c7e5
	ex (sp),hl			;c7e6
	ret			;c7e7
pon_borde:		; El borde, de color A
	ld (0f3ebh),a		;c7e8
	call con_la_bios		;c7eb   ; pone la BIOS
	call 00062h		;c7ee   ; BIOS CHGCLR - Changes the screen colors | CHGCLR
	jp con_toda_la_ram		;c7f1   ; pone toda la RAM
con_la_bios:		; Pone la BIOS
	ld a,(0b008h)		;c7f4   ; las ranuras con la BIOS
	out (0a8h),a		;c7f7
	ei			;c7f9   ; con interrupciones
	ret			;c7fa
con_toda_la_ram:		; Pone toda la RAM
	di			;c7fb   ; sin interrupciones
	ld a,(0b009h)		;c7fc   ; las ranuras con toda la RAM
	out (0a8h),a		;c7ff
	ret			;c801
un_halt:		; Espera una interrupcion
	halt			;c802
	ret			;c803

; ----------------------------------------------------------------------
; ===== LA CINTA =====
; ----------------------------------------------------------------------
graba:		; Graba la partida en la cinta
	push iy		;c804
	call con_la_bios		;c806   ; pone la BIOS
	di			;c809
	pop de			;c80a
	ld bc,0000fh		;c80b   ; quince bytes
	xor a			;c80e   ; la cabecera, quince bytes
	call graba_bloque		;c80f   ; graba un bloque de BC bytes desde DE
	ld c,(iy+003h)		;c812   ; lo que ocupa
	ld b,(iy+004h)		;c815   ; y byte alto
	ld e,(iy+005h)		;c818   ; donde va
	ld d,(iy+006h)		;c81b   ; y byte alto
	ld a,0ffh		;c81e   ; los datos
	call graba_bloque		;c820   ; graba un bloque de BC bytes desde DE
	jp con_toda_la_ram		;c823   ; pone toda la RAM
graba_bloque:		; Graba un bloque de BC bytes desde DE
	push bc			;c826
	push de			;c827
	push af			;c828
	call 000eah		;c829   ; BIOS TAPOON - Turns on the cassette motor and writes the header | TAPOON
	pop af			;c82c
	call 000edh		;c82d   ; BIOS TAPOUT - Writes data on the tape | TAPOUT
	ld hl,00000h		;c830
	pop de			;c833
	pop bc			;c834
graba_bloque_1:
	push bc			;c835
	push de			;c836
	ld a,(de)			;c837   ; un byte
	ld e,a			;c838
	ld d,000h		;c839
	add hl,de			;c83b   ; suma lo grabado
	push hl			;c83c   ; a la cinta
	call 000edh		;c83d   ; BIOS TAPOUT - Writes data on the tape
	call 000b7h		;c840   ; BIOS BREAKX - Tests status of CTRL-STOP | BREAKX
	jr c,cinta_cortada_1		;c843   ; CTRL+STOP
	pop hl			;c845
	pop de			;c846
	pop bc			;c847
	inc de			;c848
	dec bc			;c849
	ld a,b			;c84a
	or c			;c84b
	jr nz,graba_bloque_1		;c84c   ; quedan?
	ld a,l			;c84e
	call 000edh		;c84f   ; BIOS TAPOUT - Writes data on the tape | y la suma
	call 000f0h		;c852   ; BIOS TAPOOF - Stops writing on the tape | TAPOOF
	ret			;c855
cinta_cortada:		; Se ha pulsado CTRL+STOP
	call 000e7h		;c856   ; BIOS TAPIOF - Stops reading from the tape
	jr cinta_cortada_2		;c859
cinta_cortada_1:
	call 000f0h		;c85b   ; BIOS TAPOOF - Stops writing on the tape
cinta_cortada_2:
	call con_toda_la_ram		;c85e   ; pone toda la RAM
	ld a,065h		;c861
	jp sale_con_error		;c863
carga:		; Carga la partida de la cinta
	call con_la_bios		;c866   ; pone la BIOS
	di			;c869
carga_1:
	ld de,0d6b8h		;c86a   ; la cabecera que se lee de la cinta
	ld bc,0000fh		;c86d
	xor a			;c870
	call lee_bloque		;c871   ; busca una cabecera
	jr nz,carga_1		;c874
	set 6,(ix-004h)		;c876   ; bit 6, sin (mas...); 7, dibujo pedido
	ld hl,0c947h		;c87a
	ld b,008h		;c87d
	call escribe_b_letras		;c87f   ; escribe B letras desde HL
	ld hl,0d6bfh		;c882   ; su nombre
	ld b,008h		;c885
	call escribe_b_letras		;c887   ; escribe B letras desde HL
	call salto_de_linea		;c88a   ; escribe un salto de linea
	res 6,(ix-004h)		;c88d   ; bit 6, sin (mas...); 7, dibujo pedido
	push iy		;c891
	pop hl			;c893
	ld de,00007h		;c894
	add hl,de			;c897   ; detras de la ficha, el nombre
	ld de,0d6bfh		;c898   ; su nombre
	ld b,008h		;c89b
carga_2:
	ld a,(de)			;c89d
	cp (hl)			;c89e   ; es la que se pide?
	inc hl			;c89f
	inc de			;c8a0
	jr nz,carga_1		;c8a1   ; es otro
	djnz carga_2		;c8a3
	set 6,(ix-004h)		;c8a5   ; bit 6, sin (mas...); 7, dibujo pedido
	ld hl,0c94fh		;c8a9
	ld b,00ch		;c8ac
	call escribe_b_letras		;c8ae   ; escribe B letras desde HL
	res 6,(ix-004h)		;c8b1   ; bit 6, sin (mas...); 7, dibujo pedido
	ld a,(iy+003h)		;c8b5   ; lo que pide la ficha, o lo que diga la cinta
	ld b,(iy+004h)		;c8b8   ; y byte alto
	ld c,a			;c8bb
	or b			;c8bc
	jr nz,carga_3		;c8bd
	ld bc,(0d6bbh)		;c8bf   ; lo que ocupa el fichero
	jr carga_4		;c8c3
carga_3:
	ld hl,(0d6bbh)		;c8c5   ; lo que ocupa el fichero
	or a			;c8c8
	sbc hl,bc		;c8c9
	jr nc,carga_4		;c8cb
	ld c,l			;c8cd
	ld b,h			;c8ce
carga_4:
	ld a,(iy+005h)		;c8cf   ; donde va
	ld d,(iy+006h)		;c8d2   ; y byte alto
	ld e,a			;c8d5
	or d			;c8d6
	jr nz,carga_5		;c8d7
	ld de,(0d6bdh)		;c8d9   ; donde va
carga_5:
	ld a,0ffh		;c8dd
	call lee_bloque		;c8df   ; los datos
	jp nz,cinta_mal_1		;c8e2
	jp con_toda_la_ram		;c8e5   ; pone toda la RAM
lee_bloque:		; Lee un bloque de BC bytes en DE; NZ, no era ese
	push de			;c8e8
	push bc			;c8e9
	push af			;c8ea
	call 000e1h		;c8eb   ; BIOS TAPION - Reads the header block after turning the cassette motor on | TAPION
	jp c,cinta_cortada		;c8ee
	call 000e4h		;c8f1   ; BIOS TAPIN - Reads data from the tape | TAPIN
	jp c,cinta_mal		;c8f4
	ld l,a			;c8f7
	pop af			;c8f8
	cp l			;c8f9   ; la clase de bloque: cabecera o datos
	ld hl,00000h		;c8fa
	pop bc			;c8fd
	pop de			;c8fe
	jr z,lee_bloque_1		;c8ff
	call 000e7h		;c901   ; BIOS TAPIOF - Stops reading from the tape
	ld a,0ffh		;c904
	or a			;c906
	ret			;c907
lee_bloque_1:
	push bc			;c908
	push de			;c909
	push hl			;c90a
	call 000e4h		;c90b   ; BIOS TAPIN - Reads data from the tape
	jp c,cinta_mal		;c90e
	pop hl			;c911
	pop de			;c912   ; a su sitio
	ld (de),a			;c913
	ld c,a			;c914
	ld b,000h		;c915
	add hl,bc			;c917
	call 000b7h		;c918   ; BIOS BREAKX - Tests status of CTRL-STOP
	jp c,cinta_cortada		;c91b
	pop bc			;c91e
	inc de			;c91f
	dec bc			;c920
	ld a,b			;c921
	or c			;c922
	jr nz,lee_bloque_1		;c923
	push hl			;c925
	call 000e4h		;c926   ; BIOS TAPIN - Reads data from the tape | la suma
	jp c,cinta_mal		;c929
	call 000e7h		;c92c   ; BIOS TAPIOF - Stops reading from the tape
	pop hl			;c92f
	cp l			;c930   ; no cuadra
	jr nz,cinta_mal_1		;c931
	ret			;c933
cinta_mal:		; Error de cinta
	call 000e7h		;c934   ; BIOS TAPIOF - Stops reading from the tape
cinta_mal_1:
	call con_toda_la_ram		;c937   ; pone toda la RAM
	ld a,066h		;c93a
	jp sale_con_error		;c93c
escribe_b_letras:		; Escribe B letras desde HL
	ld a,(hl)			;c93f
	call escribe_letra		;c940   ; la letra A
	inc hl			;c943
	djnz escribe_b_letras		;c944
	ret			;c946

; ----------------------------------------------------------------------
; DATOS texto_de_carga: "Nombre: Cargando..."
;   0xc947..0xc95b  (20 bytes)
DATA_texto_de_carga:
	defb 04eh,06fh,06dh,062h,072h,065h,03ah,020h	; c947  Nombre: 
	defb 043h,061h,072h,067h,061h,06eh,064h,06fh,02eh,02eh,02eh,00dh	; c94f  Cargando....

; ======================================================================
; CODIGO 0xc95b..0xca37  (220 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS DIBUJOS =====
; Son listas de ordenes, las mismas que usaba el Spectrum: PLOT, LINE, FILL, GOSUB, TEXT, PAPER, INK y el final. src/dibujos_a.asm las lleva escritas.
; ----------------------------------------------------------------------
dibujo_de_localidad:		; El dibujo de la localidad E, si lo tiene
	res 7,(ix-004h)		;c95b   ; bit 6, sin (mas...); 7, dibujo pedido
pinta_dibujo:		; El dibujo E
	xor a			;c95f
	ld (0d0d7h),a		;c960   ; guarda 128: la localidad tiene dibujo
	bit 5,(ix+01dh)		;c963   ; la marca 29: que se hace con los dibujos
	ret nz			;c967
	call ficha_del_dibujo		;c968   ; los seis bytes de ventana del dibujo E
	bit 7,(hl)		;c96b   ; tiene dibujo?
	jp z,dibujo_sin_ventana		;c96d
	dec a			;c970
	ld (0d0d7h),a		;c971   ; guarda 128: la localidad tiene dibujo
	call prepara_dibujo		;c974   ; la trama, el borde y la ventana del dibujo
	bit 3,(ix+01dh)		;c977   ; la marca 29: que se hace con los dibujos
	call nz,pon_borde		;c97b   ; borde nuevo?
	call limpia_ventana		;c97e   ; borra la ventana y lleva el cursor arriba
	call recorre_dibujo		;c981   ; va orden a orden por el dibujo E
	bit 4,(ix+01dh)		;c984   ; la marca 29: que se hace con los dibujos
	call nz,lee_tecla		;c988   ; espera una tecla
	ld a,(0cf9eh)		;c98b   ; el borde de antes
	call pon_borde		;c98e   ; el borde, de color A
	ret			;c991
ventana_del_dibujo:		; Prepara la ventana del dibujo E
	bit 5,(ix+01dh)		;c992   ; la marca 29: que se hace con los dibujos
	ret nz			;c996
	call ficha_del_dibujo		;c997   ; los seis bytes de ventana del dibujo E
	bit 7,(hl)		;c99a
	ret z			;c99c
	call pon_ventana_del_dibujo		;c99d   ; los colores y la ventana que pide el dibujo
	call limpia_ventana		;c9a0   ; borra la ventana y lleva el cursor arriba
	ret			;c9a3
prepara_dibujo:		; La trama, el borde y la ventana del dibujo
	ld a,(0cf99h)		;c9a4   ; como se pinta
	and 00fh		;c9a7
	ld (0cf99h),a		;c9a9   ; guarda como se pinta
	ld a,(0f3ebh)		;c9ac
	ld (0cf9eh),a		;c9af   ; guarda el borde de antes
pon_ventana_del_dibujo:		; Los colores y la ventana que pide el dibujo
	inc hl			;c9b2
	ld a,(hl)			;c9b3
	push af			;c9b4
	inc hl			;c9b5
	ld a,(hl)			;c9b6
	ld (0d0a1h),a		;c9b7   ; la fila
	inc hl			;c9ba
	ld a,(hl)			;c9bb
	ld (0d0a2h),a		;c9bc   ; la columna
	inc hl			;c9bf
	ld a,(hl)			;c9c0
	dec a			;c9c1
	ld (0d0a0h),a		;c9c2   ; las filas
	inc hl			;c9c5
	ld a,(hl)			;c9c6
	ld (0d09fh),a		;c9c7   ; las columnas
	push de			;c9ca
	call recorta_la_ventana		;c9cb   ; que la ventana no se salga de la pantalla
	pop de			;c9ce
	pop af			;c9cf
	ld l,a			;c9d0
	ld h,000h		;c9d1
	ld (0cf9ch),hl		;c9d3   ; guarda el color y su mascara
	ld l,h			;c9d6
	ld (0cf9ah),hl		;c9d7   ; guarda el punto donde esta el lapiz
	ret			;c9da
dibujo_sin_ventana:
	bit 7,(ix-004h)		;c9db   ; bit 6, sin (mas...); 7, dibujo pedido
	ret z			;c9df
recorre_dibujo:		; Va orden a orden por el dibujo E
	push ix		;c9e0
	push iy		;c9e2
	ld d,000h		;c9e4
	ld hl,(0aff1h)		;c9e6   ; la tabla de los dibujos
	ex de,hl			;c9e9
	add hl,hl			;c9ea
	add hl,de			;c9eb   ; dos bytes por dibujo
	ld e,(hl)			;c9ec
	inc hl			;c9ed
	ld d,(hl)			;c9ee
	push de			;c9ef
	pop ix		;c9f0
	ld iy,0cf97h		;c9f2   ; los signos
	ld a,000h		;c9f6
	ld (0cf15h),a		;c9f8   ; guarda la escala del trozo
	ld (0cf16h),a		;c9fb   ; sin signos cambiados
	ld (0cf98h),a		;c9fe   ; guarda cuantos dibujos hay abiertos
	call orden_de_dibujo		;ca01   ; ejecuta la orden de dibujo de IX
	pop iy		;ca04
	pop ix		;ca06
	ret			;ca08
ficha_del_dibujo:		; Los seis bytes de ventana del dibujo E
	ld hl,(0aff3h)		;ca09   ; las ventanas de los dibujos
	ld d,000h		;ca0c
	add hl,de			;ca0e
	add hl,de			;ca0f
	add hl,de			;ca10
	add hl,de			;ca11
	add hl,de			;ca12
	add hl,de			;ca13
	ret			;ca14
avanza_3:		; Salta tres bytes de dibujo
	ld e,003h		;ca15
	jp avanza_E		;ca17   ; salta E bytes de dibujo
avanza_1:		; Salta uno. Nadie la llama
	ld e,001h		;ca1a
avanza_E:		; Salta E bytes de dibujo
	ld d,000h		;ca1c
	add ix,de		;ca1e
orden_de_dibujo:		; Ejecuta la orden de dibujo de IX
	ld a,(ix+000h)		;ca20   ; la orden
	and 007h		;ca23   ; los tres bits de abajo
	sla a		;ca25   ; por dos
	ld hl,0ca37h		;ca27
	ld e,a			;ca2a
	ld d,000h		;ca2b
	add hl,de			;ca2d
	ld (0cf13h),ix		;ca2e   ; por donde va
	ld a,(hl)			;ca32
	inc hl			;ca33
	ld h,(hl)			;ca34
	ld l,a			;ca35   ; y salta
	jp (hl)			;ca36

; ----------------------------------------------------------------------
; DATOS tabla_de_dibujo: Las ocho ordenes: PLOT, LINE, FILL, GOSUB, TEXT,
;   PAPER, INK y el final
;   0xca37..0xca47  (16 bytes)
DATA_tabla_de_dibujo:
	defw 0ca47h,0ca58h,0caa6h,0cb40h,0cb94h,0cc1ah,0cc2eh,0cc55h	; ca37

; ======================================================================
; CODIGO 0xca47..0xcac5  (126 bytes)
; ======================================================================


d_plot:
	ld a,(ix+000h)		;ca47   ; la orden
	call modo_de_trazo		;ca4a   ; como se pinta
	ld b,(ix+002h)		;ca4d   ; el segundo
	ld c,(ix+001h)		;ca50   ; el primer numero
	call pinta_punto		;ca53   ; pinta el punto
	jr traza_la_linea_3		;ca56
d_line:
	ld a,(ix+000h)		;ca58   ; la orden
	and 018h		;ca5b   ; sin moverse?
	cp 018h		;ca5d
	jr nz,traza_la_linea		;ca5f
	call punto_nuevo		;ca61   ; el punto a donde lleva el desplazamiento
	ld (0cf9ah),bc		;ca64   ; guarda el punto donde esta el lapiz
	jp avanza_3		;ca68   ; salta tres bytes de dibujo
traza_la_linea:
	call modo_de_trazo		;ca6b   ; como se pinta
	call lee_desplazamiento		;ca6e   ; lo que se mueve, con su escala y sus signos
	ld b,d			;ca71
	ld c,e			;ca72
	ld e,001h		;ca73   ; hacia la derecha
	bit 6,(iy+000h)		;ca75   ; los signos
	jr z,traza_la_linea_1		;ca79
	ld e,0ffh		;ca7b   ; hacia la izquierda
traza_la_linea_1:
	ld d,001h		;ca7d
	bit 7,(iy+000h)		;ca7f   ; los signos
	jr z,traza_la_linea_2		;ca83
	ld d,0ffh		;ca85
traza_la_linea_2:
	call recta		;ca87   ; de un punto a otro
traza_la_linea_3:
	xor a			;ca8a
	call modo_de_trazo_1		;ca8b
	jp avanza_3		;ca8e   ; salta tres bytes de dibujo
modo_de_trazo:		; Como se pinta: poner, quitar o cambiar
	rrca			;ca91
	rrca			;ca92
	rrca			;ca93
	and 003h		;ca94
	or a			;ca96
	add a,002h		;ca97
	and 005h		;ca99
modo_de_trazo_1:
	ld e,a			;ca9b
	ld a,(0cf99h)		;ca9c   ; como se pinta
	and 0fah		;ca9f   ; los bits 0 y 2
	or e			;caa1
	ld (0cf99h),a		;caa2   ; guarda como se pinta
	ret			;caa5
d_fill:
	ld a,(ix+000h)		;caa6   ; la orden
	cp 012h		;caa9   ; 0x12: un bloque de color
	jp z,pinta_un_bloque		;caab
	call punto_nuevo		;caae   ; el punto a donde lleva el desplazamiento
	bit 5,(ix+000h)		;cab1   ; con trama?
	jr nz,$+24		;cab5
	xor a			;cab7
	ld hl,0cac5h		;cab8
	ld e,l			;cabb
	ld d,h			;cabc
	call rellena		;cabd   ; rellena desde un punto, linea a linea, con la trama
	ld e,003h		;cac0
	jp avanza_E		;cac2   ; salta E bytes de dibujo

; ----------------------------------------------------------------------
; DATOS trama_llena: Ocho bytes 0xFF: relleno liso
;   0xcac5..0xcacd  (8 bytes)
DATA_trama_llena:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cac5  ........

; ======================================================================
; CODIGO 0xcacd..0xce69  (924 bytes)
; ======================================================================


fill_con_trama:
	ld a,(ix+003h)		;cacd   ; la trama, o la columna
	ld l,a			;cad0
	ld h,000h		;cad1
	add hl,hl			;cad3   ; por ocho
	add hl,hl			;cad4
	add hl,hl			;cad5
	ld de,(0aff7h)		;cad6   ; la letra
	add hl,de			;cada
	ld e,l			;cadb
	ld d,h			;cadc
	xor a			;cadd
	bit 4,(ix+000h)		;cade   ; la orden
	jr z,fill_con_trama_1		;cae2
	dec a			;cae4   ; la segunda, o nada
fill_con_trama_1:
	call rellena		;cae5   ; rellena desde un punto, linea a linea, con la trama
	ld e,004h		;cae8
	jp avanza_E		;caea   ; salta E bytes de dibujo
pinta_un_bloque:		; Cambia el color de un rectangulo de casillas
	ld de,(0cf9ch)		;caed   ; el color y su mascara
	ld a,(ix+002h)		;caf1   ; el segundo
	inc a			;caf4
	sla a		;caf5   ; por ocho
	sla a		;caf7
	sla a		;caf9
	ld b,a			;cafb
	ld c,000h		;cafc
pinta_un_bloque_1:
	ld a,c			;cafe
	add a,(ix+004h)		;caff   ; la segunda trama, o el color
	or 020h		;cb02
	ld h,a			;cb04
	ld a,(ix+003h)		;cb05   ; la trama, o la columna
	sla a		;cb08
	sla a		;cb0a
	sla a		;cb0c
	ld l,a			;cb0e
	call para_leer		;cb0f   ; prepara la VRAM para leer de HL
	push bc			;cb12
	push hl			;cb13
	ld hl,0d4b8h		;cb14   ; sitio de paso
pinta_un_bloque_2:
	in a,(098h)		;cb17   ; lee el color
	xor e			;cb19
	and d			;cb1a
	xor e			;cb1b
	ld (hl),a			;cb1c
	inc hl			;cb1d
	djnz pinta_un_bloque_2		;cb1e
	pop hl			;cb20
	pop bc			;cb21
	push bc			;cb22
	call para_escribir		;cb23   ; prepara la VRAM para escribir en HL
	ld hl,0d4b8h		;cb26   ; sitio de paso
pinta_un_bloque_3:
	ld a,(hl)			;cb29
	out (098h),a		;cb2a   ; y lo escribe
	inc hl			;cb2c
	djnz pinta_un_bloque_3		;cb2d
	pop bc			;cb2f
	ld a,c			;cb30
	cp (ix+001h)		;cb31   ; el primer numero
	jr z,pinta_un_bloque_4		;cb34
	inc c			;cb36
	jp pinta_un_bloque_1		;cb37
pinta_un_bloque_4:
	ld de,00005h		;cb3a
	jp avanza_E		;cb3d   ; salta E bytes de dibujo
d_gosub:
	ld a,(0cf98h)		;cb40   ; cuantos dibujos hay abiertos
	cp 00ah		;cb43   ; mas de diez, uno dentro de otro: error
	jr nz,d_gosub_1		;cb45
	ld a,000h		;cb47
	ld (0cf98h),a		;cb49   ; guarda cuantos dibujos hay abiertos
	ld (0cf15h),a		;cb4c   ; guarda la escala del trozo
	ld (0cf16h),a		;cb4f   ; guarda los signos del trozo
	ld a,068h		;cb52
	jp sale_con_error		;cb54
d_gosub_1:
	or a			;cb57
	jr nz,d_gosub_2		;cb58
	ld (0cf11h),ix		;cb5a   ; guarda el dibujo que ha llamado al primero
d_gosub_2:
	inc (iy+001h)		;cb5e   ; uno mas abierto
	push ix		;cb61
	ld bc,(0cf15h)		;cb63   ; la escala del trozo
	ld a,c			;cb67
	or b			;cb68
	push af			;cb69
	ld a,(ix+000h)		;cb6a   ; la orden
	rrca			;cb6d
	rrca			;cb6e
	rrca			;cb6f
	and 007h		;cb70   ; la escala
	ld (0cf15h),a		;cb72   ; guarda la escala del trozo
	ld a,(0cf16h)		;cb75   ; los signos del trozo
	xor (ix+000h)		;cb78   ; los signos se combinan
	and 0c0h		;cb7b
	ld (0cf16h),a		;cb7d   ; los signos
	ld h,000h		;cb80
	ld l,(ix+001h)		;cb82   ; el primer numero
	add hl,hl			;cb85
	ld de,(0aff1h)		;cb86   ; la tabla de los dibujos
	add hl,de			;cb8a
	ld e,(hl)			;cb8b
	inc hl			;cb8c
	ld d,(hl)			;cb8d
	push de			;cb8e
	pop ix		;cb8f
	jp orden_de_dibujo		;cb91   ; y sigue por el
d_text:
	ld a,(ix+000h)		;cb94   ; la orden
	call modo_de_trazo		;cb97   ; como se pinta
	ld a,(ix+001h)		;cb9a   ; el primer numero
	ld l,a			;cb9d
	ld h,000h		;cb9e
	add hl,hl			;cba0
	add hl,hl			;cba1
	add hl,hl			;cba2
	ld de,(0aff7h)		;cba3   ; la letra
	add hl,de			;cba7
	ex de,hl			;cba8
	ld a,(ix+003h)		;cba9   ; la trama, o la columna
	ld h,a			;cbac
	ld a,(ix+002h)		;cbad   ; el segundo
	sla a		;cbb0   ; la columna, por ocho
	sla a		;cbb2
	sla a		;cbb4   ; por ocho
	ld l,a			;cbb6
	ld a,(0cf99h)		;cbb7   ; como se pinta
	ld b,0ffh		;cbba
	rra			;cbbc
	jr c,d_text_1		;cbbd
	inc b			;cbbf
d_text_1:
	rra			;cbc0
	rra			;cbc1
	sbc a,a			;cbc2
	ld c,a			;cbc3
	call para_leer		;cbc4   ; prepara la VRAM para leer de HL
	push hl			;cbc7
	ld a,008h		;cbc8
	ld hl,0d4b8h		;cbca   ; sitio de paso
	ex de,hl			;cbcd
d_text_2:
	ex af,af'			;cbce
	in a,(098h)		;cbcf   ; los puntos que hay
	and b			;cbd1
	xor (hl)			;cbd2
	xor c			;cbd3
	ld (de),a			;cbd4
	inc hl			;cbd5
	inc de			;cbd6
	ex af,af'			;cbd7
	dec a			;cbd8
	jr nz,d_text_2		;cbd9
	pop hl			;cbdb
	push hl			;cbdc
	call para_escribir		;cbdd   ; prepara la VRAM para escribir en HL
	ld hl,0d4b8h		;cbe0   ; sitio de paso
	ld b,008h		;cbe3
d_text_3:
	ld a,(hl)			;cbe5
	out (098h),a		;cbe6   ; y los de la letra
	inc hl			;cbe8
	djnz d_text_3		;cbe9
	pop hl			;cbeb
	set 5,h		;cbec
	push hl			;cbee
	ld de,(0cf9ch)		;cbef   ; el color y su mascara
	call para_leer		;cbf3   ; prepara la VRAM para leer de HL
	ld hl,0d4b8h		;cbf6   ; sitio de paso
	ld b,008h		;cbf9
d_text_4:
	in a,(098h)		;cbfb   ; lee de la VRAM
	xor e			;cbfd
	and d			;cbfe
	xor e			;cbff
	ld (hl),a			;cc00
	inc hl			;cc01
	djnz d_text_4		;cc02
	pop hl			;cc04
	pop bc			;cc05
	push bc			;cc06
	call para_escribir		;cc07   ; prepara la VRAM para escribir en HL
	ld hl,0d4b8h		;cc0a   ; sitio de paso
	ld b,008h		;cc0d
d_text_5:
	ld a,(hl)			;cc0f
	out (098h),a		;cc10   ; el color de las ocho lineas
	inc hl			;cc12
	djnz d_text_5		;cc13
	ld e,004h		;cc15
	jp avanza_E		;cc17   ; salta E bytes de dibujo
d_paper:
	ld hl,0cf9ch		;cc1a   ; el color y su mascara
	ld a,(ix+000h)		;cc1d   ; la orden
	srl a		;cc20
	srl a		;cc22
	srl a		;cc24
	ld b,00fh		;cc26
	bit 4,a		;cc28
	jr z,d_ink_1		;cc2a   ; el bit 4: brillante o no
	jr d_ink_2		;cc2c
d_ink:
	ld hl,0cf9ch		;cc2e   ; el color y su mascara
	ld a,(ix+000h)		;cc31   ; la orden
	rlca			;cc34
	ld b,0f0h		;cc35
	jr c,d_ink_2		;cc37
d_ink_1:
	call cambia_el_color		;cc39   ; cambia medio byte de color y apunta su mascara
	xor a			;cc3c
	jr d_ink_3		;cc3d
d_ink_2:
	ld a,(hl)			;cc3f
	call cambia_el_color		;cc40   ; cambia medio byte de color y apunta su mascara
	ld a,0ffh		;cc43
d_ink_3:
	call cambia_el_color		;cc45   ; cambia medio byte de color y apunta su mascara
	ld de,00001h		;cc48
	jp avanza_E		;cc4b   ; salta E bytes de dibujo
cambia_el_color:		; Cambia medio byte de color y apunta su mascara
	xor (hl)			;cc4e   ; solo los bits de B
	and b			;cc4f
	xor (hl)			;cc50
	ld (hl),a			;cc51
	inc hl			;cc52
	ld a,b			;cc53
	ret			;cc54
d_fin:
	ld a,(0cf98h)		;cc55   ; cuantos dibujos hay abiertos
	or a			;cc58   ; es el ultimo?
	ret z			;cc59
	pop bc			;cc5a   ; vuelve al que lo llamo
	ld a,b			;cc5b
	and 007h		;cc5c
	ld (0cf15h),a		;cc5e   ; guarda la escala del trozo
	ld a,b			;cc61
	and 0c0h		;cc62
	ld (0cf16h),a		;cc64   ; guarda los signos del trozo
	pop ix		;cc67
	dec (iy+001h)		;cc69   ; uno menos
	ld e,002h		;cc6c
	jp avanza_E		;cc6e   ; salta E bytes de dibujo
punto_nuevo:		; El punto a donde lleva el desplazamiento
	call lee_desplazamiento		;cc71   ; lo que se mueve, con su escala y sus signos
	ld bc,(0cf9ah)		;cc74   ; el punto donde esta el lapiz
	ld a,c			;cc78
	bit 6,(iy+000h)		;cc79   ; los signos
	jr z,punto_nuevo_1		;cc7d
	sub e			;cc7f   ; hacia la izquierda
	jp punto_nuevo_2		;cc80
punto_nuevo_1:
	add a,e			;cc83   ; o hacia la derecha
punto_nuevo_2:
	ld c,a			;cc84
	ld a,b			;cc85
	bit 7,(iy+000h)		;cc86   ; los signos
	jr z,punto_nuevo_3		;cc8a
	sub d			;cc8c
	jr nc,punto_nuevo_5		;cc8d
	sub 050h		;cc8f   ; 176 lineas: da la vuelta
	jp punto_nuevo_5		;cc91
punto_nuevo_3:
	add a,d			;cc94
	jr c,punto_nuevo_4		;cc95
	cp 0b0h		;cc97
	jr c,punto_nuevo_5		;cc99
punto_nuevo_4:
	sub 0b0h		;cc9b
punto_nuevo_5:
	ld b,a			;cc9d
	ret			;cc9e
lee_desplazamiento:		; Lo que se mueve, con su escala y sus signos
	ld a,(0cf15h)		;cc9f   ; la escala del trozo
	and a			;cca2
	jp nz,lee_desplazamiento_1		;cca3
	ld e,(ix+001h)		;cca6   ; de tamanio natural
	ld d,(ix+002h)		;cca9   ; el segundo
	jp lee_desplazamiento_2		;ccac
lee_desplazamiento_1:
	ld d,000h		;ccaf
	ld e,(ix+002h)		;ccb1   ; el segundo
	call a_escala		;ccb4   ; multiplica por B y divide entre ocho
	ld c,l			;ccb7
	ld e,(ix+001h)		;ccb8   ; el primer numero
	call a_escala		;ccbb   ; multiplica por B y divide entre ocho
	ld d,c			;ccbe
	ld e,l			;ccbf
lee_desplazamiento_2:
	ld a,(0cf16h)		;ccc0   ; los signos del trozo
	xor (ix+000h)		;ccc3   ; la orden
	ld (0cf97h),a		;ccc6   ; guarda los signos
	ret			;ccc9
a_escala:		; Multiplica por B y divide entre ocho: los trozos se pueden pintar mas pequenios
	ld hl,00000h		;ccca
	ld b,a			;cccd
a_escala_1:
	add hl,de			;ccce
	djnz a_escala_1		;cccf
	srl h		;ccd1
	rr l		;ccd3
	srl h		;ccd5
	rr l		;ccd7
	srl h		;ccd9
	rr l		;ccdb
	ret			;ccdd
rellena:		; Rellena desde un punto, linea a linea, con la trama
	push iy		;ccde
	push ix		;cce0
	ld (0cf19h),sp		;cce2   ; guarda la pila: la usa para apuntar los puntos que faltan
	ld ix,0d4b0h		;cce6   ; la trama
	push ix		;ccea
	ld (0cf17h),bc		;ccec   ; guarda el punto donde se empieza a rellenar
	ld c,a			;ccf0
	ld b,008h		;ccf1
rellena_1:
	ld a,(de)			;ccf3   ; el dibujo de la trama
	or (hl)			;ccf4   ; junta trama y puntos
	xor c			;ccf5
	inc hl			;ccf6
	inc de			;ccf7
	ld (ix+000h),a		;ccf8
	inc ix		;ccfb
	djnz rellena_1		;ccfd
	pop ix		;ccff
	ld hl,0d4b8h		;cd01   ; sitio de paso
	ld (hl),0ffh		;cd04
	inc hl			;cd06
	ld b,0b0h		;cd07   ; 176 lineas
rellena_2:
	ld (hl),000h		;cd09   ; una marca por linea: 0, vacia
	inc hl			;cd0b
	djnz rellena_2		;cd0c
	ld (hl),0ffh		;cd0e
	ld bc,(0cf17h)		;cd10   ; el punto donde se empieza a rellenar
	ld d,000h		;cd14
rellena_3:
	call mascara_del_punto		;cd16   ; el bit del punto, y su direccion
	call para_leer		;cd19   ; prepara la VRAM para leer de HL
	in a,(098h)		;cd1c   ; esta ya pintado?
	and e			;cd1e
	jp nz,rellena_23		;cd1f
	ld a,01eh		;cd22
	ex af,af'			;cd24
	ld hl,0ffffh		;cd25
	push hl			;cd28
rellena_4:
	ld a,d			;cd29
	and 0fch		;cd2a
	ld d,a			;cd2c
	call mascara_del_punto		;cd2d   ; el bit del punto, y su direccion
	ld a,b			;cd30
	bit 7,d		;cd31
	jr z,rellena_5		;cd33
	inc b			;cd35
	jp rellena_6		;cd36
rellena_5:
	dec b			;cd39
rellena_6:
	push bc			;cd3a
	exx			;cd3b
	ld l,a			;cd3c
	ld h,000h		;cd3d
	ld de,0d4b9h		;cd3f
	add hl,de			;cd42
	push hl			;cd43
	pop iy		;cd44
	and 007h		;cd46
	ld (0cd4dh),a		;cd48
	ld d,(ix+000h)		;cd4b
	pop bc			;cd4e
	ld a,b			;cd4f
	cp 0b0h		;cd50   ; fuera por abajo
	call c,mascara_del_punto		;cd52   ; el bit del punto, y su direccion
	exx			;cd55
	bit 7,d		;cd56
	exx			;cd58
	jr z,rellena_7		;cd59
	ld c,(iy+001h)		;cd5b   ; cuantos dibujos, uno dentro de otro
	jp rellena_8		;cd5e
rellena_7:
	ld c,(iy-001h)		;cd61
rellena_8:
	exx			;cd64
rellena_9:
	srl e		;cd65
	jr nc,rellena_10		;cd67
	ld e,080h		;cd69
	inc hl			;cd6b
	inc hl			;cd6c
	inc hl			;cd6d
	inc hl			;cd6e
	inc hl			;cd6f
	inc hl			;cd70
	inc hl			;cd71
	inc hl			;cd72
	exx			;cd73
	inc hl			;cd74
	inc hl			;cd75
	inc hl			;cd76
	inc hl			;cd77
	inc hl			;cd78
	inc hl			;cd79
	inc hl			;cd7a
	inc hl			;cd7b
	exx			;cd7c
rellena_10:
	inc c			;cd7d
	jr z,rellena_11		;cd7e
	call para_leer		;cd80   ; prepara la VRAM para leer de HL
	in a,(098h)		;cd83   ; un byte vacio entero?
	and e			;cd85
	jr z,rellena_9		;cd86
rellena_11:
	dec c			;cd88
	ld (iy+000h),c		;cd89   ; los signos
	jp rellena_17		;cd8c
rellena_12:
	call para_leer		;cd8f   ; prepara la VRAM para leer de HL
	in a,(098h)		;cd92   ; un punto
	ld (0d4afh),a		;cd94   ; guarda el byte de la pantalla
	and e			;cd97
	jp nz,rellena_21		;cd98
	call para_escribir		;cd9b   ; prepara la VRAM para escribir en HL
	exx			;cd9e
	ld a,d			;cd9f
	exx			;cda0
	and e			;cda1
	or (ix-001h)		;cda2
	out (098h),a		;cda5   ; lo pinta
	push de			;cda7
	call pinta_color		;cda8   ; pone el color en el byte de ese punto
	pop de			;cdab
	ld a,c			;cdac
	or a			;cdad
	jp z,rellena_21		;cdae
	bit 1,d		;cdb1
	jr nz,rellena_16		;cdb3
	exx			;cdb5
	ld e,a			;cdb6
	ld a,c			;cdb7
	or a			;cdb8
	jp z,rellena_13		;cdb9
	cp e			;cdbc
	jp c,rellena_13		;cdbd
	exx			;cdc0
	ld a,d			;cdc1
	or 003h		;cdc2
	ld d,a			;cdc4
	jp rellena_16		;cdc5
rellena_13:
	call para_leer		;cdc8   ; prepara la VRAM para leer de HL
	in a,(098h)		;cdcb   ; lee de la VRAM
	exx			;cdcd
	and e			;cdce
	jr nz,rellena_14		;cdcf
	scf			;cdd1
rellena_14:
	bit 0,d		;cdd2
	jp nz,rellena_15		;cdd4
	jr nc,rellena_16		;cdd7
	ex af,af'			;cdd9
	dec a			;cdda
	jr z,rellena_22		;cddb
	ex af,af'			;cddd
	push bc			;cdde   ; un hueco nuevo: lo apunta en la pila
	set 0,d		;cddf
	jp rellena_16		;cde1
rellena_15:
	jp c,rellena_16		;cde4
	res 0,d		;cde7
rellena_16:
	dec c			;cde9
rellena_17:
	sla e		;cdea
	jp nc,rellena_12		;cdec
	ld e,001h		;cdef
rellena_18:
	dec hl			;cdf1
	dec hl			;cdf2
	dec hl			;cdf3
	dec hl			;cdf4
	dec hl			;cdf5
	dec hl			;cdf6
	dec hl			;cdf7
	dec hl			;cdf8
	call para_leer		;cdf9   ; prepara la VRAM para leer de HL
	in a,(098h)		;cdfc   ; lee de la VRAM
	exx			;cdfe
	dec hl			;cdff
	dec hl			;ce00
	dec hl			;ce01
	dec hl			;ce02
	dec hl			;ce03
	dec hl			;ce04
	dec hl			;ce05
	dec hl			;ce06
	or a			;ce07
	jr nz,rellena_20		;ce08
	exx			;ce0a
	bit 1,d		;ce0b
	exx			;ce0d
	jr nz,rellena_19		;ce0e
	call para_leer		;ce10   ; prepara la VRAM para leer de HL
	in a,(098h)		;ce13   ; lee de la VRAM
	or a			;ce15
	jr nz,rellena_20		;ce16
	exx			;ce18
	bit 0,d		;ce19
	exx			;ce1b
	jr z,rellena_20		;ce1c
rellena_19:
	exx			;ce1e
	call para_escribir		;ce1f   ; el byte entero
	exx			;ce22
	ld a,d			;ce23
	exx			;ce24
	out (098h),a		;ce25   ; a la VRAM
	push de			;ce27
	call pinta_color		;ce28   ; pone el color en el byte de ese punto
	pop de			;ce2b
	ld a,c			;ce2c
	sub 008h		;ce2d
	ld c,a			;ce2f
	jr c,rellena_21		;ce30
	jp rellena_18		;ce32
rellena_20:
	exx			;ce35
	jp rellena_12		;ce36
rellena_21:
	ex af,af'			;ce39
	inc a			;ce3a
	ex af,af'			;ce3b
	pop bc			;ce3c
	ld a,b			;ce3d
	inc a			;ce3e
	jp nz,rellena_4		;ce3f
rellena_22:
	ld bc,(0cf17h)		;ce42   ; el punto donde se empieza a rellenar
	bit 7,d		;ce46
	jr nz,rellena_23		;ce48
	set 7,d		;ce4a
	inc b			;ce4c
	ld a,b			;ce4d   ; fuera?
	cp 0b0h		;ce4e
	jp c,rellena_3		;ce50
rellena_23:
	ld sp,(0cf19h)		;ce53   ; la pila guardada
	pop ix		;ce57   ; repone los registros
	pop iy		;ce59
	ret			;ce5b
mascara_del_punto:		; El bit del punto, y su direccion
	push bc			;ce5c
	call punto_a_direccion		;ce5d   ; la direccion del punto
	ld bc,0ce69h		;ce60
	add a,c			;ce63
	ld c,a			;ce64
	ld a,(bc)			;ce65
	ld e,a			;ce66
	pop bc			;ce67
	ret			;ce68

; ----------------------------------------------------------------------
; DATOS puntos: Un bit por columna
;   0xce69..0xce71  (8 bytes)
DATA_puntos:
	defb 080h,040h,020h,010h,008h,004h,002h,001h	; ce69  .@ .....

; ======================================================================
; CODIGO 0xce71..0xcf11  (160 bytes)
; ======================================================================


recta:		; De un punto a otro
	ld a,c			;ce71
	cp b			;ce72
	jr nc,recta_1		;ce73   ; que lado es mas largo?
	ld l,c			;ce75
	push de			;ce76
	xor a			;ce77
	ld e,a			;ce78
	jr recta_2		;ce79
recta_1:
	or c			;ce7b
	ret z			;ce7c
	ld l,b			;ce7d
	ld b,c			;ce7e
	push de			;ce7f
	ld d,000h		;ce80
recta_2:
	ld h,b			;ce82
	ld a,b			;ce83
	rra			;ce84
recta_3:
	add a,l			;ce85
	jr c,recta_4		;ce86
	cp h			;ce88
	jr c,recta_5		;ce89
recta_4:
	sub h			;ce8b
	ld c,a			;ce8c
	exx			;ce8d
	pop bc			;ce8e   ; un paso en los dos sentidos
	push bc			;ce8f
	jr recta_6		;ce90
recta_5:
	ld c,a			;ce92
	push de			;ce93
	exx			;ce94
	pop bc			;ce95
recta_6:
	ld hl,(0cf9ah)		;ce96   ; el punto donde esta el lapiz
	ld a,b			;ce99
	add a,h			;ce9a
	ld b,a			;ce9b
	ld a,c			;ce9c
	inc a			;ce9d
	add a,l			;ce9e
	jr c,recta_8		;ce9f
	jr z,recta_9		;cea1
recta_7:
	dec a			;cea3
	ld c,a			;cea4
	call pinta_punto		;cea5   ; el punto
	exx			;cea8
	ld a,c			;cea9
	djnz recta_3		;ceaa
	pop de			;ceac
	ret			;cead
recta_8:
	jr z,recta_7		;ceae
recta_9:
	ld a,067h		;ceb0   ; error 103: se sale
	jp sale_con_error		;ceb2
pinta_punto:		; Pinta el punto (C, B)
	ld (0cf9ah),bc		;ceb5   ; guarda el punto donde esta el lapiz
	call punto_a_direccion		;ceb9   ; la direccion del punto
	ld b,a			;cebc
	inc b			;cebd
	ld a,0feh		;cebe
pinta_punto_1:
	rrca			;cec0
	djnz pinta_punto_1		;cec1
	ld b,a			;cec3   ; un cero en el bit del punto
	call para_leer		;cec4   ; prepara la VRAM para leer de HL
	in a,(098h)		;cec7   ; lee de la VRAM
	ld c,(iy+002h)		;cec9   ; como se pinta
	bit 0,c		;cecc
	jr nz,pinta_punto_2		;cece
	and b			;ced0   ; quitar, poner o cambiar
pinta_punto_2:
	bit 2,c		;ced1
	jr nz,pinta_punto_3		;ced3
	xor b			;ced5
	cpl			;ced6
pinta_punto_3:
	ld b,a			;ced7
	call para_escribir		;ced8   ; prepara la VRAM para escribir en HL
	ld a,b			;cedb
	out (098h),a		;cedc   ; el punto
pinta_color:		; Pone el color en el byte de ese punto
	set 5,h		;cede   ; los colores, 0x2000 mas alla
	ld de,(0cf9ch)		;cee0   ; el color y su mascara
	call para_leer		;cee4   ; prepara la VRAM para leer de HL
	in a,(098h)		;cee7   ; lee de la VRAM
	xor e			;cee9
	and d			;ceea
	xor e			;ceeb
	push af			;ceec
	call para_escribir		;ceed   ; prepara la VRAM para escribir en HL
	pop af			;cef0
	out (098h),a		;cef1   ; y su color
	res 5,h		;cef3
	ret			;cef5
punto_a_direccion:		; La direccion del punto (C, B)
	ld a,0afh		;cef6   ; 175 menos la altura: el cero, abajo
	sub b			;cef8
	jp c,recta_9		;cef9   ; fuera de la pantalla
	ld b,a			;cefc
	and 007h		;cefd   ; la linea de la casilla
	ld l,a			;ceff
	ld a,c			;cf00
	and 0f8h		;cf01
	or l			;cf03
	ld l,a			;cf04
	ld a,b			;cf05
	srl a		;cf06
	srl a		;cf08
	srl a		;cf0a
	ld h,a			;cf0c
	ld a,c			;cf0d
	and 007h		;cf0e
	ret			;cf10

; ----------------------------------------------------------------------
; DATOS var_dibujo: Por donde va el dibujo, su escala, sus signos y la pila
;   guardada
;   0xcf11..0xcf1b  (10 bytes)
DATA_var_dibujo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf11  ..........

; ======================================================================
; CODIGO 0xcf1b..0xcf49  (46 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El arranque. Se ejecuta una vez: despues, en este sitio se guarda la linea que escribe el jugador.
; ----------------------------------------------------------------------
arranca:
	call con_toda_la_ram		;cf1b   ; las ranuras, con toda la RAM
	ld a,(00102h)		;cf1e   ; la palabra vacia
	ld (0d0a9h),a		;cf21   ; guarda la palabra vacia
	ld (0cfb5h),sp		;cf24   ; guarda la pila al arrancar
	ld ix,0d0afh		;cf28   ; las marcas
	ld hl,0d1a7h		;cf2c
	ld b,008h		;cf2f
	xor a			;cf31
arranca_1:
	ld (hl),a			;cf32
	inc hl			;cf33
	djnz arranca_1		;cf34
	res 2,(ix-003h)		;cf36
	ld hl,(00108h)		;cf3a   ; trae trozos repetidos?
	ld a,l			;cf3d
	or h			;cf3e
	jp z,otra_partida		;cf3f
	set 2,(ix-003h)		;cf42
	jp otra_partida		;cf46   ; vuelve al principio

; ----------------------------------------------------------------------
; DATOS resto_de_linea: El sitio de la linea
;   0xcf49..0xcf94  (75 bytes)
DATA_resto_de_linea:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf49  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf59  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf69  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf79  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf89  ...........

; ----------------------------------------------------------------------
; DATOS var_linea: La linea y los dibujos: donde esta el cursor, cuantas
;   letras, colores, y 16 bytes para pintar letras
;   0xcf94..0xcfba  (38 bytes)
DATA_var_linea:
	defb 01bh,0cfh,000h,000h,000h,000h,000h,000h,0f1h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh	; cf94  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfa4  ................
	defb 000h,000h,000h,000h,000h,000h	; cfb4

; ----------------------------------------------------------------------
; DATOS palabra_pendiente: La palabra que se esta juntando, hasta 40 letras
;   0xcfba..0xcfe2  (40 bytes)
DATA_palabra_pendiente:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfda  ........

; ----------------------------------------------------------------------
; DATOS var_frase: Por donde va la frase, los procesos abiertos y el DOALL
;   0xcfe2..0xcff3  (17 bytes)
DATA_var_frase:
	defb 0bah,0cfh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cfe2  ................
	defb 000h	; cff2

; ----------------------------------------------------------------------
; DATOS ventanas_guardadas: Diez fichas de 16 bytes, una por ventana
;   0xcff3..0xd093  (160 bytes)
DATA_ventanas_guardadas:
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; cff3  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d003  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d013  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d023  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d033  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d043  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d053  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d063  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d073  ........ *.....@
	defb 000h,000h,000h,000h,0f9h,000h,000h,003h,00dh,010h,003h,000h,000h,000h,000h,040h	; d083  ...............@

; ----------------------------------------------------------------------
; DATOS var_azar: El numero al azar y la ventana de ahora
;   0xd093..0xd096  (3 bytes)
DATA_var_azar:
	defb 000h,000h,000h	; d093

; ----------------------------------------------------------------------
; DATOS var_ventana: La ventana de ahora, y por debajo de las marcas, el
;   estado del interprete
;   0xd096..0xd0af  (25 bytes)
DATA_var_ventana:
	defb 0ffh,0ffh,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d096  ........ *.....@
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h	; d0a6  ..x......

; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte suelto: aqui cae la marca 0
;   0xd0af..0xd0b0  (1 bytes)
DATA_sobra_antes:
	defb 000h	; d0af

; ======================================================================
; CODIGO 0xd0b0..0xd0c0  (16 bytes)
; ======================================================================


arranque:		; Lo ultimo que se ejecuta de la cinta: le da las ranuras al interprete y lo llama
	di			;d0b0
	ld a,(0fa77h)		;d0b1   ; las de toda la RAM
	ld (0b009h),a		;d0b4   ; guarda las ranuras con toda la RAM
	ld a,(0fa75h)		;d0b7   ; las del BASIC
	ld (0b008h),a		;d0ba   ; guarda las ranuras con la BIOS
	jp empieza		;d0bd   ; al interprete

; ----------------------------------------------------------------------
; DATOS sobran: Dos bytes de mas
;   0xd0c0..0xd0c2  (2 bytes)
DATA_sobran:
	defb 000h,000h	; d0c0
