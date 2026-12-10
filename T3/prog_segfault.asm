; ===== código gerado por mcc =====
.text
_f_main_segfault:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, 91
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, 83
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, 69
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, 71
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, 70
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, 93
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, 32
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, 1024
	st r0, (bp+-2)
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1)
	st r0, (bp+-4)
	ld r0, (bp+-4)
	ld r0, 69
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, 82
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, 82
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, 10
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, 0
	push r0
	call _f_so_mata_proc
	add sp, 2
	ld sp, bp
	pop bp
	ret

.data

; ----- literais de string -----
