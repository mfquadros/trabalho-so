; ===== código gerado por mcc =====
.text
_f_fila_inicializa:
	push bp
	ld bp, sp
	ld r0, 0
	st r0, (_g_fila_inicio)
	ld r0, 0
	st r0, (_g_fila_fim)
	ld r0, 0
	st r0, (_g_fila_n)
	ld sp, bp
	pop bp
	ret
_f_fila_insere:
	push bp
	ld bp, sp
	ld r0, (_g_fila_n)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L9b1076cc_6
	ld r0, 0
	jmp _L9b1076cc_7
_L9b1076cc_6:
	ld r0, 1
_L9b1076cc_7:
	cmp r0, 0
	jmpc eq, _L9b1076cc_8
	ld sp, bp
	pop bp
	ret
_L9b1076cc_8:
	ld r0, _g_fila_prontos
	push r0
	ld r0, (_g_fila_fim)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+4)
	pop r1
	st r0, (r1)
	ld r0, (_g_fila_fim)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_fila_fim)
	ld r0, (_g_fila_fim)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L9b1076cc_9
	ld r0, 0
	jmp _L9b1076cc_10
_L9b1076cc_9:
	ld r0, 1
_L9b1076cc_10:
	cmp r0, 0
	jmpc eq, _L9b1076cc_11
	ld r0, 0
	st r0, (_g_fila_fim)
_L9b1076cc_11:
	ld r0, (_g_fila_n)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_fila_n)
	ld sp, bp
	pop bp
	ret
_f_fila_retira:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, (_g_fila_n)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_18
	ld r0, 0
	jmp _L9b1076cc_19
_L9b1076cc_18:
	ld r0, 1
_L9b1076cc_19:
	cmp r0, 0
	jmpc eq, _L9b1076cc_20
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L9b1076cc_20:
	ld r0, _g_fila_prontos
	push r0
	ld r0, (_g_fila_inicio)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	st r0, (bp+-2)
	ld r0, (_g_fila_inicio)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_fila_inicio)
	ld r0, (_g_fila_inicio)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L9b1076cc_21
	ld r0, 0
	jmp _L9b1076cc_22
_L9b1076cc_21:
	ld r0, 1
_L9b1076cc_22:
	cmp r0, 0
	jmpc eq, _L9b1076cc_23
	ld r0, 0
	st r0, (_g_fila_inicio)
_L9b1076cc_23:
	ld r0, (_g_fila_n)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (_g_fila_n)
	ld r0, (bp+-2)
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_disco_inicializa_programas:
	push bp
	ld bp, sp
	ld r0, 6
	st r0, (_g_n_programas)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 0
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 0
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+2)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 0
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 3
	pop r1
	st r0, (r1+4)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 0
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 0
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 105
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 0
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 1
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 110
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 0
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 2
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 105
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 0
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 3
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 116
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 0
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 4
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 1
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 1
	pop r1
	st r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 1
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 3
	pop r1
	st r0, (r1+2)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 1
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 1
	pop r1
	st r0, (r1+4)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 1
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 0
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 112
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 1
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 1
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 114
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 1
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 2
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 111
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 1
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 3
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 99
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 1
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 4
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 95
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 1
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 5
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 97
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 1
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 6
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 2
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 2
	pop r1
	st r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 2
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 4
	pop r1
	st r0, (r1+2)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 2
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 1
	pop r1
	st r0, (r1+4)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 2
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 0
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 112
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 2
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 1
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 114
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 2
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 2
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 111
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 2
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 3
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 99
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 2
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 4
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 95
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 2
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 5
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 98
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 2
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 6
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 3
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 3
	pop r1
	st r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 3
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 5
	pop r1
	st r0, (r1+2)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 3
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 1
	pop r1
	st r0, (r1+4)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 3
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 0
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 112
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 3
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 1
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 114
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 3
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 2
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 111
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 3
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 3
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 99
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 3
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 4
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 95
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 3
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 5
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 105
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 3
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 6
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 111
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 3
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 7
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 4
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 4
	pop r1
	st r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 4
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 6
	pop r1
	st r0, (r1+2)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 4
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 3
	pop r1
	st r0, (r1+4)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 4
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 0
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 109
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 4
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 1
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 117
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 4
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 2
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 108
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 4
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 3
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 116
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 4
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 4
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 105
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 4
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 5
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 5
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 5
	pop r1
	st r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 5
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 9
	pop r1
	st r0, (r1+2)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 5
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 1
	pop r1
	st r0, (r1+4)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 5
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 0
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 112
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 5
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 1
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 114
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 5
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 2
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 111
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 5
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 3
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 116
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 5
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	ld r0, 4
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	stb r0, (r1)
	ld sp, bp
	pop bp
	ret
_f_so_disco_le_bloco:
	push bp
	ld bp, sp
	sub sp, 10
	ld r0, 18
	st r0, (bp+-8)
	ld r0, 40
	st r0, (bp+-10)
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-10)
	push r0
	ld r0, (bp+-8)
	ld r1, r0
	pop r0
	mul r0, r1
	ld r1, r0
	pop r0
	div r0, r1
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	ld r2, r0
	div r0, r1
	mul r0, r1
	sub r2, r0
	ld r0, r2
	st r0, (bp+-2)
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-8)
	ld r1, r0
	pop r0
	div r0, r1
	push r0
	ld r0, (bp+-10)
	ld r1, r0
	pop r0
	ld r2, r0
	div r0, r1
	mul r0, r1
	sub r2, r0
	ld r0, r2
	st r0, (bp+-4)
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-8)
	ld r1, r0
	pop r0
	ld r2, r0
	div r0, r1
	mul r0, r1
	sub r2, r0
	ld r0, r2
	st r0, (bp+-6)
	ld r0, (bp+6)
	push r0
	ld r0, (bp+-6)
	push r0
	ld r0, (bp+-4)
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_so_disco_le_setor
	add sp, 8
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_so_disco_escreve_bloco:
	push bp
	ld bp, sp
	sub sp, 10
	ld r0, 18
	st r0, (bp+-8)
	ld r0, 40
	st r0, (bp+-10)
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-10)
	push r0
	ld r0, (bp+-8)
	ld r1, r0
	pop r0
	mul r0, r1
	ld r1, r0
	pop r0
	div r0, r1
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	ld r2, r0
	div r0, r1
	mul r0, r1
	sub r2, r0
	ld r0, r2
	st r0, (bp+-2)
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-8)
	ld r1, r0
	pop r0
	div r0, r1
	push r0
	ld r0, (bp+-10)
	ld r1, r0
	pop r0
	ld r2, r0
	div r0, r1
	mul r0, r1
	sub r2, r0
	ld r0, r2
	st r0, (bp+-4)
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-8)
	ld r1, r0
	pop r0
	ld r2, r0
	div r0, r1
	mul r0, r1
	sub r2, r0
	ld r0, r2
	st r0, (bp+-6)
	ld r0, (bp+6)
	push r0
	ld r0, (bp+-6)
	push r0
	ld r0, (bp+-4)
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_so_disco_escreve_setor
	add sp, 8
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_memoria_inicializa:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 0
	st r0, (_g_contador_ordem_fifo)
	ld r0, 0
	st r0, (bp+-2)
_L9b1076cc_28:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_30
	ld r0, 0
	jmp _L9b1076cc_31
_L9b1076cc_30:
	ld r0, 1
_L9b1076cc_31:
	cmp r0, 0
	jmpc eq, _L9b1076cc_29
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+2)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, 1
	xor r0, -1
	add r0, 1
	pop r1
	st r0, (r1+4)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+6)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+8)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+10)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+12)
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L9b1076cc_28
_L9b1076cc_29:
	ld sp, bp
	pop bp
	ret
_f_procura_slot_por_pid:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L9b1076cc_43:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_45
	ld r0, 0
	jmp _L9b1076cc_46
_L9b1076cc_45:
	ld r0, 1
_L9b1076cc_46:
	cmp r0, 0
	jmpc eq, _L9b1076cc_44
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L9b1076cc_49
	ld r0, 0
	jmp _L9b1076cc_50
_L9b1076cc_49:
	ld r0, 1
_L9b1076cc_50:
	cmp r0, 0
	jmpc eq, _L9b1076cc_48
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, (bp+4)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_51
	ld r0, 0
	jmp _L9b1076cc_52
_L9b1076cc_51:
	ld r0, 1
_L9b1076cc_52:
	cmp r0, 0
	jmpc eq, _L9b1076cc_48
	ld r0, 1
	jmp _L9b1076cc_47
_L9b1076cc_48:
	ld r0, 0
_L9b1076cc_47:
	cmp r0, 0
	jmpc eq, _L9b1076cc_53
	ld r0, (bp+-2)
	ld sp, bp
	pop bp
	ret
_L9b1076cc_53:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L9b1076cc_43
_L9b1076cc_44:
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_escolhe_quadro_vitima:
	push bp
	ld bp, sp
	sub sp, 6
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (bp+-4)
	ld r0, 0
	st r0, (bp+-6)
	ld r0, 1
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_90
	ld r0, 0
	jmp _L9b1076cc_91
_L9b1076cc_90:
	ld r0, 1
_L9b1076cc_91:
	cmp r0, 0
	jmpc eq, _L9b1076cc_92
	ld r0, 0
	st r0, (bp+-2)
_L9b1076cc_93:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_95
	ld r0, 0
	jmp _L9b1076cc_96
_L9b1076cc_95:
	ld r0, 1
_L9b1076cc_96:
	cmp r0, 0
	jmpc eq, _L9b1076cc_94
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1)
	cmp r0, 0
	jmpc eq, _L9b1076cc_98
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+8)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_99
	ld r0, 0
	jmp _L9b1076cc_100
_L9b1076cc_99:
	ld r0, 1
_L9b1076cc_100:
	cmp r0, 0
	jmpc eq, _L9b1076cc_98
	ld r0, 1
	jmp _L9b1076cc_97
_L9b1076cc_98:
	ld r0, 0
_L9b1076cc_97:
	cmp r0, 0
	jmpc eq, _L9b1076cc_101
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_104
	ld r0, 0
	jmp _L9b1076cc_105
_L9b1076cc_104:
	ld r0, 1
_L9b1076cc_105:
	cmp r0, 0
	jmpc ne, _L9b1076cc_103
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+10)
	push r0
	ld r0, (bp+-6)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_106
	ld r0, 0
	jmp _L9b1076cc_107
_L9b1076cc_106:
	ld r0, 1
_L9b1076cc_107:
	cmp r0, 0
	jmpc ne, _L9b1076cc_103
	ld r0, 0
	jmp _L9b1076cc_102
_L9b1076cc_103:
	ld r0, 1
_L9b1076cc_102:
	cmp r0, 0
	jmpc eq, _L9b1076cc_108
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+10)
	st r0, (bp+-6)
	ld r0, (bp+-2)
	st r0, (bp+-4)
_L9b1076cc_108:
_L9b1076cc_101:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L9b1076cc_93
_L9b1076cc_94:
	jmp _L9b1076cc_109
_L9b1076cc_92:
	ld r0, 0
	st r0, (bp+-2)
_L9b1076cc_110:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_112
	ld r0, 0
	jmp _L9b1076cc_113
_L9b1076cc_112:
	ld r0, 1
_L9b1076cc_113:
	cmp r0, 0
	jmpc eq, _L9b1076cc_111
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1)
	cmp r0, 0
	jmpc eq, _L9b1076cc_115
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+8)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_116
	ld r0, 0
	jmp _L9b1076cc_117
_L9b1076cc_116:
	ld r0, 1
_L9b1076cc_117:
	cmp r0, 0
	jmpc eq, _L9b1076cc_115
	ld r0, 1
	jmp _L9b1076cc_114
_L9b1076cc_115:
	ld r0, 0
_L9b1076cc_114:
	cmp r0, 0
	jmpc eq, _L9b1076cc_118
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_121
	ld r0, 0
	jmp _L9b1076cc_122
_L9b1076cc_121:
	ld r0, 1
_L9b1076cc_122:
	cmp r0, 0
	jmpc ne, _L9b1076cc_120
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+12)
	push r0
	ld r0, (bp+-6)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_123
	ld r0, 0
	jmp _L9b1076cc_124
_L9b1076cc_123:
	ld r0, 1
_L9b1076cc_124:
	cmp r0, 0
	jmpc ne, _L9b1076cc_120
	ld r0, 0
	jmp _L9b1076cc_119
_L9b1076cc_120:
	ld r0, 1
_L9b1076cc_119:
	cmp r0, 0
	jmpc eq, _L9b1076cc_125
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+12)
	st r0, (bp+-6)
	ld r0, (bp+-2)
	st r0, (bp+-4)
