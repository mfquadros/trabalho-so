; ===== código gerado por mcc =====
.text
_f_so_print_str:
	push bp
	ld bp, sp
_Lbc8439ab_4:
	ld r0, (bp+4)
	ld r1, r0
	ldb r0, (r1)
	and r0, 255
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _Lbc8439ab_6
	ld r0, 0
	jmp _Lbc8439ab_7
_Lbc8439ab_6:
	ld r0, 1
_Lbc8439ab_7:
	cmp r0, 0
	jmpc eq, _Lbc8439ab_5
	ld r0, (bp+4)
	ld r1, r0
	ldb r0, (r1)
	and r0, 255
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, (bp+4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+4)
	jmp _Lbc8439ab_4
_Lbc8439ab_5:
	ld sp, bp
	pop bp
	ret
_f_so_puts:
	push bp
	ld bp, sp
	ld r0, (bp+4)
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 10
	push r0
	call _f_so_escreve
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_so_nova_linha:
	push bp
	ld bp, sp
	ld r0, 10
	push r0
	call _f_so_escreve
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_so_print_dec:
	push bp
	ld bp, sp
	sub sp, 12
	ld r0, 0
	st r0, (bp+-10)
	ld r0, 0
	st r0, (bp+-12)
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8439ab_23
	ld r0, 0
	jmp _Lbc8439ab_24
_Lbc8439ab_23:
	ld r0, 1
_Lbc8439ab_24:
	cmp r0, 0
	jmpc eq, _Lbc8439ab_25
	ld r0, 1
	st r0, (bp+-12)
	ld r0, (bp+4)
	xor r0, -1
	add r0, 1
	st r0, (bp+4)
_Lbc8439ab_25:
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8439ab_26
	ld r0, 0
	jmp _Lbc8439ab_27
_Lbc8439ab_26:
	ld r0, 1
_Lbc8439ab_27:
	cmp r0, 0
	jmpc eq, _Lbc8439ab_28
	ld r0, bp
	add r0, -8
	push r0
	ld r0, 0
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 48
	pop r1
	stb r0, (r1)
	ld r0, 1
	st r0, (bp+-10)
_Lbc8439ab_28:
_Lbc8439ab_29:
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _Lbc8439ab_31
	ld r0, 0
	jmp _Lbc8439ab_32
_Lbc8439ab_31:
	ld r0, 1
_Lbc8439ab_32:
	cmp r0, 0
	jmpc eq, _Lbc8439ab_30
	ld r0, bp
	add r0, -8
	push r0
	ld r0, (bp+-10)
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+4)
	push r0
	ld r0, 10
	ld r1, r0
	pop r0
	ld r2, r0
	div r0, r1
	mul r0, r1
	sub r2, r0
	ld r0, r2
	push r0
	ld r0, 48
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	stb r0, (r1)
	ld r0, (bp+-10)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-10)
	ld r0, (bp+4)
	push r0
	ld r0, 10
	ld r1, r0
	pop r0
	div r0, r1
	st r0, (bp+4)
	jmp _Lbc8439ab_29
_Lbc8439ab_30:
	ld r0, (bp+-12)
	cmp r0, 0
	jmpc eq, _Lbc8439ab_33
	ld r0, 45
	push r0
	call _f_so_escreve
	add sp, 2
_Lbc8439ab_33:
_Lbc8439ab_34:
	ld r0, (bp+-10)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _Lbc8439ab_36
	ld r0, 0
	jmp _Lbc8439ab_37
_Lbc8439ab_36:
	ld r0, 1
_Lbc8439ab_37:
	cmp r0, 0
	jmpc eq, _Lbc8439ab_35
	ld r0, (bp+-10)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-10)
	ld r0, bp
	add r0, -8
	push r0
	ld r0, (bp+-10)
	mul r0, 1
	pop r1
	add r1, r0
	ldb r0, (r1)
	and r0, 255
	push r0
	call _f_so_escreve
	add sp, 2
	jmp _Lbc8439ab_34
_Lbc8439ab_35:
	ld sp, bp
	pop bp
	ret
_f_atraso_curto:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 0
	st r0, (bp+-2)
_Lbc8439ab_42:
	ld r0, (bp+-2)
	push r0
	ld r0, 300
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8439ab_44
	ld r0, 0
	jmp _Lbc8439ab_45
_Lbc8439ab_44:
	ld r0, 1
_Lbc8439ab_45:
	cmp r0, 0
	jmpc eq, _Lbc8439ab_43
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _Lbc8439ab_42
_Lbc8439ab_43:
	ld sp, bp
	pop bp
	ret
_f_atraso_medio:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 0
	st r0, (bp+-2)
_Lbc8439ab_50:
	ld r0, (bp+-2)
	push r0
	ld r0, 800
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8439ab_52
	ld r0, 0
	jmp _Lbc8439ab_53
_Lbc8439ab_52:
	ld r0, 1
_Lbc8439ab_53:
	cmp r0, 0
	jmpc eq, _Lbc8439ab_51
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _Lbc8439ab_50
_Lbc8439ab_51:
	ld sp, bp
	pop bp
	ret
_f_proc_computacao_a:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, _strbc8439ab_4
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, 0
	st r0, (bp+-2)
_Lbc8439ab_58:
	ld r0, (bp+-2)
	push r0
	ld r0, 5
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8439ab_60
	ld r0, 0
	jmp _Lbc8439ab_61
_Lbc8439ab_60:
	ld r0, 1
_Lbc8439ab_61:
	cmp r0, 0
	jmpc eq, _Lbc8439ab_59
	ld r0, _strbc8439ab_5
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+-2)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _strbc8439ab_6
	push r0
	call _f_so_print_str
	add sp, 2
	call _f_atraso_medio
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _Lbc8439ab_58
_Lbc8439ab_59:
	call _f_so_nova_linha
	ld r0, _strbc8439ab_7
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, 0
	push r0
	call _f_so_mata_proc
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_proc_computacao_b:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, _strbc8439ab_12
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, 0
	st r0, (bp+-2)
_Lbc8439ab_66:
	ld r0, (bp+-2)
	push r0
	ld r0, 5
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8439ab_68
	ld r0, 0
	jmp _Lbc8439ab_69
_Lbc8439ab_68:
	ld r0, 1
_Lbc8439ab_69:
	cmp r0, 0
	jmpc eq, _Lbc8439ab_67
	ld r0, _strbc8439ab_13
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+-2)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _strbc8439ab_14
	push r0
	call _f_so_print_str
	add sp, 2
	call _f_atraso_curto
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _Lbc8439ab_66
_Lbc8439ab_67:
	call _f_so_nova_linha
	ld r0, _strbc8439ab_15
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, 0
	push r0
	call _f_so_mata_proc
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_proc_io:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, _strbc8439ab_19
	push r0
	call _f_so_puts
	add sp, 2
	call _f_so_le
	st r0, (bp+-2)
	ld r0, _strbc8439ab_20
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+-2)
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, _strbc8439ab_21
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, 0
	push r0
	call _f_so_mata_proc
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_proc_init:
	push bp
	ld bp, sp
	sub sp, 8
	call _f_so_nova_linha
	ld r0, _strbc8439ab_48
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _strbc8439ab_49
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _strbc8439ab_50
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _strbc8439ab_51
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _strbc8439ab_52
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _f_proc_computacao_a
	push r0
	call _f_so_cria_proc
	add sp, 2
	st r0, (bp+-2)
	ld r0, _strbc8439ab_53
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+-2)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _strbc8439ab_54
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _f_proc_computacao_b
	push r0
	call _f_so_cria_proc
	add sp, 2
	st r0, (bp+-4)
	ld r0, _strbc8439ab_55
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+-4)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _strbc8439ab_56
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _f_proc_io
	push r0
	call _f_so_cria_proc
	add sp, 2
	st r0, (bp+-6)
	ld r0, _strbc8439ab_57
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+-6)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _strbc8439ab_58
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+-2)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _strbc8439ab_59
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, (bp+-2)
	push r0
	call _f_so_espera_proc
	add sp, 2
	st r0, (bp+-8)
	ld r0, _strbc8439ab_60
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+-2)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _strbc8439ab_61
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _strbc8439ab_62
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+-4)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _strbc8439ab_63
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, (bp+-4)
	push r0
	call _f_so_espera_proc
	add sp, 2
	st r0, (bp+-8)
	ld r0, _strbc8439ab_64
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+-4)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _strbc8439ab_65
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _strbc8439ab_66
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+-6)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _strbc8439ab_67
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, (bp+-6)
	push r0
	call _f_so_espera_proc
	add sp, 2
	st r0, (bp+-8)
	ld r0, _strbc8439ab_68
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+-6)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _strbc8439ab_69
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, 1
	push r0
	call _f_so_espera_proc
	add sp, 2
	st r0, (bp+-8)
	ld r0, (bp+-8)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8439ab_76
	ld r0, 0
	jmp _Lbc8439ab_77