_L9b1076cc_125:
_L9b1076cc_118:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L9b1076cc_110
_L9b1076cc_111:
_L9b1076cc_109:
	ld r0, (bp+-4)
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_quadro_aloca:
	push bp
	ld bp, sp
	sub sp, 24
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (bp+-4)
	ld r0, 0
	st r0, (bp+-2)
_L9b1076cc_155:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_157
	ld r0, 0
	jmp _L9b1076cc_158
_L9b1076cc_157:
	ld r0, 1
_L9b1076cc_158:
	cmp r0, 0
	jmpc eq, _L9b1076cc_156
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_159
	ld r0, 0
	jmp _L9b1076cc_160
_L9b1076cc_159:
	ld r0, 1
_L9b1076cc_160:
	cmp r0, 0
	jmpc eq, _L9b1076cc_161
	ld r0, (bp+-2)
	st r0, (bp+-4)
	jmp _L9b1076cc_156
_L9b1076cc_161:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L9b1076cc_155
_L9b1076cc_156:
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_162
	ld r0, 0
	jmp _L9b1076cc_163
_L9b1076cc_162:
	ld r0, 1
_L9b1076cc_163:
	cmp r0, 0
	jmpc eq, _L9b1076cc_164
	call _f_escolhe_quadro_vitima
	st r0, (bp+-6)
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_165
	ld r0, 0
	jmp _L9b1076cc_166
_L9b1076cc_165:
	ld r0, 1
_L9b1076cc_166:
	cmp r0, 0
	jmpc eq, _L9b1076cc_167
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L9b1076cc_167:
	ld r0, (bp+-6)
	st r0, (bp+-4)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-6)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+2)
	st r0, (bp+-8)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-6)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+6)
	st r0, (bp+-10)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-6)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+4)
	st r0, (bp+-12)
	ld r0, (bp+-12)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L9b1076cc_172
	ld r0, 0
	jmp _L9b1076cc_173
_L9b1076cc_172:
	ld r0, 1
_L9b1076cc_173:
	cmp r0, 0
	jmpc eq, _L9b1076cc_171
	ld r0, (bp+-12)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_174
	ld r0, 0
	jmp _L9b1076cc_175
_L9b1076cc_174:
	ld r0, 1
_L9b1076cc_175:
	cmp r0, 0
	jmpc eq, _L9b1076cc_171
	ld r0, 1
	jmp _L9b1076cc_170
_L9b1076cc_171:
	ld r0, 0
_L9b1076cc_170:
	cmp r0, 0
	jmpc eq, _L9b1076cc_169
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-12)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, (bp+-8)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_176
	ld r0, 0
	jmp _L9b1076cc_177
_L9b1076cc_176:
	ld r0, 1
_L9b1076cc_177:
	cmp r0, 0
	jmpc eq, _L9b1076cc_169
	ld r0, 1
	jmp _L9b1076cc_168
_L9b1076cc_169:
	ld r0, 0
_L9b1076cc_168:
	cmp r0, 0
	jmpc eq, _L9b1076cc_178
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-6)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+8)
	cmp r0, 0
	jmpc eq, _L9b1076cc_179
	ld r0, 128
	push r0
	ld r0, (bp+-10)
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-14)
	jmp _L9b1076cc_180
_L9b1076cc_179:
	ld r0, (bp+-10)
	st r0, (bp+-14)
_L9b1076cc_180:
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-12)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+48)
	push r0
	ld r0, (bp+-14)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	st r0, (bp+-16)
	ld r0, (bp+-16)
	push r0
	ld r0, 14
	ld r1, r0
	pop r0
	shr r0, r1
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	and r0, r1
	st r0, (bp+-18)
	ld r0, (bp+-18)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_181
	ld r0, 0
	jmp _L9b1076cc_182
_L9b1076cc_181:
	ld r0, 1
_L9b1076cc_182:
	cmp r0, 0
	jmpc eq, _L9b1076cc_183
	ld r0, 80
	push r0
	ld r0, (bp+-6)
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-20)
	ld r0, (bp+-20)
	push r0
	ld r0, 512
	ld r1, r0
	pop r0
	mul r0, r1
	st r0, (bp+-22)
	ld r0, 10
	push r0
	ld r0, (bp+-8)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	mul r0, r1
	ld r1, r0
	pop r0
	add r0, r1
	push r0
	ld r0, (bp+-10)
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-24)
	ld r0, (bp+-22)
	push r0
	ld r0, (bp+-24)
	push r0
	call _f_so_disco_escreve_bloco
	add sp, 4
	ld r0, (_g_metricas+12)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_metricas+12)
_L9b1076cc_183:
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-12)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+48)
	push r0
	ld r0, (bp+-14)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
_L9b1076cc_178:
	ld r0, (_g_metricas+10)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_metricas+10)
_L9b1076cc_164:
	ld r0, (_g_contador_ordem_fifo)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_contador_ordem_fifo)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-4)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, 1
	pop r1
	st r0, (r1)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-4)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+4)
	pop r1
	st r0, (r1+2)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-4)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+6)
	pop r1
	st r0, (r1+4)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-4)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+8)
	pop r1
	st r0, (r1+6)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-4)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+10)
	pop r1
	st r0, (r1+8)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-4)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, (_g_contador_ordem_fifo)
	pop r1
	st r0, (r1+10)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-4)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, 32768
	pop r1
	st r0, (r1+12)
	ld r0, 80
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	pop r0
	add r0, r1
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_quadro_libera_todos:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L9b1076cc_193:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_195
	ld r0, 0
	jmp _L9b1076cc_196
_L9b1076cc_195:
	ld r0, 1
_L9b1076cc_196:
	cmp r0, 0
	jmpc eq, _L9b1076cc_194
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1)
	cmp r0, 0
	jmpc eq, _L9b1076cc_198
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, (bp+4)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_199
	ld r0, 0
	jmp _L9b1076cc_200
_L9b1076cc_199:
	ld r0, 1
_L9b1076cc_200:
	cmp r0, 0
	jmpc eq, _L9b1076cc_198
	ld r0, 1
	jmp _L9b1076cc_197
_L9b1076cc_198:
	ld r0, 0
_L9b1076cc_197:
	cmp r0, 0
	jmpc eq, _L9b1076cc_201
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+2)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, 1
	xor r0, -1
	add r0, 1
	pop r1
	st r0, (r1+4)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+6)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+8)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+10)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+12)
_L9b1076cc_201:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L9b1076cc_193
_L9b1076cc_194:
	ld sp, bp
	pop bp
	ret
_f_so_cria_proc_interno:
	push bp
	ld bp, sp
	sub sp, 16
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_268
	ld r0, 0
	jmp _L9b1076cc_269
_L9b1076cc_268:
	ld r0, 1
_L9b1076cc_269:
	cmp r0, 0
	jmpc ne, _L9b1076cc_267
	ld r0, (bp+4)
	push r0
	ld r0, (_g_n_programas)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L9b1076cc_270
	ld r0, 0
	jmp _L9b1076cc_271
_L9b1076cc_270:
	ld r0, 1
_L9b1076cc_271:
	cmp r0, 0
	jmpc ne, _L9b1076cc_267
	ld r0, 0
	jmp _L9b1076cc_266
_L9b1076cc_267:
	ld r0, 1
_L9b1076cc_266:
	cmp r0, 0
	jmpc eq, _L9b1076cc_272
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L9b1076cc_272:
	ld r0, _g_tabela_programas
	push r0
	ld r0, (bp+4)
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	st r0, (bp+-16)
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (bp+-2)
	ld r0, 0
	st r0, (bp+-4)
_L9b1076cc_273:
	ld r0, (bp+-4)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_275
	ld r0, 0
	jmp _L9b1076cc_276
_L9b1076cc_275:
	ld r0, 1
_L9b1076cc_276:
	cmp r0, 0
	jmpc eq, _L9b1076cc_274
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-4)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_277
	ld r0, 0
	jmp _L9b1076cc_278
_L9b1076cc_277:
	ld r0, 1
_L9b1076cc_278:
	cmp r0, 0
	jmpc eq, _L9b1076cc_279
	ld r0, (bp+-4)
	st r0, (bp+-2)
	jmp _L9b1076cc_274
_L9b1076cc_279:
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-4)
	jmp _L9b1076cc_273
_L9b1076cc_274:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_280
	ld r0, 0
	jmp _L9b1076cc_281
_L9b1076cc_280:
	ld r0, 1
_L9b1076cc_281:
	cmp r0, 0
	jmpc eq, _L9b1076cc_282
	ld r0, 0
	st r0, (bp+-4)
_L9b1076cc_283:
	ld r0, (bp+-4)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_285
	ld r0, 0
	jmp _L9b1076cc_286
_L9b1076cc_285:
	ld r0, 1
_L9b1076cc_286:
	cmp r0, 0
	jmpc eq, _L9b1076cc_284
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-4)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_287
	ld r0, 0
	jmp _L9b1076cc_288
_L9b1076cc_287:
	ld r0, 1
_L9b1076cc_288:
	cmp r0, 0
	jmpc eq, _L9b1076cc_289
	ld r0, (bp+-4)
	st r0, (bp+-2)
	jmp _L9b1076cc_284
_L9b1076cc_289:
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-4)
	jmp _L9b1076cc_283
_L9b1076cc_284:
_L9b1076cc_282:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_290
	ld r0, 0
	jmp _L9b1076cc_291
_L9b1076cc_290:
	ld r0, 1
_L9b1076cc_291:
	cmp r0, 0
	jmpc eq, _L9b1076cc_292
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L9b1076cc_292:
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, r1
	st r0, (bp+-14)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, (_g_proximo_pid)
	pop r1
	st r0, (r1)
	ld r0, (_g_proximo_pid)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_proximo_pid)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+4)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+6)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, 500
	pop r1
	st r0, (r1+8)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, (bp+4)
	pop r1
	st r0, (r1+42)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, (bp+-16)
	ld r1, r0
	ld r0, (r1+4)
	pop r1
	st r0, (r1+44)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, 1
	pop r1
	st r0, (r1+46)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, _g_tabelas_paginas
	push r0
	ld r0, (bp+-2)
	mul r0, 512
	pop r1
	add r1, r0
	ld r0, r1
	push r0
	ld r0, 0
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, r1
	pop r1
	st r0, (r1+48)
	ld r0, 0
	st r0, (bp+-4)
_L9b1076cc_293:
	ld r0, (bp+-4)
	push r0
	ld r0, 256
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_295
	ld r0, 0
	jmp _L9b1076cc_296
_L9b1076cc_295:
	ld r0, 1
_L9b1076cc_296:
	cmp r0, 0
	jmpc eq, _L9b1076cc_294
	ld r0, (bp+-14)
	ld r1, r0
	ld r0, (r1+48)
	push r0
	ld r0, (bp+-4)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-4)
	jmp _L9b1076cc_293
_L9b1076cc_294:
	ld r0, 1
	push r0
	ld r0, 0
	push r0
	ld r0, (bp+-2)
	push r0
	ld r0, (bp+-14)
	ld r1, r0
	ld r0, (r1)
	push r0
	call _f_quadro_aloca
	add sp, 8
	st r0, (bp+-6)
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_297
	ld r0, 0
	jmp _L9b1076cc_298
_L9b1076cc_297:
	ld r0, 1
_L9b1076cc_298:
	cmp r0, 0
	jmpc eq, _L9b1076cc_299
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+2)
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L9b1076cc_299:
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, (bp+-6)
	pop r1
	st r0, (r1+50)
	ld r0, (bp+-14)
	ld r1, r0
	ld r0, (r1+48)
	push r0
	ld r0, 128
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 57344
	push r0
	ld r0, (bp+-6)
	push r0
	ld r0, 8191
	ld r1, r0
	pop r0
	and r0, r1
	ld r1, r0
	pop r0
	or r0, r1
	pop r1
	st r0, (r1)
	ld r0, (bp+4)
	push r0
	ld r0, 5
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_300
	ld r0, 0
	jmp _L9b1076cc_301
_L9b1076cc_300:
	ld r0, 1
_L9b1076cc_301:
	cmp r0, 0
	jmpc eq, _L9b1076cc_302
	ld r0, (bp+-14)
	ld r1, r0
	ld r0, (r1+48)
	push r0
	ld r0, 128
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 57344
	push r0
	ld r0, (bp+-6)
	push r0
	ld r0, 8191
	ld r1, r0
	pop r0
	and r0, r1
	ld r1, r0
	pop r0
	or r0, r1
	pop r1
	st r0, (r1)
	ld r0, (bp+-14)
	ld r1, r0
	ld r0, r1
	add r0, 10
	push r0
	ld r0, 6
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 1024
	pop r1
	st r0, (r1)
	jmp _L9b1076cc_303
_L9b1076cc_302:
	ld r0, (bp+-14)
	ld r1, r0
	ld r0, r1
	add r0, 10
	push r0
	ld r0, 6
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 512
	pop r1
	st r0, (r1)
_L9b1076cc_303:
	ld r0, 1
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_306
	ld r0, 0
	jmp _L9b1076cc_307
_L9b1076cc_306:
	ld r0, 1
_L9b1076cc_307:
	cmp r0, 0
	jmpc ne, _L9b1076cc_305
	ld r0, (bp+4)
	push r0
	ld r0, 5
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_308
	ld r0, 0
	jmp _L9b1076cc_309
_L9b1076cc_308:
	ld r0, 1
_L9b1076cc_309:
	cmp r0, 0
	jmpc ne, _L9b1076cc_305
	ld r0, 0
	jmp _L9b1076cc_304
_L9b1076cc_305:
	ld r0, 1
_L9b1076cc_304:
	cmp r0, 0
	jmpc eq, _L9b1076cc_310
	ld r0, 0
	st r0, (bp+-4)
_L9b1076cc_311:
	ld r0, (bp+-4)
	push r0
	ld r0, (bp+-14)
	ld r1, r0
	ld r0, (r1+44)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_313
	ld r0, 0
	jmp _L9b1076cc_314
_L9b1076cc_313:
	ld r0, 1
_L9b1076cc_314:
	cmp r0, 0
	jmpc eq, _L9b1076cc_312
	ld r0, 0
	push r0
	ld r0, (bp+-4)
	push r0
	ld r0, (bp+-2)
	push r0
	ld r0, (bp+-14)
	ld r1, r0
	ld r0, (r1)
	push r0
	call _f_quadro_aloca
	add sp, 8
	st r0, (bp+-8)
	ld r0, (bp+-16)
	ld r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-10)
	ld r0, (bp+-8)
	push r0
	ld r0, 512
	ld r1, r0
	pop r0
	mul r0, r1
	st r0, (bp+-12)
	ld r0, (bp+-12)
	push r0
	ld r0, (bp+-10)
	push r0
	call _f_so_disco_le_bloco
	add sp, 4
	ld r0, (bp+-14)
	ld r1, r0
	ld r0, (r1+48)
	push r0
	ld r0, (bp+-4)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 24576
	push r0
	ld r0, (bp+-8)
	push r0
	ld r0, 8191
	ld r1, r0
	pop r0
	and r0, r1
	ld r1, r0
	pop r0
	or r0, r1
	pop r1
	st r0, (r1)
	ld r0, (bp+4)
	push r0
	ld r0, 5
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_317
	ld r0, 0
	jmp _L9b1076cc_318
_L9b1076cc_317:
	ld r0, 1
_L9b1076cc_318:
	cmp r0, 0
	jmpc eq, _L9b1076cc_316
	ld r0, (bp+-4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_319
	ld r0, 0
	jmp _L9b1076cc_320
_L9b1076cc_319:
	ld r0, 1
_L9b1076cc_320:
	cmp r0, 0
	jmpc eq, _L9b1076cc_316
	ld r0, 1
	jmp _L9b1076cc_315
_L9b1076cc_316:
	ld r0, 0
_L9b1076cc_315:
	cmp r0, 0
	jmpc eq, _L9b1076cc_321
	ld r0, (bp+-14)
	ld r1, r0
	ld r0, (r1+48)
	push r0
	ld r0, 128
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 24576
	push r0
	ld r0, (bp+-8)
	push r0
	ld r0, 8191
	ld r1, r0
	pop r0
	and r0, r1
	ld r1, r0
	pop r0
	or r0, r1
	pop r1
	st r0, (r1)
_L9b1076cc_321:
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-4)
	jmp _L9b1076cc_311
_L9b1076cc_312:
_L9b1076cc_310:
	ld r0, 0
	st r0, (bp+-4)
_L9b1076cc_322:
	ld r0, (bp+-4)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_324
	ld r0, 0
	jmp _L9b1076cc_325
_L9b1076cc_324:
	ld r0, 1
_L9b1076cc_325:
	cmp r0, 0
	jmpc eq, _L9b1076cc_323
	ld r0, (bp+-14)
	ld r1, r0
	ld r0, r1
	add r0, 10
	push r0
	ld r0, (bp+-4)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-4)
	jmp _L9b1076cc_322
_L9b1076cc_323:
	ld r0, (bp+4)
	push r0
	ld r0, 5
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_326
	ld r0, 0
	jmp _L9b1076cc_327
_L9b1076cc_326:
	ld r0, 1
_L9b1076cc_327:
	cmp r0, 0
	jmpc eq, _L9b1076cc_328
	ld r0, (bp+-14)
	ld r1, r0
	ld r0, r1
	add r0, 10
	push r0
	ld r0, 6
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 1024
	pop r1
	st r0, (r1)
	jmp _L9b1076cc_329
_L9b1076cc_328:
	ld r0, (bp+-14)
	ld r1, r0
	ld r0, r1
	add r0, 10
	push r0
	ld r0, 6
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 512
	pop r1
	st r0, (r1)
_L9b1076cc_329:
	ld r0, (bp+-14)
	ld r1, r0
	ld r0, r1
	add r0, 10
	push r0
	ld r0, 7
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, (bp+-14)
	ld r1, r0
	ld r0, r1
	add r0, 10
	push r0
	ld r0, 8
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 16384
	pop r1
	st r0, (r1)
	ld r0, (bp+-14)
	ld r1, r0
	ld r0, r1
	add r0, 10
	push r0
	ld r0, 12
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+-14)
	ld r1, r0
	ld r0, (r1+48)
	pop r1
	st r0, (r1)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+52)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, (_g_tempo_sistema)
	pop r1
	st r0, (r1+54)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+56)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+58)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+60)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+62)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+64)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+66)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+68)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+70)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, (_g_tempo_sistema)
	pop r1
	st r0, (r1+72)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+74)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+76)
	ld r0, (bp+-14)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+78)
	ld r0, (_g_metricas)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_metricas)
	ld r0, 1
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (bp+-14)
	ld r1, r0
	ld r0, (r1)
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_so_mata_proc_interno:
	push bp
	ld bp, sp
	sub sp, 6
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+4)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, r1
	st r0, (bp+-2)
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1)
	st r0, (bp+-4)
	ld r0, 4
	push r0
	ld r0, (bp+4)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (_g_tempo_sistema)
	pop r1
	st r0, (r1+56)
	ld r0, (bp+-4)
	push r0
	call _f_quadro_libera_todos
	add sp, 2
	ld r0, 0
	st r0, (bp+-6)
_L9b1076cc_352:
	ld r0, (bp+-6)
	push r0
	ld r0, 256
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_354
	ld r0, 0
	jmp _L9b1076cc_355
_L9b1076cc_354:
	ld r0, 1
_L9b1076cc_355:
	cmp r0, 0
	jmpc eq, _L9b1076cc_353
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+48)
	push r0
	ld r0, (bp+-6)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-6)
	jmp _L9b1076cc_352
_L9b1076cc_353:
	ld r0, 0
	st r0, (bp+-6)
_L9b1076cc_356:
	ld r0, (bp+-6)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_358
	ld r0, 0
	jmp _L9b1076cc_359
_L9b1076cc_358:
	ld r0, 1
_L9b1076cc_359:
	cmp r0, 0
	jmpc eq, _L9b1076cc_357
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_364
	ld r0, 0
	jmp _L9b1076cc_365
_L9b1076cc_364:
	ld r0, 1
_L9b1076cc_365:
	cmp r0, 0
	jmpc eq, _L9b1076cc_363
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+4)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_366
	ld r0, 0
	jmp _L9b1076cc_367
_L9b1076cc_366:
	ld r0, 1
_L9b1076cc_367:
	cmp r0, 0
	jmpc eq, _L9b1076cc_363
	ld r0, 1
	jmp _L9b1076cc_362
_L9b1076cc_363:
	ld r0, 0
_L9b1076cc_362:
	cmp r0, 0
	jmpc eq, _L9b1076cc_361
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+6)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_368
	ld r0, 0
	jmp _L9b1076cc_369
_L9b1076cc_368:
	ld r0, 1
_L9b1076cc_369:
	cmp r0, 0
	jmpc eq, _L9b1076cc_361
	ld r0, 1
	jmp _L9b1076cc_360
_L9b1076cc_361:
	ld r0, 0
_L9b1076cc_360:
	cmp r0, 0
	jmpc eq, _L9b1076cc_370
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 80
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+4)
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 80
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+6)
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 10
	push r0
	ld r0, 0
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, 1
	push r0
	ld r0, (bp+-6)
	push r0
	call _f_so_muda_estado
	add sp, 4
_L9b1076cc_370:
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-6)
	jmp _L9b1076cc_356
_L9b1076cc_357:
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_371
	ld r0, 0
	jmp _L9b1076cc_372
_L9b1076cc_371:
	ld r0, 1
_L9b1076cc_372:
	cmp r0, 0
	jmpc eq, _L9b1076cc_373
	ld r0, (_g_tempo_sistema)
	st r0, (_g_metricas+2)
	call _f_so_imprime_relatorio
	call _f_so_halt
_L9b1076cc_373:
	ld sp, bp
	pop bp
	ret
_f_so_trata_pagina_ausente:
	push bp
	ld bp, sp
	sub sp, 14
	ld r0, _g_metricas+14
	push r0
	ld r0, 5
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_metricas+14
	push r0
	ld r0, 5
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1)
	ld r0, (_g_processo_atual)
	st r0, (bp+-6)
	ld r0, (bp+-6)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_401
	ld r0, 0
	jmp _L9b1076cc_402
_L9b1076cc_401:
	ld r0, 1
_L9b1076cc_402:
	cmp r0, 0
	jmpc ne, _L9b1076cc_400
	ld r0, (bp+-6)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L9b1076cc_403
	ld r0, 0
	jmp _L9b1076cc_404
_L9b1076cc_403:
	ld r0, 1
_L9b1076cc_404:
	cmp r0, 0
	jmpc ne, _L9b1076cc_400
	ld r0, 0
	jmp _L9b1076cc_399
_L9b1076cc_400:
	ld r0, 1
_L9b1076cc_399:
	cmp r0, 0
	jmpc eq, _L9b1076cc_405
	ld r0, _str9b1076cc_10
	push r0
	call _f_so_puts
	add sp, 2
	call _f_so_halt
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_L9b1076cc_405:
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, r1
	st r0, (bp+-2)
	ld r0, _g_tabela_programas
	push r0
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+42)
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	st r0, (bp+-4)
	ld r0, (bp+6)
	push r0
	ld r0, 9
	ld r1, r0
	pop r0
	shr r0, r1
	push r0
	ld r0, 127
	ld r1, r0
	pop r0
	and r0, r1
	st r0, (bp+-8)
	ld r0, (bp+-8)
	push r0
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+44)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L9b1076cc_406
	ld r0, 0
	jmp _L9b1076cc_407
_L9b1076cc_406:
	ld r0, 1
_L9b1076cc_407:
	cmp r0, 0
	jmpc eq, _L9b1076cc_408
	ld r0, _str9b1076cc_11
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_12
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_13
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _str9b1076cc_14
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+6)
	push r0
	call _f_so_print_hex
	add sp, 2
	ld r0, _str9b1076cc_15
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+-8)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str9b1076cc_16
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_17
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-6)
	push r0
	call _f_so_salva_quadro
	add sp, 4
	ld r0, (bp+-6)
	push r0
	call _f_so_mata_proc_interno
	add sp, 2
	call _f_so_escolhe_proximo
	st r0, (_g_processo_atual)
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L9b1076cc_409
	ld r0, 0
	jmp _L9b1076cc_410
_L9b1076cc_409:
	ld r0, 1
_L9b1076cc_410:
	cmp r0, 0
	jmpc eq, _L9b1076cc_411
	ld r0, 2
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (bp+4)
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_restaura_quadro
	add sp, 4
	ld r0, (_g_quantum_config)
	st r0, (_g_quantum_restante)
_L9b1076cc_411:
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_L9b1076cc_408:
	ld r0, 1
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_412
	ld r0, 0
	jmp _L9b1076cc_413
_L9b1076cc_412:
	ld r0, 1
_L9b1076cc_413:
	cmp r0, 0
	jmpc eq, _L9b1076cc_414
	ld r0, _str9b1076cc_18
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-6)
	push r0
	call _f_so_salva_quadro
	add sp, 4
	ld r0, (bp+-6)
	push r0
	call _f_so_mata_proc_interno
	add sp, 2
	call _f_so_escolhe_proximo
	st r0, (_g_processo_atual)
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L9b1076cc_415
	ld r0, 0
	jmp _L9b1076cc_416
_L9b1076cc_415:
	ld r0, 1