_Lbc8439ab_76:
	ld r0, 1
_Lbc8439ab_77:
	cmp r0, 0
	jmpc eq, _Lbc8439ab_78
	ld r0, _strbc8439ab_70
	push r0
	call _f_so_puts
	add sp, 2
_Lbc8439ab_78:
	ld r0, 99
	push r0
	call _f_so_espera_proc
	add sp, 2
	st r0, (bp+-8)
	ld r0, (bp+-8)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8439ab_79
	ld r0, 0
	jmp _Lbc8439ab_80
_Lbc8439ab_79:
	ld r0, 1
_Lbc8439ab_80:
	cmp r0, 0
	jmpc eq, _Lbc8439ab_81
	ld r0, _strbc8439ab_71
	push r0
	call _f_so_puts
	add sp, 2
_Lbc8439ab_81:
	ld r0, _strbc8439ab_72
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _strbc8439ab_73
	push r0
	call _f_so_puts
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
_strbc8439ab_0:
	.db 91, 80, 82, 79, 67, 32, 65, 93, 32, 73, 110, 105, 99, 105, 97, 100, 111, 32, 40, 116, 97, 114, 101, 102, 97, 32, 99, 111, 109, 112, 117, 116, 97, 99, 105, 111, 110, 97, 108, 41, 0
_strbc8439ab_1:
	.db 91, 65, 58, 0
_strbc8439ab_2:
	.db 93, 32, 0
_strbc8439ab_3:
	.db 91, 80, 82, 79, 67, 32, 65, 93, 32, 67, 111, 110, 99, 108, 117, 105, 100, 111, 32, 99, 111, 109, 32, 115, 117, 99, 101, 115, 115, 111, 0
_strbc8439ab_4:
	.db 91, 80, 82, 79, 67, 32, 65, 93, 32, 73, 110, 105, 99, 105, 97, 100, 111, 32, 40, 116, 97, 114, 101, 102, 97, 32, 99, 111, 109, 112, 117, 116, 97, 99, 105, 111, 110, 97, 108, 41, 0
_strbc8439ab_5:
	.db 91, 65, 58, 0
_strbc8439ab_6:
	.db 93, 32, 0
_strbc8439ab_7:
	.db 91, 80, 82, 79, 67, 32, 65, 93, 32, 67, 111, 110, 99, 108, 117, 105, 100, 111, 32, 99, 111, 109, 32, 115, 117, 99, 101, 115, 115, 111, 0
_strbc8439ab_8:
	.db 91, 80, 82, 79, 67, 32, 66, 93, 32, 73, 110, 105, 99, 105, 97, 100, 111, 32, 40, 116, 97, 114, 101, 102, 97, 32, 109, 105, 115, 116, 97, 41, 0
_strbc8439ab_9:
	.db 91, 66, 58, 0
_strbc8439ab_10:
	.db 93, 32, 0
_strbc8439ab_11:
	.db 91, 80, 82, 79, 67, 32, 66, 93, 32, 67, 111, 110, 99, 108, 117, 105, 100, 111, 32, 99, 111, 109, 32, 115, 117, 99, 101, 115, 115, 111, 0
_strbc8439ab_12:
	.db 91, 80, 82, 79, 67, 32, 66, 93, 32, 73, 110, 105, 99, 105, 97, 100, 111, 32, 40, 116, 97, 114, 101, 102, 97, 32, 109, 105, 115, 116, 97, 41, 0
_strbc8439ab_13:
	.db 91, 66, 58, 0
_strbc8439ab_14:
	.db 93, 32, 0
_strbc8439ab_15:
	.db 91, 80, 82, 79, 67, 32, 66, 93, 32, 67, 111, 110, 99, 108, 117, 105, 100, 111, 32, 99, 111, 109, 32, 115, 117, 99, 101, 115, 115, 111, 0
_strbc8439ab_16:
	.db 91, 80, 82, 79, 67, 32, 73, 79, 93, 32, 73, 110, 105, 99, 105, 97, 100, 111, 32, 40, 83, 79, 95, 76, 69, 41, 0
_strbc8439ab_17:
	.db 91, 80, 82, 79, 67, 32, 73, 79, 93, 32, 67, 97, 114, 97, 99, 116, 101, 114, 101, 58, 32, 39, 0
_strbc8439ab_18:
	.db 39, 0
_strbc8439ab_19:
	.db 91, 80, 82, 79, 67, 32, 73, 79, 93, 32, 73, 110, 105, 99, 105, 97, 100, 111, 32, 40, 83, 79, 95, 76, 69, 41, 0
_strbc8439ab_20:
	.db 91, 80, 82, 79, 67, 32, 73, 79, 93, 32, 67, 97, 114, 97, 99, 116, 101, 114, 101, 58, 32, 39, 0
_strbc8439ab_21:
	.db 39, 0
_strbc8439ab_22:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_strbc8439ab_23:
	.db 91, 73, 78, 73, 84, 93, 32, 73, 110, 105, 99, 105, 97, 108, 105, 122, 97, 110, 100, 111, 32, 83, 79, 32, 77, 97, 110, 99, 104, 97, 0
_strbc8439ab_24:
	.db 91, 73, 78, 73, 84, 93, 32, 77, 111, 100, 111, 32, 117, 115, 117, 97, 114, 105, 111, 32, 40, 83, 61, 48, 44, 32, 73, 61, 48, 41, 0
_strbc8439ab_25:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_strbc8439ab_26:
	.db 91, 73, 78, 73, 84, 93, 32, 67, 114, 105, 97, 110, 100, 111, 32, 80, 114, 111, 99, 101, 115, 115, 111, 32, 65, 46, 46, 46, 0
_strbc8439ab_27:
	.db 91, 73, 78, 73, 84, 93, 32, 80, 114, 111, 99, 101, 115, 115, 111, 32, 65, 32, 80, 73, 68, 58, 32, 0
_strbc8439ab_28:
	.db 91, 73, 78, 73, 84, 93, 32, 67, 114, 105, 97, 110, 100, 111, 32, 80, 114, 111, 99, 101, 115, 115, 111, 32, 66, 46, 46, 46, 0
_strbc8439ab_29:
	.db 91, 73, 78, 73, 84, 93, 32, 80, 114, 111, 99, 101, 115, 115, 111, 32, 66, 32, 80, 73, 68, 58, 32, 0
_strbc8439ab_30:
	.db 91, 73, 78, 73, 84, 93, 32, 67, 114, 105, 97, 110, 100, 111, 32, 80, 114, 111, 99, 101, 115, 115, 111, 32, 73, 79, 46, 46, 46, 0