_L9b1076cc_416:
	cmp r0, 0
	jmpc eq, _L9b1076cc_417
	ld r0, 2
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (bp+4)
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_restaura_quadro
	add sp, 4
	ld r0, (_g_quantum_config)
	st r0, (_g_quantum_restante)
_L9b1076cc_417:
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_L9b1076cc_414:
	ld r0, (_g_metricas+8)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_metricas+8)
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+52)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+52)
	ld r0, 0
	push r0
	ld r0, (bp+-8)
	push r0
	ld r0, (bp+-6)
	push r0
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1)
	push r0
	call _f_quadro_aloca
	add sp, 8
	st r0, (bp+-10)
	ld r0, (bp+-10)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_418
	ld r0, 0
	jmp _L9b1076cc_419
_L9b1076cc_418:
	ld r0, 1
_L9b1076cc_419:
	cmp r0, 0
	jmpc eq, _L9b1076cc_420
	ld r0, _str9b1076cc_19
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-6)
	push r0
	call _f_so_salva_quadro
	add sp, 4
	ld r0, (bp+-6)
	push r0
	call _f_so_mata_proc_interno
	add sp, 2
	call _f_so_escolhe_proximo
	st r0, (_g_processo_atual)
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L9b1076cc_421
	ld r0, 0
	jmp _L9b1076cc_422
_L9b1076cc_421:
	ld r0, 1
_L9b1076cc_422:
	cmp r0, 0
	jmpc eq, _L9b1076cc_423
	ld r0, 2
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (bp+4)
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_restaura_quadro
	add sp, 4
	ld r0, (_g_quantum_config)
	st r0, (_g_quantum_restante)
_L9b1076cc_423:
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_L9b1076cc_420:
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, (bp+-8)
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-14)
	ld r0, (bp+-10)
	push r0
	ld r0, 512
	ld r1, r0
	pop r0
	mul r0, r1
	st r0, (bp+-12)
	ld r0, (bp+-12)
	push r0
	ld r0, (bp+-14)
	push r0
	call _f_so_disco_le_bloco
	add sp, 4
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+48)
	push r0
	ld r0, (bp+-8)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 24576
	push r0
	ld r0, (bp+-10)
	push r0
	ld r0, 8191
	ld r1, r0
	pop r0
	and r0, r1
	ld r1, r0
	pop r0
	or r0, r1
	pop r1
	st r0, (r1)
	ld r0, 0
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_so_trata_violacao_protecao:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, _g_metricas+14
	push r0
	ld r0, 1
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_metricas+14
	push r0
	ld r0, 1
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1)
	ld r0, (_g_processo_atual)
	st r0, (bp+-4)
	ld r0, (bp+-4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L9b1076cc_436
	ld r0, 0
	jmp _L9b1076cc_437
_L9b1076cc_436:
	ld r0, 1
_L9b1076cc_437:
	cmp r0, 0
	jmpc eq, _L9b1076cc_435
	ld r0, (bp+-4)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_438
	ld r0, 0
	jmp _L9b1076cc_439
_L9b1076cc_438:
	ld r0, 1
_L9b1076cc_439:
	cmp r0, 0
	jmpc eq, _L9b1076cc_435
	ld r0, 1
	jmp _L9b1076cc_434
_L9b1076cc_435:
	ld r0, 0
_L9b1076cc_434:
	cmp r0, 0
	jmpc eq, _L9b1076cc_440
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-4)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, r1
	st r0, (bp+-2)
	ld r0, _str9b1076cc_27
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_28
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_29
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _str9b1076cc_30
	push r0
	call _f_so_print_str
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str9b1076cc_31
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+6)
	push r0
	call _f_so_print_hex
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str9b1076cc_32
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_33
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-4)
	push r0
	call _f_so_salva_quadro
	add sp, 4
	ld r0, (bp+-4)
	push r0
	call _f_so_mata_proc_interno
	add sp, 2
	call _f_so_escolhe_proximo
	st r0, (_g_processo_atual)
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L9b1076cc_441
	ld r0, 0
	jmp _L9b1076cc_442
_L9b1076cc_441:
	ld r0, 1
_L9b1076cc_442:
	cmp r0, 0
	jmpc eq, _L9b1076cc_443
	ld r0, 2
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (bp+4)
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_restaura_quadro
	add sp, 4
	ld r0, (_g_quantum_config)
	st r0, (_g_quantum_restante)
_L9b1076cc_443:
_L9b1076cc_440:
	ld sp, bp
	pop bp
	ret
_f_so_muda_estado:
	push bp
	ld bp, sp
	sub sp, 6
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+4)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, r1
	st r0, (bp+-2)
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+2)
	st r0, (bp+-6)
	ld r0, (_g_tempo_sistema)
	push r0
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+72)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-4)
	ld r0, (bp+-4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L9b1076cc_472
	ld r0, 0
	jmp _L9b1076cc_473
_L9b1076cc_472:
	ld r0, 1
_L9b1076cc_473:
	cmp r0, 0
	jmpc eq, _L9b1076cc_474
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_475
	ld r0, 0
	jmp _L9b1076cc_476
_L9b1076cc_475:
	ld r0, 1
_L9b1076cc_476:
	cmp r0, 0
	jmpc eq, _L9b1076cc_477
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+66)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+66)
	jmp _L9b1076cc_478
_L9b1076cc_477:
	ld r0, (bp+-6)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_479
	ld r0, 0
	jmp _L9b1076cc_480
_L9b1076cc_479:
	ld r0, 1
_L9b1076cc_480:
	cmp r0, 0
	jmpc eq, _L9b1076cc_481
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+70)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+70)
	jmp _L9b1076cc_482
_L9b1076cc_481:
	ld r0, (bp+-6)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_483
	ld r0, 0
	jmp _L9b1076cc_484
_L9b1076cc_483:
	ld r0, 1
_L9b1076cc_484:
	cmp r0, 0
	jmpc eq, _L9b1076cc_485
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+68)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+68)
_L9b1076cc_485:
_L9b1076cc_482:
_L9b1076cc_478:
_L9b1076cc_474:
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (bp+6)
	pop r1
	st r0, (r1+2)
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (_g_tempo_sistema)
	pop r1
	st r0, (r1+72)
	ld r0, (bp+6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_486
	ld r0, 0
	jmp _L9b1076cc_487
_L9b1076cc_486:
	ld r0, 1
_L9b1076cc_487:
	cmp r0, 0
	jmpc eq, _L9b1076cc_488
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+60)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+60)
	ld r0, (bp+4)
	push r0
	call _f_fila_insere
	add sp, 2
	jmp _L9b1076cc_489
_L9b1076cc_488:
	ld r0, (bp+6)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_490
	ld r0, 0
	jmp _L9b1076cc_491
_L9b1076cc_490:
	ld r0, 1
_L9b1076cc_491:
	cmp r0, 0
	jmpc eq, _L9b1076cc_492
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+64)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+64)
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+74)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L9b1076cc_493
	ld r0, 0
	jmp _L9b1076cc_494
_L9b1076cc_493:
	ld r0, 1
_L9b1076cc_494:
	cmp r0, 0
	jmpc eq, _L9b1076cc_495
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+76)
	push r0
	ld r0, (_g_tempo_sistema)
	push r0
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+74)
	ld r1, r0
	pop r0
	sub r0, r1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+76)
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+78)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+78)
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+74)
_L9b1076cc_495:
	jmp _L9b1076cc_496
_L9b1076cc_492:
	ld r0, (bp+6)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_497
	ld r0, 0
	jmp _L9b1076cc_498
_L9b1076cc_497:
	ld r0, 1
_L9b1076cc_498:
	cmp r0, 0
	jmpc eq, _L9b1076cc_499
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+62)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+62)
_L9b1076cc_499:
_L9b1076cc_496:
_L9b1076cc_489:
	ld sp, bp
	pop bp
	ret
_f_so_escolhe_proximo:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, 0
	st r0, (bp+-4)
_L9b1076cc_510:
	ld r0, (bp+-4)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_512
	ld r0, 0
	jmp _L9b1076cc_513
_L9b1076cc_512:
	ld r0, 1
_L9b1076cc_513:
	cmp r0, 0
	jmpc eq, _L9b1076cc_511
	call _f_fila_retira
	st r0, (bp+-2)
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_514
	ld r0, 0
	jmp _L9b1076cc_515
_L9b1076cc_514:
	ld r0, 1
_L9b1076cc_515:
	cmp r0, 0
	jmpc eq, _L9b1076cc_516
	jmp _L9b1076cc_511
_L9b1076cc_516:
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_517
	ld r0, 0
	jmp _L9b1076cc_518
_L9b1076cc_517:
	ld r0, 1
_L9b1076cc_518:
	cmp r0, 0
	jmpc eq, _L9b1076cc_519
	ld r0, (bp+-2)
	ld sp, bp
	pop bp
	ret
_L9b1076cc_519:
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-4)
	jmp _L9b1076cc_510
_L9b1076cc_511:
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_so_salva_quadro:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L9b1076cc_524:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_526
	ld r0, 0
	jmp _L9b1076cc_527
_L9b1076cc_526:
	ld r0, 1
_L9b1076cc_527:
	cmp r0, 0
	jmpc eq, _L9b1076cc_525
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+4)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 10
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+6)
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	pop r1
	st r0, (r1)
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L9b1076cc_524
_L9b1076cc_525:
	ld sp, bp
	pop bp
	ret
_f_so_restaura_quadro:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L9b1076cc_532:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_534
	ld r0, 0
	jmp _L9b1076cc_535
_L9b1076cc_534:
	ld r0, 1
_L9b1076cc_535:
	cmp r0, 0
	jmpc eq, _L9b1076cc_533
	ld r0, (bp+6)
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+4)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 10
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	pop r1
	st r0, (r1)
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L9b1076cc_532
_L9b1076cc_533:
	ld sp, bp
	pop bp
	ret
_f_so_restaura_atual:
	push bp
	ld bp, sp
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L9b1076cc_539
	ld r0, 0
	jmp _L9b1076cc_540
_L9b1076cc_539:
	ld r0, 1
_L9b1076cc_540:
	cmp r0, 0
	jmpc eq, _L9b1076cc_541
	ld r0, (bp+4)
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_restaura_quadro
	add sp, 4
_L9b1076cc_541:
	ld sp, bp
	pop bp
	ret
_f_so_trata_pendencias:
	push bp
	ld bp, sp
	sub sp, 4
	call _f_bios_console_disponivel
	cmp r0, 0
	jmpc eq, _L9b1076cc_560
	ld r0, 0
	st r0, (bp+-2)
_L9b1076cc_561:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_563
	ld r0, 0
	jmp _L9b1076cc_564
_L9b1076cc_563:
	ld r0, 1
_L9b1076cc_564:
	cmp r0, 0
	jmpc eq, _L9b1076cc_562
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_567
	ld r0, 0
	jmp _L9b1076cc_568
_L9b1076cc_567:
	ld r0, 1
_L9b1076cc_568:
	cmp r0, 0
	jmpc eq, _L9b1076cc_566
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_569
	ld r0, 0
	jmp _L9b1076cc_570
_L9b1076cc_569:
	ld r0, 1
_L9b1076cc_570:
	cmp r0, 0
	jmpc eq, _L9b1076cc_566
	ld r0, 1
	jmp _L9b1076cc_565
_L9b1076cc_566:
	ld r0, 0
_L9b1076cc_565:
	cmp r0, 0
	jmpc eq, _L9b1076cc_571
	call _f_bios_console_le
	st r0, (bp+-4)
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 10
	push r0
	ld r0, 0
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+-4)
	pop r1
	st r0, (r1)
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+4)
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	push r1
	ld r0, (_g_tempo_sistema)
	pop r1
	st r0, (r1+74)
	ld r0, 1
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_572
	ld r0, 0
	jmp _L9b1076cc_573
_L9b1076cc_572:
	ld r0, 1
_L9b1076cc_573:
	cmp r0, 0
	jmpc eq, _L9b1076cc_574
	call _f_so_escolhe_proximo
	st r0, (_g_processo_atual)
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L9b1076cc_575
	ld r0, 0
	jmp _L9b1076cc_576
_L9b1076cc_575:
	ld r0, 1
_L9b1076cc_576:
	cmp r0, 0
	jmpc eq, _L9b1076cc_577
	ld r0, 2
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (_g_quantum_config)
	st r0, (_g_quantum_restante)
_L9b1076cc_577:
_L9b1076cc_574:
	jmp _L9b1076cc_562
_L9b1076cc_571:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L9b1076cc_561
_L9b1076cc_562:
_L9b1076cc_560:
	ld sp, bp
	pop bp
	ret