_strbc8439ab_31:
	.db 91, 73, 78, 73, 84, 93, 32, 80, 114, 111, 99, 101, 115, 115, 111, 32, 73, 79, 32, 80, 73, 68, 58, 32, 0
_strbc8439ab_32:
	.db 91, 73, 78, 73, 84, 93, 32, 69, 115, 112, 101, 114, 97, 110, 100, 111, 32, 80, 73, 68, 32, 0
_strbc8439ab_33:
	.db 46, 46, 46, 0
_strbc8439ab_34:
	.db 91, 73, 78, 73, 84, 93, 32, 82, 101, 116, 111, 109, 97, 100, 111, 33, 32, 80, 73, 68, 32, 0
_strbc8439ab_35:
	.db 32, 97, 99, 97, 98, 111, 117, 46, 0
_strbc8439ab_36:
	.db 91, 73, 78, 73, 84, 93, 32, 69, 115, 112, 101, 114, 97, 110, 100, 111, 32, 80, 73, 68, 32, 0
_strbc8439ab_37:
	.db 46, 46, 46, 0
_strbc8439ab_38:
	.db 91, 73, 78, 73, 84, 93, 32, 82, 101, 116, 111, 109, 97, 100, 111, 33, 32, 80, 73, 68, 32, 0
_strbc8439ab_39:
	.db 32, 97, 99, 97, 98, 111, 117, 46, 0
_strbc8439ab_40:
	.db 91, 73, 78, 73, 84, 93, 32, 69, 115, 112, 101, 114, 97, 110, 100, 111, 32, 80, 73, 68, 32, 0
_strbc8439ab_41:
	.db 46, 46, 46, 0
_strbc8439ab_42:
	.db 91, 73, 78, 73, 84, 93, 32, 82, 101, 116, 111, 109, 97, 100, 111, 33, 32, 80, 73, 68, 32, 0
_strbc8439ab_43:
	.db 32, 97, 99, 97, 98, 111, 117, 46, 0
_strbc8439ab_44:
	.db 91, 73, 78, 73, 84, 93, 32, 69, 115, 112, 101, 114, 97, 32, 115, 101, 108, 102, 58, 32, 101, 114, 114, 111, 32, 45, 49, 32, 40, 79, 75, 41, 0
_strbc8439ab_45:
	.db 91, 73, 78, 73, 84, 93, 32, 69, 115, 112, 101, 114, 97, 32, 105, 110, 101, 120, 105, 115, 116, 58, 32, 101, 114, 114, 111, 32, 45, 49, 32, 40, 79, 75, 41, 0
_strbc8439ab_46:
	.db 91, 73, 78, 73, 84, 93, 32, 70, 105, 108, 104, 111, 115, 32, 99, 111, 110, 99, 108, 117, 105, 100, 111, 115, 46, 0
_strbc8439ab_47:
	.db 91, 73, 78, 73, 84, 93, 32, 70, 105, 110, 97, 108, 105, 122, 97, 110, 100, 111, 32, 105, 110, 105, 116, 46, 46, 46, 0
_strbc8439ab_48:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_strbc8439ab_49:
	.db 91, 73, 78, 73, 84, 93, 32, 73, 110, 105, 99, 105, 97, 108, 105, 122, 97, 110, 100, 111, 32, 83, 79, 32, 77, 97, 110, 99, 104, 97, 0
_strbc8439ab_50:
	.db 91, 73, 78, 73, 84, 93, 32, 77, 111, 100, 111, 32, 117, 115, 117, 97, 114, 105, 111, 32, 40, 83, 61, 48, 44, 32, 73, 61, 48, 41, 0
_strbc8439ab_51:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_strbc8439ab_52:
	.db 91, 73, 78, 73, 84, 93, 32, 67, 114, 105, 97, 110, 100, 111, 32, 80, 114, 111, 99, 101, 115, 115, 111, 32, 65, 46, 46, 46, 0