_f_so_tique_relogio:
	push bp
	ld bp, sp
	sub sp, 10
	ld r0, (_g_tempo_sistema)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_tempo_sistema)
	ld r0, _g_metricas+14
	push r0
	ld r0, 10
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_metricas+14
	push r0
	ld r0, 10
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1)
	ld r0, 1
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_609
	ld r0, 0
	jmp _L9b1076cc_610
_L9b1076cc_609:
	ld r0, 1
_L9b1076cc_610:
	cmp r0, 0
	jmpc eq, _L9b1076cc_611
	ld r0, 0
	st r0, (bp+-4)
_L9b1076cc_612:
	ld r0, (bp+-4)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_614
	ld r0, 0
	jmp _L9b1076cc_615
_L9b1076cc_614:
	ld r0, 1
_L9b1076cc_615:
	cmp r0, 0
	jmpc eq, _L9b1076cc_613
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-4)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1)
	cmp r0, 0
	jmpc eq, _L9b1076cc_616
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-4)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-4)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+12)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	shr r0, r1
	pop r1
	st r0, (r1+12)
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-4)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+4)
	st r0, (bp+-6)
	ld r0, (bp+-6)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L9b1076cc_621
	ld r0, 0
	jmp _L9b1076cc_622
_L9b1076cc_621:
	ld r0, 1
_L9b1076cc_622:
	cmp r0, 0
	jmpc eq, _L9b1076cc_620
	ld r0, (bp+-6)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_623
	ld r0, 0
	jmp _L9b1076cc_624
_L9b1076cc_623:
	ld r0, 1
_L9b1076cc_624:
	cmp r0, 0
	jmpc eq, _L9b1076cc_620
	ld r0, 1
	jmp _L9b1076cc_619
_L9b1076cc_620:
	ld r0, 0
_L9b1076cc_619:
	cmp r0, 0
	jmpc eq, _L9b1076cc_618
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L9b1076cc_625
	ld r0, 0
	jmp _L9b1076cc_626
_L9b1076cc_625:
	ld r0, 1
_L9b1076cc_626:
	cmp r0, 0
	jmpc eq, _L9b1076cc_618
	ld r0, 1
	jmp _L9b1076cc_617
_L9b1076cc_618:
	ld r0, 0
_L9b1076cc_617:
	cmp r0, 0
	jmpc eq, _L9b1076cc_627
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-4)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+8)
	cmp r0, 0
	jmpc eq, _L9b1076cc_628
	ld r0, 128
	push r0
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-4)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+6)
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-8)
	jmp _L9b1076cc_629
_L9b1076cc_628:
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-4)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+6)
	st r0, (bp+-8)
_L9b1076cc_629:
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+48)
	push r0
	ld r0, (bp+-8)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	st r0, (bp+-10)
	ld r0, (bp+-10)
	push r0
	ld r0, 8192
	ld r1, r0
	pop r0
	and r0, r1
	cmp r0, 0
	jmpc eq, _L9b1076cc_630
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-4)
	mul r0, 14
	pop r1
	add r1, r0
	push r1
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-4)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+12)
	push r0
	ld r0, 32768
	ld r1, r0
	pop r0
	or r0, r1
	pop r1
	st r0, (r1+12)
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+48)
	push r0
	ld r0, (bp+-8)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+-10)
	push r0
	ld r0, 8192
	xor r0, -1
	ld r1, r0
	pop r0
	and r0, r1
	pop r1
	st r0, (r1)
_L9b1076cc_630:
_L9b1076cc_627:
_L9b1076cc_616:
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-4)
	jmp _L9b1076cc_612
_L9b1076cc_613:
_L9b1076cc_611:
	call _f_so_trata_pendencias
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_631
	ld r0, 0
	jmp _L9b1076cc_632
_L9b1076cc_631:
	ld r0, 1
_L9b1076cc_632:
	cmp r0, 0
	jmpc eq, _L9b1076cc_633
	ld r0, (_g_metricas+4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_metricas+4)
	ld sp, bp
	pop bp
	ret
_L9b1076cc_633:
	ld r0, (_g_quantum_restante)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (_g_quantum_restante)
	ld r0, (_g_quantum_restante)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc le, _L9b1076cc_634
	ld r0, 0
	jmp _L9b1076cc_635
_L9b1076cc_634:
	ld r0, 1
_L9b1076cc_635:
	cmp r0, 0
	jmpc eq, _L9b1076cc_636
	ld r0, (_g_metricas+6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_metricas+6)
	ld r0, _g_tab_processos
	push r0
	ld r0, (_g_processo_atual)
	mul r0, 80
	pop r1
	add r1, r0
	push r1
	ld r0, _g_tab_processos
	push r0
	ld r0, (_g_processo_atual)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+58)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+58)
	ld r0, (bp+4)
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_salva_quadro
	add sp, 4
	ld r0, 1
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_muda_estado
	add sp, 4
	call _f_so_escolhe_proximo
	st r0, (bp+-2)
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_637
	ld r0, 0
	jmp _L9b1076cc_638
_L9b1076cc_637:
	ld r0, 1
_L9b1076cc_638:
	cmp r0, 0
	jmpc eq, _L9b1076cc_639
	ld r0, (_g_processo_atual)
	st r0, (bp+-2)
_L9b1076cc_639:
	ld r0, (bp+-2)
	st r0, (_g_processo_atual)
	ld r0, 2
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (bp+4)
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_restaura_quadro
	add sp, 4
	ld r0, (_g_quantum_config)
	st r0, (_g_quantum_restante)
_L9b1076cc_636:
	ld sp, bp
	pop bp
	ret
_f_so_trata_syscall:
	push bp
	ld bp, sp
	sub sp, 10
	ld r0, _g_metricas+14
	push r0
	ld r0, 7
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_metricas+14
	push r0
	ld r0, 7
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1)
	ld r0, (_g_processo_atual)
	st r0, (bp+-2)
	ld r0, (bp+6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_686
	ld r0, 0
	jmp _L9b1076cc_687
_L9b1076cc_686:
	ld r0, 1
_L9b1076cc_687:
	cmp r0, 0
	jmpc eq, _L9b1076cc_688
	call _f_bios_console_disponivel
	cmp r0, 0
	jmpc eq, _L9b1076cc_689
	call _f_bios_console_le
	st r0, (bp+-6)
	ld r0, (bp+-6)
	ld sp, bp
	pop bp
	ret
_L9b1076cc_689:
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_so_salva_quadro
	add sp, 4
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	push r1
	ld r0, 1
	pop r1
	st r0, (r1+4)
	ld r0, 3
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_so_muda_estado
	add sp, 4
	call _f_so_escolhe_proximo
	st r0, (bp+-4)
	ld r0, (bp+-4)
	st r0, (_g_processo_atual)
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L9b1076cc_690
	ld r0, 0
	jmp _L9b1076cc_691
_L9b1076cc_690:
	ld r0, 1
_L9b1076cc_691:
	cmp r0, 0
	jmpc eq, _L9b1076cc_692
	ld r0, 2
	push r0
	ld r0, (bp+-4)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-4)
	push r0
	call _f_so_restaura_quadro
	add sp, 4
	ld r0, (_g_quantum_config)
	st r0, (_g_quantum_restante)
_L9b1076cc_692:
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_L9b1076cc_688:
	ld r0, (bp+6)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_693
	ld r0, 0
	jmp _L9b1076cc_694
_L9b1076cc_693:
	ld r0, 1
_L9b1076cc_694:
	cmp r0, 0
	jmpc eq, _L9b1076cc_695
	ld r0, (bp+8)
	push r0
	call _f_so_escreve_caractere
	add sp, 2
	ld r0, 0
	ld sp, bp
	pop bp
	ret
_L9b1076cc_695:
	ld r0, (bp+6)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_696
	ld r0, 0
	jmp _L9b1076cc_697
_L9b1076cc_696:
	ld r0, 1
_L9b1076cc_697:
	cmp r0, 0
	jmpc eq, _L9b1076cc_698
	ld r0, (bp+8)
	push r0
	call _f_so_cria_proc_interno
	add sp, 2
	ld sp, bp
	pop bp
	ret
_L9b1076cc_698:
	ld r0, (bp+6)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_699
	ld r0, 0
	jmp _L9b1076cc_700
_L9b1076cc_699:
	ld r0, 1
_L9b1076cc_700:
	cmp r0, 0
	jmpc eq, _L9b1076cc_701
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_so_salva_quadro
	add sp, 4
	ld r0, (bp+8)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_704
	ld r0, 0
	jmp _L9b1076cc_705
_L9b1076cc_704:
	ld r0, 1
_L9b1076cc_705:
	cmp r0, 0
	jmpc ne, _L9b1076cc_703
	ld r0, (bp+8)
	push r0
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_706
	ld r0, 0
	jmp _L9b1076cc_707
_L9b1076cc_706:
	ld r0, 1
_L9b1076cc_707:
	cmp r0, 0
	jmpc ne, _L9b1076cc_703
	ld r0, 0
	jmp _L9b1076cc_702
_L9b1076cc_703:
	ld r0, 1
_L9b1076cc_702:
	cmp r0, 0
	jmpc eq, _L9b1076cc_708
	ld r0, (bp+-2)
	push r0
	call _f_so_mata_proc_interno
	add sp, 2
	jmp _L9b1076cc_709
_L9b1076cc_708:
	ld r0, (bp+8)
	push r0
	call _f_procura_slot_por_pid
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
	jmpc ne, _L9b1076cc_710
	ld r0, 0
	jmp _L9b1076cc_711
_L9b1076cc_710:
	ld r0, 1
_L9b1076cc_711:
	cmp r0, 0
	jmpc eq, _L9b1076cc_712
	ld r0, (bp+-8)
	push r0
	call _f_so_mata_proc_interno
	add sp, 2
	ld r0, 0
	ld sp, bp
	pop bp
	ret
_L9b1076cc_712:
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L9b1076cc_709:
	call _f_so_escolhe_proximo
	st r0, (bp+-4)
	ld r0, (bp+-4)
	st r0, (_g_processo_atual)
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L9b1076cc_713
	ld r0, 0
	jmp _L9b1076cc_714
_L9b1076cc_713:
	ld r0, 1
_L9b1076cc_714:
	cmp r0, 0
	jmpc eq, _L9b1076cc_715
	ld r0, 2
	push r0
	ld r0, (bp+-4)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-4)
	push r0
	call _f_so_restaura_quadro
	add sp, 4
	ld r0, (_g_quantum_config)
	st r0, (_g_quantum_restante)
_L9b1076cc_715:
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_L9b1076cc_701:
	ld r0, (bp+6)
	push r0
	ld r0, 5
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_716
	ld r0, 0
	jmp _L9b1076cc_717
_L9b1076cc_716:
	ld r0, 1
_L9b1076cc_717:
	cmp r0, 0
	jmpc eq, _L9b1076cc_718
	ld r0, (bp+8)
	push r0
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_719
	ld r0, 0
	jmp _L9b1076cc_720
_L9b1076cc_719:
	ld r0, 1
_L9b1076cc_720:
	cmp r0, 0
	jmpc eq, _L9b1076cc_721
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L9b1076cc_721:
	ld r0, (bp+8)
	push r0
	call _f_procura_slot_por_pid
	add sp, 2
	st r0, (bp+-10)
	ld r0, (bp+-10)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_724
	ld r0, 0
	jmp _L9b1076cc_725
_L9b1076cc_724:
	ld r0, 1
_L9b1076cc_725:
	cmp r0, 0
	jmpc ne, _L9b1076cc_723
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-10)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_726
	ld r0, 0
	jmp _L9b1076cc_727
_L9b1076cc_726:
	ld r0, 1
_L9b1076cc_727:
	cmp r0, 0
	jmpc ne, _L9b1076cc_723
	ld r0, 0
	jmp _L9b1076cc_722
_L9b1076cc_723:
	ld r0, 1
_L9b1076cc_722:
	cmp r0, 0
	jmpc eq, _L9b1076cc_728
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L9b1076cc_728:
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_so_salva_quadro
	add sp, 4
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	push r1
	ld r0, 2
	pop r1
	st r0, (r1+4)
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+8)
	pop r1
	st r0, (r1+6)
	ld r0, 3
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_so_muda_estado
	add sp, 4
	call _f_so_escolhe_proximo
	st r0, (bp+-4)
	ld r0, (bp+-4)
	st r0, (_g_processo_atual)
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L9b1076cc_729
	ld r0, 0
	jmp _L9b1076cc_730
_L9b1076cc_729:
	ld r0, 1
_L9b1076cc_730:
	cmp r0, 0
	jmpc eq, _L9b1076cc_731
	ld r0, 2
	push r0
	ld r0, (bp+-4)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-4)
	push r0
	call _f_so_restaura_quadro
	add sp, 4
	ld r0, (_g_quantum_config)
	st r0, (_g_quantum_restante)
_L9b1076cc_731:
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_L9b1076cc_718:
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
	ld sp, bp
	pop bp
	ret
_f_so_inicializa:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, 0
	st r0, (_g_tempo_sistema)
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (_g_processo_atual)
	ld r0, 1
	st r0, (_g_proximo_pid)
	ld r0, 1
	st r0, (_g_escalonador_tipo)
	ld r0, 4
	st r0, (_g_quantum_config)
	ld r0, 4
	st r0, (_g_quantum_restante)
	ld r0, 0
	st r0, (_g_metricas)
	ld r0, 0
	st r0, (_g_metricas+2)
	ld r0, 0
	st r0, (_g_metricas+4)
	ld r0, 0
	st r0, (_g_metricas+6)
	ld r0, 0
	st r0, (_g_metricas+8)
	ld r0, 0
	st r0, (_g_metricas+10)
	ld r0, 0
	st r0, (_g_metricas+12)
	ld r0, 0
	st r0, (bp+-2)
_L9b1076cc_744:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_746
	ld r0, 0
	jmp _L9b1076cc_747
_L9b1076cc_746:
	ld r0, 1
_L9b1076cc_747:
	cmp r0, 0
	jmpc eq, _L9b1076cc_745
	ld r0, _g_metricas+14
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L9b1076cc_744
_L9b1076cc_745:
	ld r0, _g_metricas+14
	push r0
	ld r0, 0
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 1
	pop r1
	st r0, (r1)
	ld r0, 0
	st r0, (bp+-2)
_L9b1076cc_748:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_750
	ld r0, 0
	jmp _L9b1076cc_751
_L9b1076cc_750:
	ld r0, 1
_L9b1076cc_751:
	cmp r0, 0
	jmpc eq, _L9b1076cc_749
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+2)
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L9b1076cc_748
_L9b1076cc_749:
	call _f_fila_inicializa
	call _f_memoria_inicializa
	call _f_disco_inicializa_programas
	ld r0, 0
	push r0
	call _f_so_cria_proc_interno
	add sp, 2
	st r0, (bp+-4)
	ld r0, (bp+-4)
	call _f_so_escolhe_proximo
	st r0, (_g_processo_atual)
	ld r0, 2
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, 0
	st r0, (bp+-2)
_L9b1076cc_752:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_754
	ld r0, 0
	jmp _L9b1076cc_755
_L9b1076cc_754:
	ld r0, 1
_L9b1076cc_755:
	cmp r0, 0
	jmpc eq, _L9b1076cc_753
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_tab_processos
	push r0
	ld r0, (_g_processo_atual)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 10
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	pop r1
	st r0, (r1)
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L9b1076cc_752
_L9b1076cc_753:
	ld sp, bp
	pop bp
	ret
_f_so_print_str:
	push bp
	ld bp, sp
_L9b1076cc_760:
	ld r0, (bp+4)
	ld r1, r0
	ldb r0, (r1)
	and r0, 255
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L9b1076cc_762
	ld r0, 0
	jmp _L9b1076cc_763
_L9b1076cc_762:
	ld r0, 1
_L9b1076cc_763:
	cmp r0, 0
	jmpc eq, _L9b1076cc_761
	ld r0, (bp+4)
	ld r1, r0
	ldb r0, (r1)
	and r0, 255
	push r0
	call _f_so_escreve_caractere
	add sp, 2
	ld r0, (bp+4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+4)
	jmp _L9b1076cc_760
_L9b1076cc_761:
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
	call _f_so_escreve_caractere
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_so_nova_linha:
	push bp
	ld bp, sp
	ld r0, 10
	push r0
	call _f_so_escreve_caractere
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
	jmpc lt, _L9b1076cc_779
	ld r0, 0
	jmp _L9b1076cc_780
_L9b1076cc_779:
	ld r0, 1
_L9b1076cc_780:
	cmp r0, 0
	jmpc eq, _L9b1076cc_781
	ld r0, 1
	st r0, (bp+-12)
	ld r0, (bp+4)
	xor r0, -1
	add r0, 1
	st r0, (bp+4)
_L9b1076cc_781:
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_782
	ld r0, 0
	jmp _L9b1076cc_783
_L9b1076cc_782:
	ld r0, 1
_L9b1076cc_783:
	cmp r0, 0
	jmpc eq, _L9b1076cc_784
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
_L9b1076cc_784:
_L9b1076cc_785:
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L9b1076cc_787
	ld r0, 0
	jmp _L9b1076cc_788
_L9b1076cc_787:
	ld r0, 1
_L9b1076cc_788:
	cmp r0, 0
	jmpc eq, _L9b1076cc_786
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
	jmp _L9b1076cc_785
_L9b1076cc_786:
	ld r0, (bp+-12)
	cmp r0, 0
	jmpc eq, _L9b1076cc_789
	ld r0, 45
	push r0
	call _f_so_escreve_caractere
	add sp, 2
_L9b1076cc_789:
_L9b1076cc_790:
	ld r0, (bp+-10)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L9b1076cc_792
	ld r0, 0
	jmp _L9b1076cc_793
_L9b1076cc_792:
	ld r0, 1
_L9b1076cc_793:
	cmp r0, 0
	jmpc eq, _L9b1076cc_791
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
	call _f_so_escreve_caractere
	add sp, 2
	jmp _L9b1076cc_790
_L9b1076cc_791:
	ld sp, bp
	pop bp
	ret
_f_k_print_campo:
	push bp
	ld bp, sp
	sub sp, 6
	ld r0, 0
	st r0, (bp+-4)
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_809
	ld r0, 0
	jmp _L9b1076cc_810
_L9b1076cc_809:
	ld r0, 1
_L9b1076cc_810:
	cmp r0, 0
	jmpc eq, _L9b1076cc_811
	ld r0, 1
	st r0, (bp+-4)
	jmp _L9b1076cc_812
_L9b1076cc_811:
	ld r0, (bp+4)
	st r0, (bp+-2)
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_813
	ld r0, 0
	jmp _L9b1076cc_814
_L9b1076cc_813:
	ld r0, 1
_L9b1076cc_814:
	cmp r0, 0
	jmpc eq, _L9b1076cc_815
	ld r0, 1
	st r0, (bp+-4)
	ld r0, (bp+-2)
	xor r0, -1
	add r0, 1
	st r0, (bp+-2)
_L9b1076cc_815:
_L9b1076cc_816:
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L9b1076cc_818
	ld r0, 0
	jmp _L9b1076cc_819
_L9b1076cc_818:
	ld r0, 1
_L9b1076cc_819:
	cmp r0, 0
	jmpc eq, _L9b1076cc_817
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-4)
	ld r0, (bp+-2)
	push r0
	ld r0, 10
	ld r1, r0
	pop r0
	div r0, r1
	st r0, (bp+-2)
	jmp _L9b1076cc_816
_L9b1076cc_817:
_L9b1076cc_812:
	ld r0, (bp+6)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-6)
_L9b1076cc_820:
	ld r0, (bp+-6)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L9b1076cc_822
	ld r0, 0
	jmp _L9b1076cc_823
_L9b1076cc_822:
	ld r0, 1
_L9b1076cc_823:
	cmp r0, 0
	jmpc eq, _L9b1076cc_821
	ld r0, 32
	push r0
	call _f_so_escreve_caractere
	add sp, 2
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-6)
	jmp _L9b1076cc_820
_L9b1076cc_821:
	ld r0, (bp+4)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_k_print_str_campo:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, 0
	st r0, (bp+-2)
_L9b1076cc_832:
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-2)
	mul r0, 1
	pop r1
	add r1, r0
	ldb r0, (r1)
	and r0, 255
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L9b1076cc_834
	ld r0, 0
	jmp _L9b1076cc_835
_L9b1076cc_834:
	ld r0, 1
_L9b1076cc_835:
	cmp r0, 0
	jmpc eq, _L9b1076cc_833
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-2)
	mul r0, 1
	pop r1
	add r1, r0
	ldb r0, (r1)
	and r0, 255
	push r0
	call _f_so_escreve_caractere
	add sp, 2
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L9b1076cc_832
_L9b1076cc_833:
	ld r0, (bp+6)
	push r0
	ld r0, (bp+-2)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-4)
_L9b1076cc_836:
	ld r0, (bp+-4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L9b1076cc_838
	ld r0, 0
	jmp _L9b1076cc_839
_L9b1076cc_838:
	ld r0, 1
_L9b1076cc_839:
	cmp r0, 0
	jmpc eq, _L9b1076cc_837
	ld r0, 32
	push r0
	call _f_so_escreve_caractere
	add sp, 2
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-4)
	jmp _L9b1076cc_836
_L9b1076cc_837:
	ld sp, bp
	pop bp
	ret
_f_so_imprime_relatorio:
	push bp
	ld bp, sp
	sub sp, 8
	call _f_so_nova_linha
	ld r0, _str9b1076cc_86
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_87
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_88
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_89
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_872
	ld r0, 0
	jmp _L9b1076cc_873
_L9b1076cc_872:
	ld r0, 1
_L9b1076cc_873:
	cmp r0, 0
	jmpc eq, _L9b1076cc_874
	ld r0, _str9b1076cc_90
	push r0
	call _f_so_puts
	add sp, 2
	jmp _L9b1076cc_875
_L9b1076cc_874:
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_876
	ld r0, 0
	jmp _L9b1076cc_877
_L9b1076cc_876:
	ld r0, 1
_L9b1076cc_877:
	cmp r0, 0
	jmpc eq, _L9b1076cc_878
	ld r0, _str9b1076cc_91
	push r0
	call _f_so_puts
	add sp, 2
	jmp _L9b1076cc_879
_L9b1076cc_878:
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_880
	ld r0, 0
	jmp _L9b1076cc_881
_L9b1076cc_880:
	ld r0, 1
_L9b1076cc_881:
	cmp r0, 0
	jmpc eq, _L9b1076cc_882
	ld r0, _str9b1076cc_92
	push r0
	call _f_so_puts
	add sp, 2
_L9b1076cc_882:
_L9b1076cc_879:
_L9b1076cc_875:
	ld r0, _str9b1076cc_93
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_quantum_config)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _str9b1076cc_94
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_quantum_config)
	push r0
	ld r0, 10000
	push r0
	ld r0, 1000
	ld r1, r0
	pop r0
	div r0, r1
	ld r1, r0
	pop r0
	mul r0, r1
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _str9b1076cc_95
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_96
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 1
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_883
	ld r0, 0
	jmp _L9b1076cc_884
_L9b1076cc_883:
	ld r0, 1
_L9b1076cc_884:
	cmp r0, 0
	jmpc eq, _L9b1076cc_885
	ld r0, _str9b1076cc_97
	push r0
	call _f_so_puts
	add sp, 2
	jmp _L9b1076cc_886
_L9b1076cc_885:
	ld r0, _str9b1076cc_98
	push r0
	call _f_so_puts
	add sp, 2
_L9b1076cc_886:
	ld r0, _str9b1076cc_99
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 1
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L9b1076cc_887
	ld r0, 0
	jmp _L9b1076cc_888
_L9b1076cc_887:
	ld r0, 1
_L9b1076cc_888:
	cmp r0, 0
	jmpc eq, _L9b1076cc_889
	ld r0, _str9b1076cc_100
	push r0
	call _f_so_puts
	add sp, 2
	jmp _L9b1076cc_890
_L9b1076cc_889:
	ld r0, _str9b1076cc_101
	push r0
	call _f_so_puts
	add sp, 2
_L9b1076cc_890:
	ld r0, _str9b1076cc_102
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 8
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _str9b1076cc_103
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_104
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_105
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_106
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_metricas)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str9b1076cc_107
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_metricas+2)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _str9b1076cc_108
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_109
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_metricas+4)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _str9b1076cc_110
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_111
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_metricas+6)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str9b1076cc_112
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_metricas+8)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str9b1076cc_113
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_metricas+10)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str9b1076cc_114
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_metricas+12)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str9b1076cc_115
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_116
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_117
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, _g_metricas+14
	push r0
	ld r0, 0
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str9b1076cc_118
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, _g_metricas+14
	push r0
	ld r0, 1
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str9b1076cc_119
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, _g_metricas+14
	push r0
	ld r0, 5
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str9b1076cc_120
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, _g_metricas+14
	push r0
	ld r0, 7
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str9b1076cc_121
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, _g_metricas+14
	push r0
	ld r0, 8
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str9b1076cc_122
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, _g_metricas+14
	push r0
	ld r0, 10
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str9b1076cc_123
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_124
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_125
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, _str9b1076cc_126
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str9b1076cc_127
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, _str9b1076cc_128
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L9b1076cc_891:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_893
	ld r0, 0
	jmp _L9b1076cc_894
_L9b1076cc_893:
	ld r0, 1