_strbc8439ab_53:
	.db 91, 73, 78, 73, 84, 93, 32, 80, 114, 111, 99, 101, 115, 115, 111, 32, 65, 32, 80, 73, 68, 58, 32, 0
_strbc8439ab_54:
	.db 91, 73, 78, 73, 84, 93, 32, 67, 114, 105, 97, 110, 100, 111, 32, 80, 114, 111, 99, 101, 115, 115, 111, 32, 66, 46, 46, 46, 0
_strbc8439ab_55:
	.db 91, 73, 78, 73, 84, 93, 32, 80, 114, 111, 99, 101, 115, 115, 111, 32, 66, 32, 80, 73, 68, 58, 32, 0
_strbc8439ab_56:
	.db 91, 73, 78, 73, 84, 93, 32, 67, 114, 105, 97, 110, 100, 111, 32, 80, 114, 111, 99, 101, 115, 115, 111, 32, 73, 79, 46, 46, 46, 0
_strbc8439ab_57:
	.db 91, 73, 78, 73, 84, 93, 32, 80, 114, 111, 99, 101, 115, 115, 111, 32, 73, 79, 32, 80, 73, 68, 58, 32, 0
_strbc8439ab_58:
	.db 91, 73, 78, 73, 84, 93, 32, 69, 115, 112, 101, 114, 97, 110, 100, 111, 32, 80, 73, 68, 32, 0
_strbc8439ab_59:
	.db 46, 46, 46, 0
_strbc8439ab_60:
	.db 91, 73, 78, 73, 84, 93, 32, 82, 101, 116, 111, 109, 97, 100, 111, 33, 32, 80, 73, 68, 32, 0
_strbc8439ab_61:
	.db 32, 97, 99, 97, 98, 111, 117, 46, 0
_strbc8439ab_62:
	.db 91, 73, 78, 73, 84, 93, 32, 69, 115, 112, 101, 114, 97, 110, 100, 111, 32, 80, 73, 68, 32, 0
_strbc8439ab_63:
	.db 46, 46, 46, 0
_strbc8439ab_64:
	.db 91, 73, 78, 73, 84, 93, 32, 82, 101, 116, 111, 109, 97, 100, 111, 33, 32, 80, 73, 68, 32, 0
_strbc8439ab_65:
	.db 32, 97, 99, 97, 98, 111, 117, 46, 0
_strbc8439ab_66:
	.db 91, 73, 78, 73, 84, 93, 32, 69, 115, 112, 101, 114, 97, 110, 100, 111, 32, 80, 73, 68, 32, 0
_strbc8439ab_67:
	.db 46, 46, 46, 0
_strbc8439ab_68:
	.db 91, 73, 78, 73, 84, 93, 32, 82, 101, 116, 111, 109, 97, 100, 111, 33, 32, 80, 73, 68, 32, 0
_strbc8439ab_69:
	.db 32, 97, 99, 97, 98, 111, 117, 46, 0
_strbc8439ab_70:
	.db 91, 73, 78, 73, 84, 93, 32, 69, 115, 112, 101, 114, 97, 32, 115, 101, 108, 102, 58, 32, 101, 114, 114, 111, 32, 45, 49, 32, 40, 79, 75, 41, 0
_strbc8439ab_71:
	.db 91, 73, 78, 73, 84, 93, 32, 69, 115, 112, 101, 114, 97, 32, 105, 110, 101, 120, 105, 115, 116, 58, 32, 101, 114, 114, 111, 32, 45, 49, 32, 40, 79, 75, 41, 0
_strbc8439ab_72:
	.db 91, 73, 78, 73, 84, 93, 32, 70, 105, 108, 104, 111, 115, 32, 99, 111, 110, 99, 108, 117, 105, 100, 111, 115, 46, 0
_strbc8439ab_73:
	.db 91, 73, 78, 73, 84, 93, 32, 70, 105, 110, 97, 108, 105, 122, 97, 110, 100, 111, 32, 105, 110, 105, 116, 46, 46, 46, 0