_L9b1076cc_894:
	cmp r0, 0
	jmpc eq, _L9b1076cc_892
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, r1
	st r0, (bp+-4)
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L9b1076cc_895
	ld r0, 0
	jmp _L9b1076cc_896
_L9b1076cc_895:
	ld r0, 1
_L9b1076cc_896:
	cmp r0, 0
	jmpc eq, _L9b1076cc_897
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+56)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+54)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-6)
	ld r0, (bp+-6)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L9b1076cc_898
	ld r0, 0
	jmp _L9b1076cc_899
_L9b1076cc_898:
	ld r0, 1
_L9b1076cc_899:
	cmp r0, 0
	jmpc eq, _L9b1076cc_900
	ld r0, (_g_tempo_sistema)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+54)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-6)
_L9b1076cc_900:
	ld r0, 0
	st r0, (bp+-8)
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+78)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L9b1076cc_901
	ld r0, 0
	jmp _L9b1076cc_902
_L9b1076cc_901:
	ld r0, 1
_L9b1076cc_902:
	cmp r0, 0
	jmpc eq, _L9b1076cc_903
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+76)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+78)
	ld r1, r0
	pop r0
	div r0, r1
	st r0, (bp+-8)
_L9b1076cc_903:
	ld r0, 32
	push r0
	call _f_so_escreve_caractere
	add sp, 2
	ld r0, 2
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, _str9b1076cc_129
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 7
	push r0
	ld r0, _g_tabela_programas
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+42)
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	call _f_k_print_str_campo
	add sp, 4
	ld r0, _str9b1076cc_130
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 7
	push r0
	ld r0, (bp+-6)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, _str9b1076cc_131
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 6
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+58)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, _str9b1076cc_132
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 6
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+52)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, _str9b1076cc_133
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 4
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+60)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, 47
	push r0
	call _f_so_escreve_caractere
	add sp, 2
	ld r0, 6
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+66)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, _str9b1076cc_134
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 3
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+62)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, 47
	push r0
	call _f_so_escreve_caractere
	add sp, 2
	ld r0, 5
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+68)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, _str9b1076cc_135
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 3
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+64)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, 47
	push r0
	call _f_so_escreve_caractere
	add sp, 2
	ld r0, 5
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+70)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, _str9b1076cc_136
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 8
	push r0
	ld r0, (bp+-8)
	push r0
	call _f_k_print_campo
	add sp, 4
	call _f_so_nova_linha
_L9b1076cc_897:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L9b1076cc_891
_L9b1076cc_892:
	ld r0, _str9b1076cc_137
	push r0
	call _f_so_puts
	add sp, 2
	ld sp, bp
	pop bp
	ret

.data
_g_tab_processos:
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
_g_tabelas_paginas:
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
_g_fila_prontos:
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
_g_fila_inicio:
	.db 0
	.db 0
_g_fila_fim:
	.db 0
	.db 0
_g_fila_n:
	.db 0
	.db 0
_g_quadros_pool:
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
_g_contador_ordem_fifo:
	.db 0
	.db 0
_g_tabela_programas:
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
_g_n_programas:
	.db 0
	.db 0
_g_processo_atual:
	.db 0
	.db 0
_g_proximo_pid:
	.db 0
	.db 0
_g_escalonador_tipo:
	.db 0
	.db 0
_g_quantum_config:
	.db 0
	.db 0
_g_quantum_restante:
	.db 0
	.db 0
_g_tempo_sistema:
	.db 0
	.db 0
_g_metricas:
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0

; ----- literais de string -----
_str9b1076cc_0:
	.db 91, 83, 79, 93, 32, 70, 97, 108, 104, 97, 32, 100, 101, 32, 112, 97, 103, 105, 110, 97, 32, 102, 111, 114, 97, 32, 100, 101, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 118, 97, 108, 105, 100, 111, 33, 32, 80, 97, 114, 97, 110, 100, 111, 46, 0
_str9b1076cc_1:
	.db 10, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str9b1076cc_2:
	.db 91, 83, 79, 93, 32, 69, 88, 67, 69, 67, 65, 79, 58, 32, 70, 65, 76, 72, 65, 32, 68, 69, 32, 80, 65, 71, 73, 78, 65, 32, 73, 76, 69, 71, 65, 76, 33, 0
_str9b1076cc_3:
	.db 91, 83, 79, 93, 32, 80, 73, 68, 58, 32, 0
_str9b1076cc_4:
	.db 32, 124, 32, 73, 80, 58, 32, 48, 120, 0
_str9b1076cc_5:
	.db 32, 124, 32, 80, 97, 103, 58, 32, 0
_str9b1076cc_6:
	.db 91, 83, 79, 93, 32, 69, 110, 99, 101, 114, 114, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 46, 46, 46, 0
_str9b1076cc_7:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str9b1076cc_8:
	.db 91, 83, 79, 93, 32, 69, 82, 82, 79, 58, 32, 70, 97, 108, 104, 97, 32, 100, 101, 32, 112, 97, 103, 105, 110, 97, 32, 105, 110, 101, 115, 112, 101, 114, 97, 100, 97, 32, 101, 109, 32, 109, 111, 100, 111, 32, 67, 97, 114, 103, 97, 32, 67, 111, 109, 112, 108, 101, 116, 97, 33, 0
_str9b1076cc_9:
	.db 91, 83, 79, 93, 32, 69, 82, 82, 79, 58, 32, 83, 101, 109, 32, 113, 117, 97, 100, 114, 111, 115, 32, 102, 105, 115, 105, 99, 111, 115, 32, 112, 97, 114, 97, 32, 97, 116, 101, 110, 100, 101, 114, 32, 102, 97, 108, 116, 97, 32, 100, 101, 32, 112, 97, 103, 105, 110, 97, 33, 0
_str9b1076cc_10:
	.db 91, 83, 79, 93, 32, 70, 97, 108, 104, 97, 32, 100, 101, 32, 112, 97, 103, 105, 110, 97, 32, 102, 111, 114, 97, 32, 100, 101, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 118, 97, 108, 105, 100, 111, 33, 32, 80, 97, 114, 97, 110, 100, 111, 46, 0
_str9b1076cc_11:
	.db 10, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str9b1076cc_12:
	.db 91, 83, 79, 93, 32, 69, 88, 67, 69, 67, 65, 79, 58, 32, 70, 65, 76, 72, 65, 32, 68, 69, 32, 80, 65, 71, 73, 78, 65, 32, 73, 76, 69, 71, 65, 76, 33, 0
_str9b1076cc_13:
	.db 91, 83, 79, 93, 32, 80, 73, 68, 58, 32, 0
_str9b1076cc_14:
	.db 32, 124, 32, 73, 80, 58, 32, 48, 120, 0
_str9b1076cc_15:
	.db 32, 124, 32, 80, 97, 103, 58, 32, 0
_str9b1076cc_16:
	.db 91, 83, 79, 93, 32, 69, 110, 99, 101, 114, 114, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 46, 46, 46, 0
_str9b1076cc_17:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str9b1076cc_18:
	.db 91, 83, 79, 93, 32, 69, 82, 82, 79, 58, 32, 70, 97, 108, 104, 97, 32, 100, 101, 32, 112, 97, 103, 105, 110, 97, 32, 105, 110, 101, 115, 112, 101, 114, 97, 100, 97, 32, 101, 109, 32, 109, 111, 100, 111, 32, 67, 97, 114, 103, 97, 32, 67, 111, 109, 112, 108, 101, 116, 97, 33, 0
_str9b1076cc_19:
	.db 91, 83, 79, 93, 32, 69, 82, 82, 79, 58, 32, 83, 101, 109, 32, 113, 117, 97, 100, 114, 111, 115, 32, 102, 105, 115, 105, 99, 111, 115, 32, 112, 97, 114, 97, 32, 97, 116, 101, 110, 100, 101, 114, 32, 102, 97, 108, 116, 97, 32, 100, 101, 32, 112, 97, 103, 105, 110, 97, 33, 0
_str9b1076cc_20:
	.db 10, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str9b1076cc_21:
	.db 91, 83, 79, 93, 32, 86, 73, 79, 76, 65, 67, 65, 79, 32, 68, 69, 32, 80, 82, 79, 84, 69, 67, 65, 79, 32, 40, 73, 78, 84, 32, 49, 41, 33, 0
_str9b1076cc_22:
	.db 91, 83, 79, 93, 32, 80, 73, 68, 58, 32, 0
_str9b1076cc_23:
	.db 32, 116, 101, 110, 116, 111, 117, 32, 101, 115, 99, 114, 105, 116, 97, 32, 101, 109, 32, 99, 111, 100, 105, 103, 111, 33, 0
_str9b1076cc_24:
	.db 91, 83, 79, 93, 32, 73, 80, 58, 32, 48, 120, 0
_str9b1076cc_25:
	.db 91, 83, 79, 93, 32, 84, 101, 114, 109, 105, 110, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 102, 97, 108, 116, 111, 115, 111, 46, 46, 46, 0
_str9b1076cc_26:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str9b1076cc_27:
	.db 10, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str9b1076cc_28:
	.db 91, 83, 79, 93, 32, 86, 73, 79, 76, 65, 67, 65, 79, 32, 68, 69, 32, 80, 82, 79, 84, 69, 67, 65, 79, 32, 40, 73, 78, 84, 32, 49, 41, 33, 0
_str9b1076cc_29:
	.db 91, 83, 79, 93, 32, 80, 73, 68, 58, 32, 0
_str9b1076cc_30:
	.db 32, 116, 101, 110, 116, 111, 117, 32, 101, 115, 99, 114, 105, 116, 97, 32, 101, 109, 32, 99, 111, 100, 105, 103, 111, 33, 0
_str9b1076cc_31:
	.db 91, 83, 79, 93, 32, 73, 80, 58, 32, 48, 120, 0
_str9b1076cc_32:
	.db 91, 83, 79, 93, 32, 84, 101, 114, 109, 105, 110, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 102, 97, 108, 116, 111, 115, 111, 46, 46, 46, 0
_str9b1076cc_33:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str9b1076cc_34:
	.db 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 0
_str9b1076cc_35:
	.db 32, 32, 82, 69, 76, 65, 84, 79, 82, 73, 79, 32, 68, 69, 32, 69, 88, 69, 67, 85, 67, 65, 79, 32, 68, 79, 32, 83, 79, 32, 77, 65, 78, 67, 72, 65, 32, 40, 84, 51, 41, 0
_str9b1076cc_36:
	.db 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 0
_str9b1076cc_37:
	.db 69, 115, 99, 97, 108, 111, 110, 97, 100, 111, 114, 58, 32, 0
_str9b1076cc_38:
	.db 83, 73, 77, 80, 76, 69, 83, 32, 40, 67, 111, 111, 112, 101, 114, 97, 116, 105, 118, 111, 41, 0
_str9b1076cc_39:
	.db 67, 73, 82, 67, 85, 76, 65, 82, 32, 40, 82, 111, 117, 110, 100, 45, 82, 111, 98, 105, 110, 41, 0
_str9b1076cc_40:
	.db 80, 82, 73, 79, 82, 73, 68, 65, 68, 69, 32, 68, 73, 78, 65, 77, 73, 67, 65, 0
_str9b1076cc_41:
	.db 81, 117, 97, 110, 116, 117, 109, 58, 32, 0
_str9b1076cc_42:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 40, 0
_str9b1076cc_43:
	.db 48, 48, 48, 32, 105, 110, 115, 116, 41, 0
_str9b1076cc_44:
	.db 77, 111, 100, 111, 32, 80, 97, 103, 58, 32, 0
_str9b1076cc_45:
	.db 80, 111, 114, 32, 68, 101, 109, 97, 110, 100, 97, 32, 40, 80, 97, 114, 116, 101, 115, 32, 73, 73, 47, 73, 73, 73, 41, 0
_str9b1076cc_46:
	.db 67, 97, 114, 103, 97, 32, 67, 111, 109, 112, 108, 101, 116, 97, 32, 40, 80, 97, 114, 116, 101, 32, 73, 41, 0
_str9b1076cc_47:
	.db 65, 108, 103, 111, 114, 105, 116, 109, 111, 32, 83, 117, 98, 115, 116, 58, 32, 0
_str9b1076cc_48:
	.db 76, 82, 85, 32, 40, 69, 110, 118, 101, 108, 104, 101, 99, 105, 109, 101, 110, 116, 111, 41, 0
_str9b1076cc_49:
	.db 70, 73, 70, 79, 0
_str9b1076cc_50:
	.db 76, 105, 109, 105, 116, 101, 32, 81, 117, 97, 100, 114, 111, 115, 58, 32, 0
_str9b1076cc_51:
	.db 32, 113, 117, 97, 100, 114, 111, 115, 0
_str9b1076cc_52:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str9b1076cc_53:
	.db 77, 69, 84, 82, 73, 67, 65, 83, 32, 71, 69, 82, 65, 73, 83, 32, 68, 79, 32, 83, 73, 83, 84, 69, 77, 65, 58, 0
_str9b1076cc_54:
	.db 32, 32, 84, 111, 116, 97, 108, 32, 112, 114, 111, 99, 32, 99, 114, 105, 97, 100, 111, 115, 58, 32, 0
_str9b1076cc_55:
	.db 32, 32, 84, 101, 109, 112, 111, 32, 116, 111, 116, 97, 108, 32, 101, 120, 101, 99, 58, 32, 32, 32, 0
_str9b1076cc_56:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 100, 101, 32, 114, 101, 108, 111, 103, 105, 111, 0
_str9b1076cc_57:
	.db 32, 32, 84, 101, 109, 112, 111, 32, 111, 99, 105, 111, 115, 111, 58, 32, 32, 32, 32, 32, 32, 32, 0
_str9b1076cc_58:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 100, 101, 32, 114, 101, 108, 111, 103, 105, 111, 0
_str9b1076cc_59:
	.db 32, 32, 84, 111, 116, 97, 108, 32, 112, 114, 101, 101, 109, 112, 99, 111, 101, 115, 58, 32, 32, 32, 0
_str9b1076cc_60:
	.db 32, 32, 70, 97, 108, 116, 97, 115, 32, 100, 101, 32, 80, 97, 103, 105, 110, 97, 58, 32, 32, 32, 0
_str9b1076cc_61:
	.db 32, 32, 83, 117, 98, 115, 116, 105, 116, 117, 105, 99, 111, 101, 115, 58, 32, 32, 32, 32, 32, 32, 0
_str9b1076cc_62:
	.db 32, 32, 69, 115, 99, 114, 105, 116, 97, 115, 32, 68, 105, 115, 99, 111, 58, 32, 32, 32, 32, 32, 0
_str9b1076cc_63:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str9b1076cc_64:
	.db 73, 78, 84, 69, 82, 82, 85, 80, 67, 79, 69, 83, 32, 82, 69, 67, 69, 66, 73, 68, 65, 83, 58, 0
_str9b1076cc_65:
	.db 32, 32, 91, 48, 93, 32, 32, 66, 111, 111, 116, 58, 32, 32, 32, 32, 32, 32, 32, 32, 32, 0
_str9b1076cc_66:
	.db 32, 32, 91, 49, 93, 32, 32, 80, 114, 111, 116, 101, 99, 97, 111, 32, 83, 101, 103, 58, 32, 0
_str9b1076cc_67:
	.db 32, 32, 91, 53, 93, 32, 32, 70, 97, 108, 116, 97, 32, 80, 97, 103, 105, 110, 97, 58, 32, 0
_str9b1076cc_68:
	.db 32, 32, 91, 55, 93, 32, 32, 83, 121, 115, 99, 97, 108, 108, 115, 58, 32, 32, 32, 32, 32, 0
_str9b1076cc_69:
	.db 32, 32, 91, 56, 93, 32, 32, 67, 111, 110, 115, 111, 108, 101, 58, 32, 32, 32, 32, 32, 32, 0
_str9b1076cc_70:
	.db 32, 32, 91, 49, 48, 93, 32, 82, 101, 108, 111, 103, 105, 111, 58, 32, 32, 32, 32, 32, 32, 0
_str9b1076cc_71:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str9b1076cc_72:
	.db 77, 69, 84, 82, 73, 67, 65, 83, 32, 80, 79, 82, 32, 80, 82, 79, 67, 69, 83, 83, 79, 58, 0
_str9b1076cc_73:
	.db 80, 73, 68, 32, 124, 32, 80, 114, 111, 103, 32, 32, 32, 32, 124, 32, 82, 101, 116, 111, 114, 110, 111, 32, 124, 32, 80, 114, 101, 101, 109, 112, 32, 124, 32, 70, 97, 108, 116, 97, 115, 32, 124, 32, 0
_str9b1076cc_74:
	.db 80, 114, 111, 110, 116, 111, 40, 118, 47, 116, 41, 32, 124, 32, 66, 108, 111, 113, 40, 118, 47, 116, 41, 32, 124, 32, 69, 120, 101, 99, 40, 118, 47, 116, 41, 32, 124, 32, 82, 101, 115, 112, 46, 77, 101, 100, 0
_str9b1076cc_75:
	.db 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 0
_str9b1076cc_76:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str9b1076cc_77:
	.db 32, 124, 32, 0
_str9b1076cc_78:
	.db 32, 124, 32, 0
_str9b1076cc_79:
	.db 32, 124, 32, 0
_str9b1076cc_80:
	.db 32, 124, 32, 0
_str9b1076cc_81:
	.db 32, 124, 32, 0
_str9b1076cc_82:
	.db 32, 124, 32, 0
_str9b1076cc_83:
	.db 32, 124, 32, 0
_str9b1076cc_84:
	.db 32, 124, 32, 0
_str9b1076cc_85:
	.db 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 0
_str9b1076cc_86:
	.db 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 0
_str9b1076cc_87:
	.db 32, 32, 82, 69, 76, 65, 84, 79, 82, 73, 79, 32, 68, 69, 32, 69, 88, 69, 67, 85, 67, 65, 79, 32, 68, 79, 32, 83, 79, 32, 77, 65, 78, 67, 72, 65, 32, 40, 84, 51, 41, 0
_str9b1076cc_88:
	.db 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 0
_str9b1076cc_89:
	.db 69, 115, 99, 97, 108, 111, 110, 97, 100, 111, 114, 58, 32, 0
_str9b1076cc_90:
	.db 83, 73, 77, 80, 76, 69, 83, 32, 40, 67, 111, 111, 112, 101, 114, 97, 116, 105, 118, 111, 41, 0
_str9b1076cc_91:
	.db 67, 73, 82, 67, 85, 76, 65, 82, 32, 40, 82, 111, 117, 110, 100, 45, 82, 111, 98, 105, 110, 41, 0
_str9b1076cc_92:
	.db 80, 82, 73, 79, 82, 73, 68, 65, 68, 69, 32, 68, 73, 78, 65, 77, 73, 67, 65, 0
_str9b1076cc_93:
	.db 81, 117, 97, 110, 116, 117, 109, 58, 32, 0
_str9b1076cc_94:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 40, 0
_str9b1076cc_95:
	.db 48, 48, 48, 32, 105, 110, 115, 116, 41, 0
_str9b1076cc_96:
	.db 77, 111, 100, 111, 32, 80, 97, 103, 58, 32, 0
_str9b1076cc_97:
	.db 80, 111, 114, 32, 68, 101, 109, 97, 110, 100, 97, 32, 40, 80, 97, 114, 116, 101, 115, 32, 73, 73, 47, 73, 73, 73, 41, 0
_str9b1076cc_98:
	.db 67, 97, 114, 103, 97, 32, 67, 111, 109, 112, 108, 101, 116, 97, 32, 40, 80, 97, 114, 116, 101, 32, 73, 41, 0
_str9b1076cc_99:
	.db 65, 108, 103, 111, 114, 105, 116, 109, 111, 32, 83, 117, 98, 115, 116, 58, 32, 0
_str9b1076cc_100:
	.db 76, 82, 85, 32, 40, 69, 110, 118, 101, 108, 104, 101, 99, 105, 109, 101, 110, 116, 111, 41, 0
_str9b1076cc_101:
	.db 70, 73, 70, 79, 0
_str9b1076cc_102:
	.db 76, 105, 109, 105, 116, 101, 32, 81, 117, 97, 100, 114, 111, 115, 58, 32, 0
_str9b1076cc_103:
	.db 32, 113, 117, 97, 100, 114, 111, 115, 0
_str9b1076cc_104:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str9b1076cc_105:
	.db 77, 69, 84, 82, 73, 67, 65, 83, 32, 71, 69, 82, 65, 73, 83, 32, 68, 79, 32, 83, 73, 83, 84, 69, 77, 65, 58, 0
_str9b1076cc_106:
	.db 32, 32, 84, 111, 116, 97, 108, 32, 112, 114, 111, 99, 32, 99, 114, 105, 97, 100, 111, 115, 58, 32, 0
_str9b1076cc_107:
	.db 32, 32, 84, 101, 109, 112, 111, 32, 116, 111, 116, 97, 108, 32, 101, 120, 101, 99, 58, 32, 32, 32, 0
_str9b1076cc_108:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 100, 101, 32, 114, 101, 108, 111, 103, 105, 111, 0
_str9b1076cc_109:
	.db 32, 32, 84, 101, 109, 112, 111, 32, 111, 99, 105, 111, 115, 111, 58, 32, 32, 32, 32, 32, 32, 32, 0
_str9b1076cc_110:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 100, 101, 32, 114, 101, 108, 111, 103, 105, 111, 0
_str9b1076cc_111:
	.db 32, 32, 84, 111, 116, 97, 108, 32, 112, 114, 101, 101, 109, 112, 99, 111, 101, 115, 58, 32, 32, 32, 0
_str9b1076cc_112:
	.db 32, 32, 70, 97, 108, 116, 97, 115, 32, 100, 101, 32, 80, 97, 103, 105, 110, 97, 58, 32, 32, 32, 0
_str9b1076cc_113:
	.db 32, 32, 83, 117, 98, 115, 116, 105, 116, 117, 105, 99, 111, 101, 115, 58, 32, 32, 32, 32, 32, 32, 0
_str9b1076cc_114:
	.db 32, 32, 69, 115, 99, 114, 105, 116, 97, 115, 32, 68, 105, 115, 99, 111, 58, 32, 32, 32, 32, 32, 0
_str9b1076cc_115:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str9b1076cc_116:
	.db 73, 78, 84, 69, 82, 82, 85, 80, 67, 79, 69, 83, 32, 82, 69, 67, 69, 66, 73, 68, 65, 83, 58, 0
_str9b1076cc_117:
	.db 32, 32, 91, 48, 93, 32, 32, 66, 111, 111, 116, 58, 32, 32, 32, 32, 32, 32, 32, 32, 32, 0
_str9b1076cc_118:
	.db 32, 32, 91, 49, 93, 32, 32, 80, 114, 111, 116, 101, 99, 97, 111, 32, 83, 101, 103, 58, 32, 0
_str9b1076cc_119:
	.db 32, 32, 91, 53, 93, 32, 32, 70, 97, 108, 116, 97, 32, 80, 97, 103, 105, 110, 97, 58, 32, 0
_str9b1076cc_120:
	.db 32, 32, 91, 55, 93, 32, 32, 83, 121, 115, 99, 97, 108, 108, 115, 58, 32, 32, 32, 32, 32, 0
_str9b1076cc_121:
	.db 32, 32, 91, 56, 93, 32, 32, 67, 111, 110, 115, 111, 108, 101, 58, 32, 32, 32, 32, 32, 32, 0
_str9b1076cc_122:
	.db 32, 32, 91, 49, 48, 93, 32, 82, 101, 108, 111, 103, 105, 111, 58, 32, 32, 32, 32, 32, 32, 0
_str9b1076cc_123:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str9b1076cc_124:
	.db 77, 69, 84, 82, 73, 67, 65, 83, 32, 80, 79, 82, 32, 80, 82, 79, 67, 69, 83, 83, 79, 58, 0
_str9b1076cc_125:
	.db 80, 73, 68, 32, 124, 32, 80, 114, 111, 103, 32, 32, 32, 32, 124, 32, 82, 101, 116, 111, 114, 110, 111, 32, 124, 32, 80, 114, 101, 101, 109, 112, 32, 124, 32, 70, 97, 108, 116, 97, 115, 32, 124, 32, 0
_str9b1076cc_126:
	.db 80, 114, 111, 110, 116, 111, 40, 118, 47, 116, 41, 32, 124, 32, 66, 108, 111, 113, 40, 118, 47, 116, 41, 32, 124, 32, 69, 120, 101, 99, 40, 118, 47, 116, 41, 32, 124, 32, 82, 101, 115, 112, 46, 77, 101, 100, 0
_str9b1076cc_127:
	.db 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 0
_str9b1076cc_128:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str9b1076cc_129:
	.db 32, 124, 32, 0
_str9b1076cc_130:
	.db 32, 124, 32, 0
_str9b1076cc_131:
	.db 32, 124, 32, 0
_str9b1076cc_132:
	.db 32, 124, 32, 0
_str9b1076cc_133:
	.db 32, 124, 32, 0
_str9b1076cc_134:
	.db 32, 124, 32, 0
_str9b1076cc_135:
	.db 32, 124, 32, 0
_str9b1076cc_136:
	.db 32, 124, 32, 0
_str9b1076cc_137:
	.db 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 0
