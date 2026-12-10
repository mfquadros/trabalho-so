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
	jmpc ge, _L64c1f67d_6
	ld r0, 0
	jmp _L64c1f67d_7
_L64c1f67d_6:
	ld r0, 1
_L64c1f67d_7:
	cmp r0, 0
	jmpc eq, _L64c1f67d_8
	ld sp, bp
	pop bp
	ret
_L64c1f67d_8:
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
	jmpc ge, _L64c1f67d_9
	ld r0, 0
	jmp _L64c1f67d_10
_L64c1f67d_9:
	ld r0, 1
_L64c1f67d_10:
	cmp r0, 0
	jmpc eq, _L64c1f67d_11
	ld r0, 0
	st r0, (_g_fila_fim)
_L64c1f67d_11:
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
	jmpc eq, _L64c1f67d_18
	ld r0, 0
	jmp _L64c1f67d_19
_L64c1f67d_18:
	ld r0, 1
_L64c1f67d_19:
	cmp r0, 0
	jmpc eq, _L64c1f67d_20
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L64c1f67d_20:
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
	jmpc ge, _L64c1f67d_21
	ld r0, 0
	jmp _L64c1f67d_22
_L64c1f67d_21:
	ld r0, 1
_L64c1f67d_22:
	cmp r0, 0
	jmpc eq, _L64c1f67d_23
	ld r0, 0
	st r0, (_g_fila_inicio)
_L64c1f67d_23:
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
	ld r0, 7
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
	ld r0, _g_tabela_programas
	push r0
	ld r0, 6
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 6
	pop r1
	st r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 6
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 42
	pop r1
	st r0, (r1+2)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 6
	mul r0, 22
	pop r1
	add r1, r0
	push r1
	ld r0, 1
	pop r1
	st r0, (r1+4)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 6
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
	ld r0, 115
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 6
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
	ld r0, 101
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 6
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
	ld r0, 103
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 6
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
	ld r0, 102
	pop r1
	stb r0, (r1)
	ld r0, _g_tabela_programas
	push r0
	ld r0, 6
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
_L64c1f67d_28:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_30
	ld r0, 0
	jmp _L64c1f67d_31
_L64c1f67d_30:
	ld r0, 1
_L64c1f67d_31:
	cmp r0, 0
	jmpc eq, _L64c1f67d_29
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
	jmp _L64c1f67d_28
_L64c1f67d_29:
	ld sp, bp
	pop bp
	ret
_f_procura_slot_por_pid:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L64c1f67d_43:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_45
	ld r0, 0
	jmp _L64c1f67d_46
_L64c1f67d_45:
	ld r0, 1
_L64c1f67d_46:
	cmp r0, 0
	jmpc eq, _L64c1f67d_44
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
	jmpc ne, _L64c1f67d_49
	ld r0, 0
	jmp _L64c1f67d_50
_L64c1f67d_49:
	ld r0, 1
_L64c1f67d_50:
	cmp r0, 0
	jmpc eq, _L64c1f67d_48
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
	jmpc eq, _L64c1f67d_51
	ld r0, 0
	jmp _L64c1f67d_52
_L64c1f67d_51:
	ld r0, 1
_L64c1f67d_52:
	cmp r0, 0
	jmpc eq, _L64c1f67d_48
	ld r0, 1
	jmp _L64c1f67d_47
_L64c1f67d_48:
	ld r0, 0
_L64c1f67d_47:
	cmp r0, 0
	jmpc eq, _L64c1f67d_53
	ld r0, (bp+-2)
	ld sp, bp
	pop bp
	ret
_L64c1f67d_53:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L64c1f67d_43
_L64c1f67d_44:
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
	jmpc eq, _L64c1f67d_90
	ld r0, 0
	jmp _L64c1f67d_91
_L64c1f67d_90:
	ld r0, 1
_L64c1f67d_91:
	cmp r0, 0
	jmpc eq, _L64c1f67d_92
	ld r0, 0
	st r0, (bp+-2)
_L64c1f67d_93:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_95
	ld r0, 0
	jmp _L64c1f67d_96
_L64c1f67d_95:
	ld r0, 1
_L64c1f67d_96:
	cmp r0, 0
	jmpc eq, _L64c1f67d_94
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1)
	cmp r0, 0
	jmpc eq, _L64c1f67d_98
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
	jmpc eq, _L64c1f67d_99
	ld r0, 0
	jmp _L64c1f67d_100
_L64c1f67d_99:
	ld r0, 1
_L64c1f67d_100:
	cmp r0, 0
	jmpc eq, _L64c1f67d_98
	ld r0, 1
	jmp _L64c1f67d_97
_L64c1f67d_98:
	ld r0, 0
_L64c1f67d_97:
	cmp r0, 0
	jmpc eq, _L64c1f67d_101
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_104
	ld r0, 0
	jmp _L64c1f67d_105
_L64c1f67d_104:
	ld r0, 1
_L64c1f67d_105:
	cmp r0, 0
	jmpc ne, _L64c1f67d_103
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
	jmpc lt, _L64c1f67d_106
	ld r0, 0
	jmp _L64c1f67d_107
_L64c1f67d_106:
	ld r0, 1
_L64c1f67d_107:
	cmp r0, 0
	jmpc ne, _L64c1f67d_103
	ld r0, 0
	jmp _L64c1f67d_102
_L64c1f67d_103:
	ld r0, 1
_L64c1f67d_102:
	cmp r0, 0
	jmpc eq, _L64c1f67d_108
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
_L64c1f67d_108:
_L64c1f67d_101:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L64c1f67d_93
_L64c1f67d_94:
	jmp _L64c1f67d_109
_L64c1f67d_92:
	ld r0, 0
	st r0, (bp+-2)
_L64c1f67d_110:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_112
	ld r0, 0
	jmp _L64c1f67d_113
_L64c1f67d_112:
	ld r0, 1
_L64c1f67d_113:
	cmp r0, 0
	jmpc eq, _L64c1f67d_111
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1)
	cmp r0, 0
	jmpc eq, _L64c1f67d_115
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
	jmpc eq, _L64c1f67d_116
	ld r0, 0
	jmp _L64c1f67d_117
_L64c1f67d_116:
	ld r0, 1
_L64c1f67d_117:
	cmp r0, 0
	jmpc eq, _L64c1f67d_115
	ld r0, 1
	jmp _L64c1f67d_114
_L64c1f67d_115:
	ld r0, 0
_L64c1f67d_114:
	cmp r0, 0
	jmpc eq, _L64c1f67d_118
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_121
	ld r0, 0
	jmp _L64c1f67d_122
_L64c1f67d_121:
	ld r0, 1
_L64c1f67d_122:
	cmp r0, 0
	jmpc ne, _L64c1f67d_120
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
	jmpc lt, _L64c1f67d_123
	ld r0, 0
	jmp _L64c1f67d_124
_L64c1f67d_123:
	ld r0, 1
_L64c1f67d_124:
	cmp r0, 0
	jmpc ne, _L64c1f67d_120
	ld r0, 0
	jmp _L64c1f67d_119
_L64c1f67d_120:
	ld r0, 1
_L64c1f67d_119:
	cmp r0, 0
	jmpc eq, _L64c1f67d_125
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
_L64c1f67d_125:
_L64c1f67d_118:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L64c1f67d_110
_L64c1f67d_111:
_L64c1f67d_109:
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
_L64c1f67d_155:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_157
	ld r0, 0
	jmp _L64c1f67d_158
_L64c1f67d_157:
	ld r0, 1
_L64c1f67d_158:
	cmp r0, 0
	jmpc eq, _L64c1f67d_156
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
	jmpc eq, _L64c1f67d_159
	ld r0, 0
	jmp _L64c1f67d_160
_L64c1f67d_159:
	ld r0, 1
_L64c1f67d_160:
	cmp r0, 0
	jmpc eq, _L64c1f67d_161
	ld r0, (bp+-2)
	st r0, (bp+-4)
	jmp _L64c1f67d_156
_L64c1f67d_161:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L64c1f67d_155
_L64c1f67d_156:
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_162
	ld r0, 0
	jmp _L64c1f67d_163
_L64c1f67d_162:
	ld r0, 1
_L64c1f67d_163:
	cmp r0, 0
	jmpc eq, _L64c1f67d_164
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
	jmpc eq, _L64c1f67d_165
	ld r0, 0
	jmp _L64c1f67d_166
_L64c1f67d_165:
	ld r0, 1
_L64c1f67d_166:
	cmp r0, 0
	jmpc eq, _L64c1f67d_167
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L64c1f67d_167:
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
	jmpc ge, _L64c1f67d_172
	ld r0, 0
	jmp _L64c1f67d_173
_L64c1f67d_172:
	ld r0, 1
_L64c1f67d_173:
	cmp r0, 0
	jmpc eq, _L64c1f67d_171
	ld r0, (bp+-12)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_174
	ld r0, 0
	jmp _L64c1f67d_175
_L64c1f67d_174:
	ld r0, 1
_L64c1f67d_175:
	cmp r0, 0
	jmpc eq, _L64c1f67d_171
	ld r0, 1
	jmp _L64c1f67d_170
_L64c1f67d_171:
	ld r0, 0
_L64c1f67d_170:
	cmp r0, 0
	jmpc eq, _L64c1f67d_169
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
	jmpc eq, _L64c1f67d_176
	ld r0, 0
	jmp _L64c1f67d_177
_L64c1f67d_176:
	ld r0, 1
_L64c1f67d_177:
	cmp r0, 0
	jmpc eq, _L64c1f67d_169
	ld r0, 1
	jmp _L64c1f67d_168
_L64c1f67d_169:
	ld r0, 0
_L64c1f67d_168:
	cmp r0, 0
	jmpc eq, _L64c1f67d_178
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-6)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+8)
	cmp r0, 0
	jmpc eq, _L64c1f67d_179
	ld r0, 128
	push r0
	ld r0, (bp+-10)
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-14)
	jmp _L64c1f67d_180
_L64c1f67d_179:
	ld r0, (bp+-10)
	st r0, (bp+-14)
_L64c1f67d_180:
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
	jmpc eq, _L64c1f67d_181
	ld r0, 0
	jmp _L64c1f67d_182
_L64c1f67d_181:
	ld r0, 1
_L64c1f67d_182:
	cmp r0, 0
	jmpc eq, _L64c1f67d_183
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
	ld r0, (bp+-12)
	push r0
	ld r0, 4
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
_L64c1f67d_183:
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
_L64c1f67d_178:
	ld r0, (_g_metricas+10)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_metricas+10)
_L64c1f67d_164:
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
	ld r0, 16384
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
_L64c1f67d_193:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_195
	ld r0, 0
	jmp _L64c1f67d_196
_L64c1f67d_195:
	ld r0, 1
_L64c1f67d_196:
	cmp r0, 0
	jmpc eq, _L64c1f67d_194
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-2)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1)
	cmp r0, 0
	jmpc eq, _L64c1f67d_198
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
	jmpc eq, _L64c1f67d_199
	ld r0, 0
	jmp _L64c1f67d_200
_L64c1f67d_199:
	ld r0, 1
_L64c1f67d_200:
	cmp r0, 0
	jmpc eq, _L64c1f67d_198
	ld r0, 1
	jmp _L64c1f67d_197
_L64c1f67d_198:
	ld r0, 0
_L64c1f67d_197:
	cmp r0, 0
	jmpc eq, _L64c1f67d_201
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
_L64c1f67d_201:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L64c1f67d_193
_L64c1f67d_194:
	ld sp, bp
	pop bp
	ret
_f_so_cria_proc_interno:
	push bp
	ld bp, sp
	sub sp, 18
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_274
	ld r0, 0
	jmp _L64c1f67d_275
_L64c1f67d_274:
	ld r0, 1
_L64c1f67d_275:
	cmp r0, 0
	jmpc ne, _L64c1f67d_273
	ld r0, (bp+4)
	push r0
	ld r0, (_g_n_programas)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L64c1f67d_276
	ld r0, 0
	jmp _L64c1f67d_277
_L64c1f67d_276:
	ld r0, 1
_L64c1f67d_277:
	cmp r0, 0
	jmpc ne, _L64c1f67d_273
	ld r0, 0
	jmp _L64c1f67d_272
_L64c1f67d_273:
	ld r0, 1
_L64c1f67d_272:
	cmp r0, 0
	jmpc eq, _L64c1f67d_278
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L64c1f67d_278:
	ld r0, _g_tabela_programas
	push r0
	ld r0, (bp+4)
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	st r0, (bp+-18)
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (bp+-2)
	ld r0, 0
	st r0, (bp+-4)
_L64c1f67d_279:
	ld r0, (bp+-4)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_281
	ld r0, 0
	jmp _L64c1f67d_282
_L64c1f67d_281:
	ld r0, 1
_L64c1f67d_282:
	cmp r0, 0
	jmpc eq, _L64c1f67d_280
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
	jmpc eq, _L64c1f67d_283
	ld r0, 0
	jmp _L64c1f67d_284
_L64c1f67d_283:
	ld r0, 1
_L64c1f67d_284:
	cmp r0, 0
	jmpc eq, _L64c1f67d_285
	ld r0, (bp+-4)
	st r0, (bp+-2)
	jmp _L64c1f67d_280
_L64c1f67d_285:
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-4)
	jmp _L64c1f67d_279
_L64c1f67d_280:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_286
	ld r0, 0
	jmp _L64c1f67d_287
_L64c1f67d_286:
	ld r0, 1
_L64c1f67d_287:
	cmp r0, 0
	jmpc eq, _L64c1f67d_288
	ld r0, 0
	st r0, (bp+-4)
_L64c1f67d_289:
	ld r0, (bp+-4)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_291
	ld r0, 0
	jmp _L64c1f67d_292
_L64c1f67d_291:
	ld r0, 1
_L64c1f67d_292:
	cmp r0, 0
	jmpc eq, _L64c1f67d_290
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
	jmpc eq, _L64c1f67d_293
	ld r0, 0
	jmp _L64c1f67d_294
_L64c1f67d_293:
	ld r0, 1
_L64c1f67d_294:
	cmp r0, 0
	jmpc eq, _L64c1f67d_295
	ld r0, (bp+-4)
	st r0, (bp+-2)
	jmp _L64c1f67d_290
_L64c1f67d_295:
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-4)
	jmp _L64c1f67d_289
_L64c1f67d_290:
_L64c1f67d_288:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_296
	ld r0, 0
	jmp _L64c1f67d_297
_L64c1f67d_296:
	ld r0, 1
_L64c1f67d_297:
	cmp r0, 0
	jmpc eq, _L64c1f67d_298
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L64c1f67d_298:
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, r1
	st r0, (bp+-16)
	ld r0, (_g_proximo_pid)
	st r0, (bp+-6)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, (bp+-6)
	pop r1
	st r0, (r1)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+4)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+6)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, 500
	pop r1
	st r0, (r1+8)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, (bp+4)
	pop r1
	st r0, (r1+42)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, (bp+-18)
	ld r1, r0
	ld r0, (r1+4)
	pop r1
	st r0, (r1+44)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, 1
	pop r1
	st r0, (r1+46)
	ld r0, (bp+-16)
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
_L64c1f67d_299:
	ld r0, (bp+-4)
	push r0
	ld r0, 256
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_301
	ld r0, 0
	jmp _L64c1f67d_302
_L64c1f67d_301:
	ld r0, 1
_L64c1f67d_302:
	cmp r0, 0
	jmpc eq, _L64c1f67d_300
	ld r0, (bp+-16)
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
	jmp _L64c1f67d_299
_L64c1f67d_300:
	ld r0, 1
	push r0
	ld r0, 0
	push r0
	ld r0, (bp+-2)
	push r0
	ld r0, (bp+-6)
	push r0
	call _f_quadro_aloca
	add sp, 8
	st r0, (bp+-8)
	ld r0, (bp+-8)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_303
	ld r0, 0
	jmp _L64c1f67d_304
_L64c1f67d_303:
	ld r0, 1
_L64c1f67d_304:
	cmp r0, 0
	jmpc eq, _L64c1f67d_305
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+2)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L64c1f67d_305:
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, (bp+-8)
	pop r1
	st r0, (r1+50)
	ld r0, (bp+-16)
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
	jmpc eq, _L64c1f67d_306
	ld r0, 0
	jmp _L64c1f67d_307
_L64c1f67d_306:
	ld r0, 1
_L64c1f67d_307:
	cmp r0, 0
	jmpc eq, _L64c1f67d_308
	ld r0, (bp+-16)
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
_L64c1f67d_308:
	ld r0, 1
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_311
	ld r0, 0
	jmp _L64c1f67d_312
_L64c1f67d_311:
	ld r0, 1
_L64c1f67d_312:
	cmp r0, 0
	jmpc ne, _L64c1f67d_310
	ld r0, (bp+4)
	push r0
	ld r0, 5
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_313
	ld r0, 0
	jmp _L64c1f67d_314
_L64c1f67d_313:
	ld r0, 1
_L64c1f67d_314:
	cmp r0, 0
	jmpc ne, _L64c1f67d_310
	ld r0, 0
	jmp _L64c1f67d_309
_L64c1f67d_310:
	ld r0, 1
_L64c1f67d_309:
	cmp r0, 0
	jmpc eq, _L64c1f67d_315
	ld r0, 0
	st r0, (bp+-4)
_L64c1f67d_316:
	ld r0, (bp+-4)
	push r0
	ld r0, (bp+-16)
	ld r1, r0
	ld r0, (r1+44)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_318
	ld r0, 0
	jmp _L64c1f67d_319
_L64c1f67d_318:
	ld r0, 1
_L64c1f67d_319:
	cmp r0, 0
	jmpc eq, _L64c1f67d_317
	ld r0, 0
	push r0
	ld r0, (bp+-4)
	push r0
	ld r0, (bp+-2)
	push r0
	ld r0, (bp+-6)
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
	jmpc eq, _L64c1f67d_320
	ld r0, 0
	jmp _L64c1f67d_321
_L64c1f67d_320:
	ld r0, 1
_L64c1f67d_321:
	cmp r0, 0
	jmpc eq, _L64c1f67d_322
	ld r0, (bp+-6)
	push r0
	call _f_quadro_libera_todos
	add sp, 2
	ld r0, 0
	st r0, (bp+-4)
_L64c1f67d_323:
	ld r0, (bp+-4)
	push r0
	ld r0, 256
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_325
	ld r0, 0
	jmp _L64c1f67d_326
_L64c1f67d_325:
	ld r0, 1
_L64c1f67d_326:
	cmp r0, 0
	jmpc eq, _L64c1f67d_324
	ld r0, (bp+-16)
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
	jmp _L64c1f67d_323
_L64c1f67d_324:
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+2)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L64c1f67d_322:
	ld r0, (bp+-18)
	ld r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-12)
	ld r0, (bp+-10)
	push r0
	ld r0, 512
	ld r1, r0
	pop r0
	mul r0, r1
	st r0, (bp+-14)
	ld r0, (bp+-14)
	push r0
	ld r0, (bp+-12)
	push r0
	call _f_so_disco_le_bloco
	add sp, 4
	ld r0, (bp+-16)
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
	ld r0, (bp+4)
	push r0
	ld r0, 5
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_329
	ld r0, 0
	jmp _L64c1f67d_330
_L64c1f67d_329:
	ld r0, 1
_L64c1f67d_330:
	cmp r0, 0
	jmpc eq, _L64c1f67d_328
	ld r0, (bp+-4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_331
	ld r0, 0
	jmp _L64c1f67d_332
_L64c1f67d_331:
	ld r0, 1
_L64c1f67d_332:
	cmp r0, 0
	jmpc eq, _L64c1f67d_328
	ld r0, 1
	jmp _L64c1f67d_327
_L64c1f67d_328:
	ld r0, 0
_L64c1f67d_327:
	cmp r0, 0
	jmpc eq, _L64c1f67d_333
	ld r0, (bp+-16)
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
_L64c1f67d_333:
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-4)
	jmp _L64c1f67d_316
_L64c1f67d_317:
_L64c1f67d_315:
	ld r0, (_g_proximo_pid)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_proximo_pid)
	ld r0, 0
	st r0, (bp+-4)
_L64c1f67d_334:
	ld r0, (bp+-4)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_336
	ld r0, 0
	jmp _L64c1f67d_337
_L64c1f67d_336:
	ld r0, 1
_L64c1f67d_337:
	cmp r0, 0
	jmpc eq, _L64c1f67d_335
	ld r0, (bp+-16)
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
	jmp _L64c1f67d_334
_L64c1f67d_335:
	ld r0, (bp+4)
	push r0
	ld r0, 5
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_338
	ld r0, 0
	jmp _L64c1f67d_339
_L64c1f67d_338:
	ld r0, 1
_L64c1f67d_339:
	cmp r0, 0
	jmpc eq, _L64c1f67d_340
	ld r0, (bp+-16)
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
	jmp _L64c1f67d_341
_L64c1f67d_340:
	ld r0, (bp+-16)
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
_L64c1f67d_341:
	ld r0, (bp+-16)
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
	ld r0, (bp+-16)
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
	ld r0, (bp+-16)
	ld r1, r0
	ld r0, r1
	add r0, 10
	push r0
	ld r0, 12
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+-16)
	ld r1, r0
	ld r0, (r1+48)
	pop r1
	st r0, (r1)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+52)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, (_g_tempo_sistema)
	pop r1
	st r0, (r1+54)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+56)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+58)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+60)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+62)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+64)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+66)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+68)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+70)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, (_g_tempo_sistema)
	pop r1
	st r0, (r1+72)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+74)
	ld r0, (bp+-16)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+76)
	ld r0, (bp+-16)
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
	ld r0, (bp+-16)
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
_L64c1f67d_364:
	ld r0, (bp+-6)
	push r0
	ld r0, 256
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_366
	ld r0, 0
	jmp _L64c1f67d_367
_L64c1f67d_366:
	ld r0, 1
_L64c1f67d_367:
	cmp r0, 0
	jmpc eq, _L64c1f67d_365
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
	jmp _L64c1f67d_364
_L64c1f67d_365:
	ld r0, 0
	st r0, (bp+-6)
_L64c1f67d_368:
	ld r0, (bp+-6)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_370
	ld r0, 0
	jmp _L64c1f67d_371
_L64c1f67d_370:
	ld r0, 1
_L64c1f67d_371:
	cmp r0, 0
	jmpc eq, _L64c1f67d_369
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
	jmpc eq, _L64c1f67d_376
	ld r0, 0
	jmp _L64c1f67d_377
_L64c1f67d_376:
	ld r0, 1
_L64c1f67d_377:
	cmp r0, 0
	jmpc eq, _L64c1f67d_375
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
	jmpc eq, _L64c1f67d_378
	ld r0, 0
	jmp _L64c1f67d_379
_L64c1f67d_378:
	ld r0, 1
_L64c1f67d_379:
	cmp r0, 0
	jmpc eq, _L64c1f67d_375
	ld r0, 1
	jmp _L64c1f67d_374
_L64c1f67d_375:
	ld r0, 0
_L64c1f67d_374:
	cmp r0, 0
	jmpc eq, _L64c1f67d_373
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
	jmpc eq, _L64c1f67d_380
	ld r0, 0
	jmp _L64c1f67d_381
_L64c1f67d_380:
	ld r0, 1
_L64c1f67d_381:
	cmp r0, 0
	jmpc eq, _L64c1f67d_373
	ld r0, 1
	jmp _L64c1f67d_372
_L64c1f67d_373:
	ld r0, 0
_L64c1f67d_372:
	cmp r0, 0
	jmpc eq, _L64c1f67d_382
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
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 80
	pop r1
	add r1, r0
	push r1
	ld r0, (_g_tempo_sistema)
	pop r1
	st r0, (r1+74)
	ld r0, 1
	push r0
	ld r0, (bp+-6)
	push r0
	call _f_so_muda_estado
	add sp, 4
_L64c1f67d_382:
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-6)
	jmp _L64c1f67d_368
_L64c1f67d_369:
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_383
	ld r0, 0
	jmp _L64c1f67d_384
_L64c1f67d_383:
	ld r0, 1
_L64c1f67d_384:
	cmp r0, 0
	jmpc eq, _L64c1f67d_385
	ld r0, (_g_tempo_sistema)
	st r0, (_g_metricas+2)
	call _f_so_imprime_relatorio
	call _f_so_halt
_L64c1f67d_385:
	ld sp, bp
	pop bp
	ret
_f_so_trata_pagina_ausente:
	push bp
	ld bp, sp
	sub sp, 14
	ld r0, _g_metricas+16
	push r0
	ld r0, 5
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_metricas+16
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
	jmpc lt, _L64c1f67d_419
	ld r0, 0
	jmp _L64c1f67d_420
_L64c1f67d_419:
	ld r0, 1
_L64c1f67d_420:
	cmp r0, 0
	jmpc ne, _L64c1f67d_418
	ld r0, (bp+-6)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L64c1f67d_421
	ld r0, 0
	jmp _L64c1f67d_422
_L64c1f67d_421:
	ld r0, 1
_L64c1f67d_422:
	cmp r0, 0
	jmpc ne, _L64c1f67d_418
	ld r0, 0
	jmp _L64c1f67d_417
_L64c1f67d_418:
	ld r0, 1
_L64c1f67d_417:
	cmp r0, 0
	jmpc eq, _L64c1f67d_423
	ld r0, _str64c1f67d_16
	push r0
	call _f_so_puts
	add sp, 2
	call _f_so_halt
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_L64c1f67d_423:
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
	jmpc ge, _L64c1f67d_424
	ld r0, 0
	jmp _L64c1f67d_425
_L64c1f67d_424:
	ld r0, 1
_L64c1f67d_425:
	cmp r0, 0
	jmpc eq, _L64c1f67d_426
	ld r0, (_g_metricas+14)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_metricas+14)
	ld r0, _str64c1f67d_17
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_18
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_19
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _str64c1f67d_20
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+6)
	push r0
	call _f_so_print_hex
	add sp, 2
	ld r0, _str64c1f67d_21
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+-8)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str64c1f67d_22
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_23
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
	jmpc ne, _L64c1f67d_427
	ld r0, 0
	jmp _L64c1f67d_428
_L64c1f67d_427:
	ld r0, 1
_L64c1f67d_428:
	cmp r0, 0
	jmpc eq, _L64c1f67d_429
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
_L64c1f67d_429:
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_L64c1f67d_426:
	ld r0, 1
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_430
	ld r0, 0
	jmp _L64c1f67d_431
_L64c1f67d_430:
	ld r0, 1
_L64c1f67d_431:
	cmp r0, 0
	jmpc eq, _L64c1f67d_432
	ld r0, _str64c1f67d_24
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
	jmpc ne, _L64c1f67d_433
	ld r0, 0
	jmp _L64c1f67d_434
_L64c1f67d_433:
	ld r0, 1
_L64c1f67d_434:
	cmp r0, 0
	jmpc eq, _L64c1f67d_435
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
_L64c1f67d_435:
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_L64c1f67d_432:
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+48)
	push r0
	ld r0, (bp+-8)
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 49152
	ld r1, r0
	pop r0
	and r0, r1
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L64c1f67d_436
	ld r0, 0
	jmp _L64c1f67d_437
_L64c1f67d_436:
	ld r0, 1
_L64c1f67d_437:
	cmp r0, 0
	jmpc eq, _L64c1f67d_438
	ld r0, (_g_metricas+14)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_metricas+14)
	ld r0, _str64c1f67d_25
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_26
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_27
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _str64c1f67d_28
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+6)
	push r0
	call _f_so_print_hex
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str64c1f67d_29
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_30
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
	jmpc ne, _L64c1f67d_439
	ld r0, 0
	jmp _L64c1f67d_440
_L64c1f67d_439:
	ld r0, 1
_L64c1f67d_440:
	cmp r0, 0
	jmpc eq, _L64c1f67d_441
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
_L64c1f67d_441:
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_L64c1f67d_438:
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
	jmpc eq, _L64c1f67d_442
	ld r0, 0
	jmp _L64c1f67d_443
_L64c1f67d_442:
	ld r0, 1
_L64c1f67d_443:
	cmp r0, 0
	jmpc eq, _L64c1f67d_444
	ld r0, _str64c1f67d_31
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
	jmpc ne, _L64c1f67d_445
	ld r0, 0
	jmp _L64c1f67d_446
_L64c1f67d_445:
	ld r0, 1
_L64c1f67d_446:
	cmp r0, 0
	jmpc eq, _L64c1f67d_447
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
_L64c1f67d_447:
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_L64c1f67d_444:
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
	ld r0, _g_metricas+16
	push r0
	ld r0, 1
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_metricas+16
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
	jmpc ge, _L64c1f67d_460
	ld r0, 0
	jmp _L64c1f67d_461
_L64c1f67d_460:
	ld r0, 1
_L64c1f67d_461:
	cmp r0, 0
	jmpc eq, _L64c1f67d_459
	ld r0, (bp+-4)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_462
	ld r0, 0
	jmp _L64c1f67d_463
_L64c1f67d_462:
	ld r0, 1
_L64c1f67d_463:
	cmp r0, 0
	jmpc eq, _L64c1f67d_459
	ld r0, 1
	jmp _L64c1f67d_458
_L64c1f67d_459:
	ld r0, 0
_L64c1f67d_458:
	cmp r0, 0
	jmpc eq, _L64c1f67d_464
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-4)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, r1
	st r0, (bp+-2)
	ld r0, _str64c1f67d_39
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_40
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_41
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _str64c1f67d_42
	push r0
	call _f_so_print_str
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str64c1f67d_43
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (bp+6)
	push r0
	call _f_so_print_hex
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str64c1f67d_44
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_45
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
	jmpc ne, _L64c1f67d_465
	ld r0, 0
	jmp _L64c1f67d_466
_L64c1f67d_465:
	ld r0, 1
_L64c1f67d_466:
	cmp r0, 0
	jmpc eq, _L64c1f67d_467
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
_L64c1f67d_467:
_L64c1f67d_464:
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
	jmpc gt, _L64c1f67d_499
	ld r0, 0
	jmp _L64c1f67d_500
_L64c1f67d_499:
	ld r0, 1
_L64c1f67d_500:
	cmp r0, 0
	jmpc eq, _L64c1f67d_501
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_502
	ld r0, 0
	jmp _L64c1f67d_503
_L64c1f67d_502:
	ld r0, 1
_L64c1f67d_503:
	cmp r0, 0
	jmpc eq, _L64c1f67d_504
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
	jmp _L64c1f67d_505
_L64c1f67d_504:
	ld r0, (bp+-6)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_506
	ld r0, 0
	jmp _L64c1f67d_507
_L64c1f67d_506:
	ld r0, 1
_L64c1f67d_507:
	cmp r0, 0
	jmpc eq, _L64c1f67d_508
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
	jmp _L64c1f67d_509
_L64c1f67d_508:
	ld r0, (bp+-6)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_510
	ld r0, 0
	jmp _L64c1f67d_511
_L64c1f67d_510:
	ld r0, 1
_L64c1f67d_511:
	cmp r0, 0
	jmpc eq, _L64c1f67d_512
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
_L64c1f67d_512:
_L64c1f67d_509:
_L64c1f67d_505:
_L64c1f67d_501:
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
	jmpc eq, _L64c1f67d_513
	ld r0, 0
	jmp _L64c1f67d_514
_L64c1f67d_513:
	ld r0, 1
_L64c1f67d_514:
	cmp r0, 0
	jmpc eq, _L64c1f67d_515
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
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_516
	ld r0, 0
	jmp _L64c1f67d_517
_L64c1f67d_516:
	ld r0, 1
_L64c1f67d_517:
	cmp r0, 0
	jmpc eq, _L64c1f67d_518
	ld r0, (bp+4)
	push r0
	call _f_fila_insere
	add sp, 2
_L64c1f67d_518:
	jmp _L64c1f67d_519
_L64c1f67d_515:
	ld r0, (bp+6)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_520
	ld r0, 0
	jmp _L64c1f67d_521
_L64c1f67d_520:
	ld r0, 1
_L64c1f67d_521:
	cmp r0, 0
	jmpc eq, _L64c1f67d_522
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
	jmpc gt, _L64c1f67d_523
	ld r0, 0
	jmp _L64c1f67d_524
_L64c1f67d_523:
	ld r0, 1
_L64c1f67d_524:
	cmp r0, 0
	jmpc eq, _L64c1f67d_525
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
_L64c1f67d_525:
	jmp _L64c1f67d_526
_L64c1f67d_522:
	ld r0, (bp+6)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_527
	ld r0, 0
	jmp _L64c1f67d_528
_L64c1f67d_527:
	ld r0, 1
_L64c1f67d_528:
	cmp r0, 0
	jmpc eq, _L64c1f67d_529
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
_L64c1f67d_529:
_L64c1f67d_526:
_L64c1f67d_519:
	ld sp, bp
	pop bp
	ret
_f_so_escolhe_proximo:
	push bp
	ld bp, sp
	sub sp, 14
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_584
	ld r0, 0
	jmp _L64c1f67d_585
_L64c1f67d_584:
	ld r0, 1
_L64c1f67d_585:
	cmp r0, 0
	jmpc eq, _L64c1f67d_586
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L64c1f67d_587
	ld r0, 0
	jmp _L64c1f67d_588
_L64c1f67d_587:
	ld r0, 1
_L64c1f67d_588:
	cmp r0, 0
	jmpc eq, _L64c1f67d_589
	ld r0, _g_tab_processos
	push r0
	ld r0, (_g_processo_atual)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_590
	ld r0, 0
	jmp _L64c1f67d_591
_L64c1f67d_590:
	ld r0, 1
_L64c1f67d_591:
	cmp r0, 0
	jmpc eq, _L64c1f67d_592
	ld r0, (_g_processo_atual)
	ld sp, bp
	pop bp
	ret
_L64c1f67d_592:
_L64c1f67d_589:
	ld r0, 0
	st r0, (bp+-2)
_L64c1f67d_593:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_595
	ld r0, 0
	jmp _L64c1f67d_596
_L64c1f67d_595:
	ld r0, 1
_L64c1f67d_596:
	cmp r0, 0
	jmpc eq, _L64c1f67d_594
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
	jmpc eq, _L64c1f67d_597
	ld r0, 0
	jmp _L64c1f67d_598
_L64c1f67d_597:
	ld r0, 1
_L64c1f67d_598:
	cmp r0, 0
	jmpc eq, _L64c1f67d_599
	ld r0, (bp+-2)
	ld sp, bp
	pop bp
	ret
_L64c1f67d_599:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L64c1f67d_593
_L64c1f67d_594:
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
	jmp _L64c1f67d_600
_L64c1f67d_586:
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_601
	ld r0, 0
	jmp _L64c1f67d_602
_L64c1f67d_601:
	ld r0, 1
_L64c1f67d_602:
	cmp r0, 0
	jmpc eq, _L64c1f67d_603
	ld r0, 0
	st r0, (bp+-6)
_L64c1f67d_604:
	ld r0, (bp+-6)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_606
	ld r0, 0
	jmp _L64c1f67d_607
_L64c1f67d_606:
	ld r0, 1
_L64c1f67d_607:
	cmp r0, 0
	jmpc eq, _L64c1f67d_605
	call _f_fila_retira
	st r0, (bp+-4)
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_608
	ld r0, 0
	jmp _L64c1f67d_609
_L64c1f67d_608:
	ld r0, 1
_L64c1f67d_609:
	cmp r0, 0
	jmpc eq, _L64c1f67d_610
	jmp _L64c1f67d_605
_L64c1f67d_610:
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-4)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_611
	ld r0, 0
	jmp _L64c1f67d_612
_L64c1f67d_611:
	ld r0, 1
_L64c1f67d_612:
	cmp r0, 0
	jmpc eq, _L64c1f67d_613
	ld r0, (bp+-4)
	ld sp, bp
	pop bp
	ret
_L64c1f67d_613:
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-6)
	jmp _L64c1f67d_604
_L64c1f67d_605:
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
	jmp _L64c1f67d_614
_L64c1f67d_603:
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_615
	ld r0, 0
	jmp _L64c1f67d_616
_L64c1f67d_615:
	ld r0, 1
_L64c1f67d_616:
	cmp r0, 0
	jmpc eq, _L64c1f67d_617
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (bp+-8)
	ld r0, 32767
	st r0, (bp+-10)
	ld r0, 0
	st r0, (bp+-12)
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-14)
	ld r0, (bp+-14)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L64c1f67d_620
	ld r0, 0
	jmp _L64c1f67d_621
_L64c1f67d_620:
	ld r0, 1
_L64c1f67d_621:
	cmp r0, 0
	jmpc ne, _L64c1f67d_619
	ld r0, (bp+-14)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_622
	ld r0, 0
	jmp _L64c1f67d_623
_L64c1f67d_622:
	ld r0, 1
_L64c1f67d_623:
	cmp r0, 0
	jmpc ne, _L64c1f67d_619
	ld r0, 0
	jmp _L64c1f67d_618
_L64c1f67d_619:
	ld r0, 1
_L64c1f67d_618:
	cmp r0, 0
	jmpc eq, _L64c1f67d_624
	ld r0, 0
	st r0, (bp+-14)
_L64c1f67d_624:
_L64c1f67d_625:
	ld r0, (bp+-12)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_627
	ld r0, 0
	jmp _L64c1f67d_628
_L64c1f67d_627:
	ld r0, 1
_L64c1f67d_628:
	cmp r0, 0
	jmpc eq, _L64c1f67d_626
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-14)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_629
	ld r0, 0
	jmp _L64c1f67d_630
_L64c1f67d_629:
	ld r0, 1
_L64c1f67d_630:
	cmp r0, 0
	jmpc eq, _L64c1f67d_631
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-14)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+8)
	push r0
	ld r0, (bp+-10)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_632
	ld r0, 0
	jmp _L64c1f67d_633
_L64c1f67d_632:
	ld r0, 1
_L64c1f67d_633:
	cmp r0, 0
	jmpc eq, _L64c1f67d_634
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-14)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+8)
	st r0, (bp+-10)
	ld r0, (bp+-14)
	st r0, (bp+-8)
_L64c1f67d_634:
_L64c1f67d_631:
	ld r0, (bp+-14)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-14)
	ld r0, (bp+-14)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L64c1f67d_635
	ld r0, 0
	jmp _L64c1f67d_636
_L64c1f67d_635:
	ld r0, 1
_L64c1f67d_636:
	cmp r0, 0
	jmpc eq, _L64c1f67d_637
	ld r0, 0
	st r0, (bp+-14)
_L64c1f67d_637:
	ld r0, (bp+-12)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-12)
	jmp _L64c1f67d_625
_L64c1f67d_626:
	ld r0, (bp+-8)
	ld sp, bp
	pop bp
	ret
_L64c1f67d_617:
_L64c1f67d_614:
_L64c1f67d_600:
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
_L64c1f67d_642:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_644
	ld r0, 0
	jmp _L64c1f67d_645
_L64c1f67d_644:
	ld r0, 1
_L64c1f67d_645:
	cmp r0, 0
	jmpc eq, _L64c1f67d_643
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
	jmp _L64c1f67d_642
_L64c1f67d_643:
	ld sp, bp
	pop bp
	ret
_f_so_restaura_quadro:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L64c1f67d_650:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_652
	ld r0, 0
	jmp _L64c1f67d_653
_L64c1f67d_652:
	ld r0, 1
_L64c1f67d_653:
	cmp r0, 0
	jmpc eq, _L64c1f67d_651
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
	jmp _L64c1f67d_650
_L64c1f67d_651:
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
	jmpc ne, _L64c1f67d_657
	ld r0, 0
	jmp _L64c1f67d_658
_L64c1f67d_657:
	ld r0, 1
_L64c1f67d_658:
	cmp r0, 0
	jmpc eq, _L64c1f67d_659
	ld r0, (bp+4)
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_restaura_quadro
	add sp, 4
_L64c1f67d_659:
	ld sp, bp
	pop bp
	ret
_f_so_trata_pendencias:
	push bp
	ld bp, sp
	sub sp, 4
	call _f_bios_console_disponivel
	cmp r0, 0
	jmpc eq, _L64c1f67d_678
	ld r0, 0
	st r0, (bp+-2)
_L64c1f67d_679:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_681
	ld r0, 0
	jmp _L64c1f67d_682
_L64c1f67d_681:
	ld r0, 1
_L64c1f67d_682:
	cmp r0, 0
	jmpc eq, _L64c1f67d_680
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
	jmpc eq, _L64c1f67d_685
	ld r0, 0
	jmp _L64c1f67d_686
_L64c1f67d_685:
	ld r0, 1
_L64c1f67d_686:
	cmp r0, 0
	jmpc eq, _L64c1f67d_684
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
	jmpc eq, _L64c1f67d_687
	ld r0, 0
	jmp _L64c1f67d_688
_L64c1f67d_687:
	ld r0, 1
_L64c1f67d_688:
	cmp r0, 0
	jmpc eq, _L64c1f67d_684
	ld r0, 1
	jmp _L64c1f67d_683
_L64c1f67d_684:
	ld r0, 0
_L64c1f67d_683:
	cmp r0, 0
	jmpc eq, _L64c1f67d_689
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
	jmpc eq, _L64c1f67d_690
	ld r0, 0
	jmp _L64c1f67d_691
_L64c1f67d_690:
	ld r0, 1
_L64c1f67d_691:
	cmp r0, 0
	jmpc eq, _L64c1f67d_692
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
	jmpc ne, _L64c1f67d_693
	ld r0, 0
	jmp _L64c1f67d_694
_L64c1f67d_693:
	ld r0, 1
_L64c1f67d_694:
	cmp r0, 0
	jmpc eq, _L64c1f67d_695
	ld r0, 2
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (_g_quantum_config)
	st r0, (_g_quantum_restante)
_L64c1f67d_695:
_L64c1f67d_692:
	jmp _L64c1f67d_680
_L64c1f67d_689:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L64c1f67d_679
_L64c1f67d_680:
_L64c1f67d_678:
	ld sp, bp
	pop bp
	ret
_f_so_tique_relogio:
	push bp
	ld bp, sp
	sub sp, 14
	ld r0, (_g_tempo_sistema)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_tempo_sistema)
	ld r0, _g_metricas+16
	push r0
	ld r0, 10
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_metricas+16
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
	jmpc eq, _L64c1f67d_736
	ld r0, 0
	jmp _L64c1f67d_737
_L64c1f67d_736:
	ld r0, 1
_L64c1f67d_737:
	cmp r0, 0
	jmpc eq, _L64c1f67d_738
	ld r0, 0
	st r0, (bp+-4)
_L64c1f67d_739:
	ld r0, (bp+-4)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_741
	ld r0, 0
	jmp _L64c1f67d_742
_L64c1f67d_741:
	ld r0, 1
_L64c1f67d_742:
	cmp r0, 0
	jmpc eq, _L64c1f67d_740
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-4)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1)
	cmp r0, 0
	jmpc eq, _L64c1f67d_743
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
	push r0
	ld r0, 16383
	ld r1, r0
	pop r0
	and r0, r1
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
	jmpc ge, _L64c1f67d_748
	ld r0, 0
	jmp _L64c1f67d_749
_L64c1f67d_748:
	ld r0, 1
_L64c1f67d_749:
	cmp r0, 0
	jmpc eq, _L64c1f67d_747
	ld r0, (bp+-6)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_750
	ld r0, 0
	jmp _L64c1f67d_751
_L64c1f67d_750:
	ld r0, 1
_L64c1f67d_751:
	cmp r0, 0
	jmpc eq, _L64c1f67d_747
	ld r0, 1
	jmp _L64c1f67d_746
_L64c1f67d_747:
	ld r0, 0
_L64c1f67d_746:
	cmp r0, 0
	jmpc eq, _L64c1f67d_745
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
	jmpc ne, _L64c1f67d_752
	ld r0, 0
	jmp _L64c1f67d_753
_L64c1f67d_752:
	ld r0, 1
_L64c1f67d_753:
	cmp r0, 0
	jmpc eq, _L64c1f67d_745
	ld r0, 1
	jmp _L64c1f67d_744
_L64c1f67d_745:
	ld r0, 0
_L64c1f67d_744:
	cmp r0, 0
	jmpc eq, _L64c1f67d_754
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-4)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+8)
	cmp r0, 0
	jmpc eq, _L64c1f67d_755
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
	jmp _L64c1f67d_756
_L64c1f67d_755:
	ld r0, _g_quadros_pool
	push r0
	ld r0, (bp+-4)
	mul r0, 14
	pop r1
	add r1, r0
	ld r0, (r1+6)
	st r0, (bp+-8)
_L64c1f67d_756:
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
	jmpc eq, _L64c1f67d_757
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
	ld r0, 16384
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
_L64c1f67d_757:
_L64c1f67d_754:
_L64c1f67d_743:
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-4)
	jmp _L64c1f67d_739
_L64c1f67d_740:
_L64c1f67d_738:
	call _f_so_trata_pendencias
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_758
	ld r0, 0
	jmp _L64c1f67d_759
_L64c1f67d_758:
	ld r0, 1
_L64c1f67d_759:
	cmp r0, 0
	jmpc eq, _L64c1f67d_760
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
_L64c1f67d_760:
	ld r0, (_g_quantum_restante)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (_g_quantum_restante)
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_761
	ld r0, 0
	jmp _L64c1f67d_762
_L64c1f67d_761:
	ld r0, 1
_L64c1f67d_762:
	cmp r0, 0
	jmpc eq, _L64c1f67d_763
	ld sp, bp
	pop bp
	ret
_L64c1f67d_763:
	ld r0, (_g_quantum_restante)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc le, _L64c1f67d_764
	ld r0, 0
	jmp _L64c1f67d_765
_L64c1f67d_764:
	ld r0, 1
_L64c1f67d_765:
	cmp r0, 0
	jmpc eq, _L64c1f67d_766
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_767
	ld r0, 0
	jmp _L64c1f67d_768
_L64c1f67d_767:
	ld r0, 1
_L64c1f67d_768:
	cmp r0, 0
	jmpc eq, _L64c1f67d_769
	ld r0, (_g_quantum_config)
	push r0
	ld r0, (_g_quantum_restante)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-12)
	ld r0, (bp+-12)
	push r0
	ld r0, (_g_quantum_config)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L64c1f67d_770
	ld r0, 0
	jmp _L64c1f67d_771
_L64c1f67d_770:
	ld r0, 1
_L64c1f67d_771:
	cmp r0, 0
	jmpc eq, _L64c1f67d_772
	ld r0, (_g_quantum_config)
	st r0, (bp+-12)
_L64c1f67d_772:
	ld r0, (bp+-12)
	push r0
	ld r0, 1000
	ld r1, r0
	pop r0
	mul r0, r1
	push r0
	ld r0, (_g_quantum_config)
	ld r1, r0
	pop r0
	div r0, r1
	st r0, (bp+-14)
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
	ld r0, (r1+8)
	push r0
	ld r0, (bp+-14)
	ld r1, r0
	pop r0
	add r0, r1
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	div r0, r1
	pop r1
	st r0, (r1+8)
_L64c1f67d_769:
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
	jmpc eq, _L64c1f67d_773
	ld r0, 0
	jmp _L64c1f67d_774
_L64c1f67d_773:
	ld r0, 1
_L64c1f67d_774:
	cmp r0, 0
	jmpc eq, _L64c1f67d_775
	ld r0, (_g_processo_atual)
	st r0, (bp+-2)
_L64c1f67d_775:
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
_L64c1f67d_766:
	ld sp, bp
	pop bp
	ret
_f_so_trata_syscall:
	push bp
	ld bp, sp
	sub sp, 14
	ld r0, _g_metricas+16
	push r0
	ld r0, 7
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_metricas+16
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
	jmpc eq, _L64c1f67d_834
	ld r0, 0
	jmp _L64c1f67d_835
_L64c1f67d_834:
	ld r0, 1
_L64c1f67d_835:
	cmp r0, 0
	jmpc eq, _L64c1f67d_836
	call _f_bios_console_disponivel
	cmp r0, 0
	jmpc eq, _L64c1f67d_837
	call _f_bios_console_le
	st r0, (bp+-6)
	ld r0, (bp+-6)
	ld sp, bp
	pop bp
	ret
_L64c1f67d_837:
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
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_838
	ld r0, 0
	jmp _L64c1f67d_839
_L64c1f67d_838:
	ld r0, 1
_L64c1f67d_839:
	cmp r0, 0
	jmpc eq, _L64c1f67d_840
	ld r0, (_g_quantum_config)
	push r0
	ld r0, (_g_quantum_restante)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-8)
	ld r0, (bp+-8)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_841
	ld r0, 0
	jmp _L64c1f67d_842
_L64c1f67d_841:
	ld r0, 1
_L64c1f67d_842:
	cmp r0, 0
	jmpc eq, _L64c1f67d_843
	ld r0, 0
	st r0, (bp+-8)
_L64c1f67d_843:
	ld r0, (bp+-8)
	push r0
	ld r0, 1000
	ld r1, r0
	pop r0
	mul r0, r1
	push r0
	ld r0, (_g_quantum_config)
	ld r1, r0
	pop r0
	div r0, r1
	st r0, (bp+-10)
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	push r1
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+8)
	push r0
	ld r0, (bp+-10)
	ld r1, r0
	pop r0
	add r0, r1
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	div r0, r1
	pop r1
	st r0, (r1+8)
_L64c1f67d_840:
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
	jmpc ne, _L64c1f67d_844
	ld r0, 0
	jmp _L64c1f67d_845
_L64c1f67d_844:
	ld r0, 1
_L64c1f67d_845:
	cmp r0, 0
	jmpc eq, _L64c1f67d_846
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
_L64c1f67d_846:
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_L64c1f67d_836:
	ld r0, (bp+6)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_847
	ld r0, 0
	jmp _L64c1f67d_848
_L64c1f67d_847:
	ld r0, 1
_L64c1f67d_848:
	cmp r0, 0
	jmpc eq, _L64c1f67d_849
	ld r0, (bp+8)
	push r0
	call _f_so_escreve_caractere
	add sp, 2
	ld r0, 0
	ld sp, bp
	pop bp
	ret
_L64c1f67d_849:
	ld r0, (bp+6)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_850
	ld r0, 0
	jmp _L64c1f67d_851
_L64c1f67d_850:
	ld r0, 1
_L64c1f67d_851:
	cmp r0, 0
	jmpc eq, _L64c1f67d_852
	ld r0, (bp+8)
	push r0
	call _f_so_cria_proc_interno
	add sp, 2
	ld sp, bp
	pop bp
	ret
_L64c1f67d_852:
	ld r0, (bp+6)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_853
	ld r0, 0
	jmp _L64c1f67d_854
_L64c1f67d_853:
	ld r0, 1
_L64c1f67d_854:
	cmp r0, 0
	jmpc eq, _L64c1f67d_855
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
	jmpc eq, _L64c1f67d_858
	ld r0, 0
	jmp _L64c1f67d_859
_L64c1f67d_858:
	ld r0, 1
_L64c1f67d_859:
	cmp r0, 0
	jmpc ne, _L64c1f67d_857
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
	jmpc eq, _L64c1f67d_860
	ld r0, 0
	jmp _L64c1f67d_861
_L64c1f67d_860:
	ld r0, 1
_L64c1f67d_861:
	cmp r0, 0
	jmpc ne, _L64c1f67d_857
	ld r0, 0
	jmp _L64c1f67d_856
_L64c1f67d_857:
	ld r0, 1
_L64c1f67d_856:
	cmp r0, 0
	jmpc eq, _L64c1f67d_862
	ld r0, (bp+-2)
	push r0
	call _f_so_mata_proc_interno
	add sp, 2
	jmp _L64c1f67d_863
_L64c1f67d_862:
	ld r0, (bp+8)
	push r0
	call _f_procura_slot_por_pid
	add sp, 2
	st r0, (bp+-12)
	ld r0, (bp+-12)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L64c1f67d_864
	ld r0, 0
	jmp _L64c1f67d_865
_L64c1f67d_864:
	ld r0, 1
_L64c1f67d_865:
	cmp r0, 0
	jmpc eq, _L64c1f67d_866
	ld r0, (bp+-12)
	push r0
	call _f_so_mata_proc_interno
	add sp, 2
	ld r0, 0
	ld sp, bp
	pop bp
	ret
_L64c1f67d_866:
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L64c1f67d_863:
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
	jmpc ne, _L64c1f67d_867
	ld r0, 0
	jmp _L64c1f67d_868
_L64c1f67d_867:
	ld r0, 1
_L64c1f67d_868:
	cmp r0, 0
	jmpc eq, _L64c1f67d_869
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
_L64c1f67d_869:
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_L64c1f67d_855:
	ld r0, (bp+6)
	push r0
	ld r0, 5
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_870
	ld r0, 0
	jmp _L64c1f67d_871
_L64c1f67d_870:
	ld r0, 1
_L64c1f67d_871:
	cmp r0, 0
	jmpc eq, _L64c1f67d_872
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
	jmpc eq, _L64c1f67d_873
	ld r0, 0
	jmp _L64c1f67d_874
_L64c1f67d_873:
	ld r0, 1
_L64c1f67d_874:
	cmp r0, 0
	jmpc eq, _L64c1f67d_875
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L64c1f67d_875:
	ld r0, (bp+8)
	push r0
	call _f_procura_slot_por_pid
	add sp, 2
	st r0, (bp+-14)
	ld r0, (bp+-14)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_878
	ld r0, 0
	jmp _L64c1f67d_879
_L64c1f67d_878:
	ld r0, 1
_L64c1f67d_879:
	cmp r0, 0
	jmpc ne, _L64c1f67d_877
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-14)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_880
	ld r0, 0
	jmp _L64c1f67d_881
_L64c1f67d_880:
	ld r0, 1
_L64c1f67d_881:
	cmp r0, 0
	jmpc ne, _L64c1f67d_877
	ld r0, 0
	jmp _L64c1f67d_876
_L64c1f67d_877:
	ld r0, 1
_L64c1f67d_876:
	cmp r0, 0
	jmpc eq, _L64c1f67d_882
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L64c1f67d_882:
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
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_883
	ld r0, 0
	jmp _L64c1f67d_884
_L64c1f67d_883:
	ld r0, 1
_L64c1f67d_884:
	cmp r0, 0
	jmpc eq, _L64c1f67d_885
	ld r0, (_g_quantum_config)
	push r0
	ld r0, (_g_quantum_restante)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-8)
	ld r0, (bp+-8)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_886
	ld r0, 0
	jmp _L64c1f67d_887
_L64c1f67d_886:
	ld r0, 1
_L64c1f67d_887:
	cmp r0, 0
	jmpc eq, _L64c1f67d_888
	ld r0, 0
	st r0, (bp+-8)
_L64c1f67d_888:
	ld r0, (bp+-8)
	push r0
	ld r0, 1000
	ld r1, r0
	pop r0
	mul r0, r1
	push r0
	ld r0, (_g_quantum_config)
	ld r1, r0
	pop r0
	div r0, r1
	st r0, (bp+-10)
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	push r1
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+8)
	push r0
	ld r0, (bp+-10)
	ld r1, r0
	pop r0
	add r0, r1
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	div r0, r1
	pop r1
	st r0, (r1+8)
_L64c1f67d_885:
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
	jmpc ne, _L64c1f67d_889
	ld r0, 0
	jmp _L64c1f67d_890
_L64c1f67d_889:
	ld r0, 1
_L64c1f67d_890:
	cmp r0, 0
	jmpc eq, _L64c1f67d_891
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
_L64c1f67d_891:
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_L64c1f67d_872:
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
	st r0, (_g_metricas+14)
	ld r0, 0
	st r0, (bp+-2)
_L64c1f67d_905:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_907
	ld r0, 0
	jmp _L64c1f67d_908
_L64c1f67d_907:
	ld r0, 1
_L64c1f67d_908:
	cmp r0, 0
	jmpc eq, _L64c1f67d_906
	ld r0, _g_metricas+16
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
	jmp _L64c1f67d_905
_L64c1f67d_906:
	ld r0, _g_metricas+16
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
_L64c1f67d_909:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_911
	ld r0, 0
	jmp _L64c1f67d_912
_L64c1f67d_911:
	ld r0, 1
_L64c1f67d_912:
	cmp r0, 0
	jmpc eq, _L64c1f67d_910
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
	jmp _L64c1f67d_909
_L64c1f67d_910:
	call _f_fila_inicializa
	call _f_memoria_inicializa
	call _f_disco_inicializa_programas
	ld r0, 0
	push r0
	call _f_so_cria_proc_interno
	add sp, 2
	st r0, (bp+-4)
	ld r0, (bp+-4)
	ld r0, 0
	cmp r0, 0
	jmpc eq, _L64c1f67d_913
	ld r0, 6
	push r0
	call _f_so_cria_proc_interno
	add sp, 2
_L64c1f67d_913:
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
_L64c1f67d_914:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_916
	ld r0, 0
	jmp _L64c1f67d_917
_L64c1f67d_916:
	ld r0, 1
_L64c1f67d_917:
	cmp r0, 0
	jmpc eq, _L64c1f67d_915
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
	jmp _L64c1f67d_914
_L64c1f67d_915:
	ld sp, bp
	pop bp
	ret
_f_so_print_str:
	push bp
	ld bp, sp
_L64c1f67d_922:
	ld r0, (bp+4)
	ld r1, r0
	ldb r0, (r1)
	and r0, 255
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L64c1f67d_924
	ld r0, 0
	jmp _L64c1f67d_925
_L64c1f67d_924:
	ld r0, 1
_L64c1f67d_925:
	cmp r0, 0
	jmpc eq, _L64c1f67d_923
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
	jmp _L64c1f67d_922
_L64c1f67d_923:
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
	jmpc lt, _L64c1f67d_941
	ld r0, 0
	jmp _L64c1f67d_942
_L64c1f67d_941:
	ld r0, 1
_L64c1f67d_942:
	cmp r0, 0
	jmpc eq, _L64c1f67d_943
	ld r0, 1
	st r0, (bp+-12)
	ld r0, (bp+4)
	xor r0, -1
	add r0, 1
	st r0, (bp+4)
_L64c1f67d_943:
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_944
	ld r0, 0
	jmp _L64c1f67d_945
_L64c1f67d_944:
	ld r0, 1
_L64c1f67d_945:
	cmp r0, 0
	jmpc eq, _L64c1f67d_946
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
_L64c1f67d_946:
_L64c1f67d_947:
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L64c1f67d_949
	ld r0, 0
	jmp _L64c1f67d_950
_L64c1f67d_949:
	ld r0, 1
_L64c1f67d_950:
	cmp r0, 0
	jmpc eq, _L64c1f67d_948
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
	jmp _L64c1f67d_947
_L64c1f67d_948:
	ld r0, (bp+-12)
	cmp r0, 0
	jmpc eq, _L64c1f67d_951
	ld r0, 45
	push r0
	call _f_so_escreve_caractere
	add sp, 2
_L64c1f67d_951:
_L64c1f67d_952:
	ld r0, (bp+-10)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L64c1f67d_954
	ld r0, 0
	jmp _L64c1f67d_955
_L64c1f67d_954:
	ld r0, 1
_L64c1f67d_955:
	cmp r0, 0
	jmpc eq, _L64c1f67d_953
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
	jmp _L64c1f67d_952
_L64c1f67d_953:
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
	jmpc eq, _L64c1f67d_971
	ld r0, 0
	jmp _L64c1f67d_972
_L64c1f67d_971:
	ld r0, 1
_L64c1f67d_972:
	cmp r0, 0
	jmpc eq, _L64c1f67d_973
	ld r0, 1
	st r0, (bp+-4)
	jmp _L64c1f67d_974
_L64c1f67d_973:
	ld r0, (bp+4)
	st r0, (bp+-2)
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_975
	ld r0, 0
	jmp _L64c1f67d_976
_L64c1f67d_975:
	ld r0, 1
_L64c1f67d_976:
	cmp r0, 0
	jmpc eq, _L64c1f67d_977
	ld r0, 1
	st r0, (bp+-4)
	ld r0, (bp+-2)
	xor r0, -1
	add r0, 1
	st r0, (bp+-2)
_L64c1f67d_977:
_L64c1f67d_978:
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L64c1f67d_980
	ld r0, 0
	jmp _L64c1f67d_981
_L64c1f67d_980:
	ld r0, 1
_L64c1f67d_981:
	cmp r0, 0
	jmpc eq, _L64c1f67d_979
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
	jmp _L64c1f67d_978
_L64c1f67d_979:
_L64c1f67d_974:
	ld r0, (bp+6)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-6)
_L64c1f67d_982:
	ld r0, (bp+-6)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L64c1f67d_984
	ld r0, 0
	jmp _L64c1f67d_985
_L64c1f67d_984:
	ld r0, 1
_L64c1f67d_985:
	cmp r0, 0
	jmpc eq, _L64c1f67d_983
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
	jmp _L64c1f67d_982
_L64c1f67d_983:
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
_L64c1f67d_994:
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
	jmpc ne, _L64c1f67d_996
	ld r0, 0
	jmp _L64c1f67d_997
_L64c1f67d_996:
	ld r0, 1
_L64c1f67d_997:
	cmp r0, 0
	jmpc eq, _L64c1f67d_995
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
	jmp _L64c1f67d_994
_L64c1f67d_995:
	ld r0, (bp+6)
	push r0
	ld r0, (bp+-2)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-4)
_L64c1f67d_998:
	ld r0, (bp+-4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L64c1f67d_1000
	ld r0, 0
	jmp _L64c1f67d_1001
_L64c1f67d_1000:
	ld r0, 1
_L64c1f67d_1001:
	cmp r0, 0
	jmpc eq, _L64c1f67d_999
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
	jmp _L64c1f67d_998
_L64c1f67d_999:
	ld sp, bp
	pop bp
	ret
_f_k_print_vt:
	push bp
	ld bp, sp
	ld r0, 2
	push r0
	ld r0, (bp+4)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, 47
	push r0
	call _f_so_escreve_caractere
	add sp, 2
	ld r0, 4
	push r0
	ld r0, (bp+6)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld sp, bp
	pop bp
	ret
_f_so_imprime_relatorio:
	push bp
	ld bp, sp
	sub sp, 8
	call _f_so_nova_linha
	ld r0, _str64c1f67d_109
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_110
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_111
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_112
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_1104
	ld r0, 0
	jmp _L64c1f67d_1105
_L64c1f67d_1104:
	ld r0, 1
_L64c1f67d_1105:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1106
	ld r0, _str64c1f67d_113
	push r0
	call _f_so_puts
	add sp, 2
	jmp _L64c1f67d_1107
_L64c1f67d_1106:
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_1108
	ld r0, 0
	jmp _L64c1f67d_1109
_L64c1f67d_1108:
	ld r0, 1
_L64c1f67d_1109:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1110
	ld r0, _str64c1f67d_114
	push r0
	call _f_so_puts
	add sp, 2
	jmp _L64c1f67d_1111
_L64c1f67d_1110:
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_1112
	ld r0, 0
	jmp _L64c1f67d_1113
_L64c1f67d_1112:
	ld r0, 1
_L64c1f67d_1113:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1114
	ld r0, _str64c1f67d_115
	push r0
	call _f_so_puts
	add sp, 2
_L64c1f67d_1114:
_L64c1f67d_1111:
_L64c1f67d_1107:
	ld r0, _str64c1f67d_116
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_quantum_config)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _str64c1f67d_117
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
	ld r0, _str64c1f67d_118
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_119
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 1
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_1115
	ld r0, 0
	jmp _L64c1f67d_1116
_L64c1f67d_1115:
	ld r0, 1
_L64c1f67d_1116:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1117
	ld r0, _str64c1f67d_120
	push r0
	call _f_so_puts
	add sp, 2
	jmp _L64c1f67d_1118
_L64c1f67d_1117:
	ld r0, _str64c1f67d_121
	push r0
	call _f_so_puts
	add sp, 2
_L64c1f67d_1118:
	ld r0, _str64c1f67d_122
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 1
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L64c1f67d_1119
	ld r0, 0
	jmp _L64c1f67d_1120
_L64c1f67d_1119:
	ld r0, 1
_L64c1f67d_1120:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1121
	ld r0, _str64c1f67d_123
	push r0
	call _f_so_puts
	add sp, 2
	jmp _L64c1f67d_1122
_L64c1f67d_1121:
	ld r0, _str64c1f67d_124
	push r0
	call _f_so_puts
	add sp, 2
_L64c1f67d_1122:
	ld r0, _str64c1f67d_125
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 8
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _str64c1f67d_126
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_127
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_128
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_129
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_metricas)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str64c1f67d_130
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_metricas+2)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _str64c1f67d_131
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_132
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_metricas+4)
	push r0
	call _f_so_print_dec
	add sp, 2
	ld r0, _str64c1f67d_133
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_134
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_metricas+6)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str64c1f67d_135
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_metricas+8)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str64c1f67d_136
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_metricas+10)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str64c1f67d_137
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_metricas+12)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str64c1f67d_138
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, (_g_metricas+14)
	push r0
	call _f_so_print_dec
	add sp, 2
	call _f_so_nova_linha
	ld r0, _str64c1f67d_139
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_140
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_141
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, _g_metricas+16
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
	ld r0, _str64c1f67d_142
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, _g_metricas+16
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
	ld r0, _str64c1f67d_143
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, _g_metricas+16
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
	ld r0, _str64c1f67d_144
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, _g_metricas+16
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
	ld r0, _str64c1f67d_145
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, _g_metricas+16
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
	ld r0, _str64c1f67d_146
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, _g_metricas+16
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
	ld r0, _str64c1f67d_147
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_148
	push r0
	call _f_so_puts
	add sp, 2
	ld r0, _str64c1f67d_149
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L64c1f67d_1123:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_1125
	ld r0, 0
	jmp _L64c1f67d_1126
_L64c1f67d_1125:
	ld r0, 1
_L64c1f67d_1126:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1124
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L64c1f67d_1127
	ld r0, 0
	jmp _L64c1f67d_1128
_L64c1f67d_1127:
	ld r0, 1
_L64c1f67d_1128:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1129
	ld r0, _str64c1f67d_150
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 7
	push r0
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	call _f_k_print_campo
	add sp, 4
_L64c1f67d_1129:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L64c1f67d_1123
_L64c1f67d_1124:
	call _f_so_nova_linha
	ld r0, _str64c1f67d_151
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L64c1f67d_1130:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_1132
	ld r0, 0
	jmp _L64c1f67d_1133
_L64c1f67d_1132:
	ld r0, 1
_L64c1f67d_1133:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1131
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L64c1f67d_1134
	ld r0, 0
	jmp _L64c1f67d_1135
_L64c1f67d_1134:
	ld r0, 1
_L64c1f67d_1135:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1136
	ld r0, _str64c1f67d_152
	push r0
	call _f_so_print_str
	add sp, 2
_L64c1f67d_1136:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L64c1f67d_1130
_L64c1f67d_1131:
	call _f_so_nova_linha
	ld r0, _str64c1f67d_153
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L64c1f67d_1137:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_1139
	ld r0, 0
	jmp _L64c1f67d_1140
_L64c1f67d_1139:
	ld r0, 1
_L64c1f67d_1140:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1138
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L64c1f67d_1141
	ld r0, 0
	jmp _L64c1f67d_1142
_L64c1f67d_1141:
	ld r0, 1
_L64c1f67d_1142:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1143
	ld r0, _str64c1f67d_154
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 7
	push r0
	ld r0, _g_tabela_programas
	push r0
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+42)
	mul r0, 22
	pop r1
	add r1, r0
	ld r0, r1
	add r0, 6
	push r0
	call _f_k_print_str_campo
	add sp, 4
_L64c1f67d_1143:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L64c1f67d_1137
_L64c1f67d_1138:
	call _f_so_nova_linha
	ld r0, _str64c1f67d_155
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L64c1f67d_1144:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_1146
	ld r0, 0
	jmp _L64c1f67d_1147
_L64c1f67d_1146:
	ld r0, 1
_L64c1f67d_1147:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1145
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L64c1f67d_1148
	ld r0, 0
	jmp _L64c1f67d_1149
_L64c1f67d_1148:
	ld r0, 1
_L64c1f67d_1149:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1150
	ld r0, _str64c1f67d_156
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 7
	push r0
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+42)
	push r0
	call _f_k_print_campo
	add sp, 4
_L64c1f67d_1150:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L64c1f67d_1144
_L64c1f67d_1145:
	call _f_so_nova_linha
	ld r0, _str64c1f67d_157
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L64c1f67d_1151:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_1153
	ld r0, 0
	jmp _L64c1f67d_1154
_L64c1f67d_1153:
	ld r0, 1
_L64c1f67d_1154:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1152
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
	jmpc gt, _L64c1f67d_1155
	ld r0, 0
	jmp _L64c1f67d_1156
_L64c1f67d_1155:
	ld r0, 1
_L64c1f67d_1156:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1157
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
	jmpc lt, _L64c1f67d_1158
	ld r0, 0
	jmp _L64c1f67d_1159
_L64c1f67d_1158:
	ld r0, 1
_L64c1f67d_1159:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1160
	ld r0, (_g_tempo_sistema)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+54)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-6)
_L64c1f67d_1160:
	ld r0, _str64c1f67d_158
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 7
	push r0
	ld r0, (bp+-6)
	push r0
	call _f_k_print_campo
	add sp, 4
_L64c1f67d_1157:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L64c1f67d_1151
_L64c1f67d_1152:
	call _f_so_nova_linha
	ld r0, _str64c1f67d_159
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L64c1f67d_1161:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_1163
	ld r0, 0
	jmp _L64c1f67d_1164
_L64c1f67d_1163:
	ld r0, 1
_L64c1f67d_1164:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1162
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L64c1f67d_1165
	ld r0, 0
	jmp _L64c1f67d_1166
_L64c1f67d_1165:
	ld r0, 1
_L64c1f67d_1166:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1167
	ld r0, _str64c1f67d_160
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 7
	push r0
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+58)
	push r0
	call _f_k_print_campo
	add sp, 4
_L64c1f67d_1167:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L64c1f67d_1161
_L64c1f67d_1162:
	call _f_so_nova_linha
	ld r0, _str64c1f67d_161
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L64c1f67d_1168:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_1170
	ld r0, 0
	jmp _L64c1f67d_1171
_L64c1f67d_1170:
	ld r0, 1
_L64c1f67d_1171:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1169
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L64c1f67d_1172
	ld r0, 0
	jmp _L64c1f67d_1173
_L64c1f67d_1172:
	ld r0, 1
_L64c1f67d_1173:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1174
	ld r0, _str64c1f67d_162
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 7
	push r0
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+52)
	push r0
	call _f_k_print_campo
	add sp, 4
_L64c1f67d_1174:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L64c1f67d_1168
_L64c1f67d_1169:
	call _f_so_nova_linha
	ld r0, _str64c1f67d_163
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L64c1f67d_1175:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_1177
	ld r0, 0
	jmp _L64c1f67d_1178
_L64c1f67d_1177:
	ld r0, 1
_L64c1f67d_1178:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1176
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L64c1f67d_1179
	ld r0, 0
	jmp _L64c1f67d_1180
_L64c1f67d_1179:
	ld r0, 1
_L64c1f67d_1180:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1181
	ld r0, _str64c1f67d_164
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+66)
	push r0
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+60)
	push r0
	call _f_k_print_vt
	add sp, 4
_L64c1f67d_1181:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L64c1f67d_1175
_L64c1f67d_1176:
	call _f_so_nova_linha
	ld r0, _str64c1f67d_165
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L64c1f67d_1182:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_1184
	ld r0, 0
	jmp _L64c1f67d_1185
_L64c1f67d_1184:
	ld r0, 1
_L64c1f67d_1185:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1183
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L64c1f67d_1186
	ld r0, 0
	jmp _L64c1f67d_1187
_L64c1f67d_1186:
	ld r0, 1
_L64c1f67d_1187:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1188
	ld r0, _str64c1f67d_166
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+68)
	push r0
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+62)
	push r0
	call _f_k_print_vt
	add sp, 4
_L64c1f67d_1188:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L64c1f67d_1182
_L64c1f67d_1183:
	call _f_so_nova_linha
	ld r0, _str64c1f67d_167
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L64c1f67d_1189:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_1191
	ld r0, 0
	jmp _L64c1f67d_1192
_L64c1f67d_1191:
	ld r0, 1
_L64c1f67d_1192:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1190
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L64c1f67d_1193
	ld r0, 0
	jmp _L64c1f67d_1194
_L64c1f67d_1193:
	ld r0, 1
_L64c1f67d_1194:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1195
	ld r0, _str64c1f67d_168
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+70)
	push r0
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 80
	pop r1
	add r1, r0
	ld r0, (r1+64)
	push r0
	call _f_k_print_vt
	add sp, 4
_L64c1f67d_1195:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L64c1f67d_1189
_L64c1f67d_1190:
	call _f_so_nova_linha
	ld r0, _str64c1f67d_169
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L64c1f67d_1196:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L64c1f67d_1198
	ld r0, 0
	jmp _L64c1f67d_1199
_L64c1f67d_1198:
	ld r0, 1
_L64c1f67d_1199:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1197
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
	jmpc gt, _L64c1f67d_1200
	ld r0, 0
	jmp _L64c1f67d_1201
_L64c1f67d_1200:
	ld r0, 1
_L64c1f67d_1201:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1202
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
	jmpc gt, _L64c1f67d_1203
	ld r0, 0
	jmp _L64c1f67d_1204
_L64c1f67d_1203:
	ld r0, 1
_L64c1f67d_1204:
	cmp r0, 0
	jmpc eq, _L64c1f67d_1205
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
_L64c1f67d_1205:
	ld r0, _str64c1f67d_170
	push r0
	call _f_so_print_str
	add sp, 2
	ld r0, 7
	push r0
	ld r0, (bp+-8)
	push r0
	call _f_k_print_campo
	add sp, 4
_L64c1f67d_1202:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L64c1f67d_1196
_L64c1f67d_1197:
	call _f_so_nova_linha
	ld r0, _str64c1f67d_171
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
	.db 0
	.db 0

; ----- literais de string -----
_str64c1f67d_0:
	.db 91, 83, 79, 93, 32, 70, 97, 108, 104, 97, 32, 100, 101, 32, 112, 97, 103, 105, 110, 97, 32, 102, 111, 114, 97, 32, 100, 101, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 118, 97, 108, 105, 100, 111, 33, 32, 80, 97, 114, 97, 110, 100, 111, 46, 0
_str64c1f67d_1:
	.db 10, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_2:
	.db 91, 83, 79, 93, 32, 69, 88, 67, 69, 67, 65, 79, 58, 32, 70, 65, 76, 72, 65, 32, 68, 69, 32, 80, 65, 71, 73, 78, 65, 32, 73, 76, 69, 71, 65, 76, 33, 0
_str64c1f67d_3:
	.db 91, 83, 79, 93, 32, 80, 73, 68, 58, 32, 0
_str64c1f67d_4:
	.db 32, 124, 32, 73, 80, 58, 32, 48, 120, 0
_str64c1f67d_5:
	.db 32, 124, 32, 80, 97, 103, 58, 32, 0
_str64c1f67d_6:
	.db 91, 83, 79, 93, 32, 69, 110, 99, 101, 114, 114, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 46, 46, 46, 0
_str64c1f67d_7:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_8:
	.db 91, 83, 79, 93, 32, 69, 82, 82, 79, 58, 32, 70, 97, 108, 104, 97, 32, 100, 101, 32, 112, 97, 103, 105, 110, 97, 32, 105, 110, 101, 115, 112, 101, 114, 97, 100, 97, 32, 101, 109, 32, 109, 111, 100, 111, 32, 67, 97, 114, 103, 97, 32, 67, 111, 109, 112, 108, 101, 116, 97, 33, 0
_str64c1f67d_9:
	.db 10, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_10:
	.db 91, 83, 79, 93, 32, 69, 88, 67, 69, 67, 65, 79, 58, 32, 70, 65, 76, 72, 65, 32, 68, 69, 32, 80, 65, 71, 73, 78, 65, 32, 69, 77, 32, 68, 65, 68, 79, 83, 32, 40, 78, 65, 79, 32, 82, 69, 67, 85, 80, 69, 82, 65, 86, 69, 76, 41, 33, 0
_str64c1f67d_11:
	.db 91, 83, 79, 93, 32, 80, 73, 68, 58, 32, 0
_str64c1f67d_12:
	.db 32, 124, 32, 73, 80, 58, 32, 48, 120, 0
_str64c1f67d_13:
	.db 91, 83, 79, 93, 32, 69, 110, 99, 101, 114, 114, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 46, 46, 46, 0
_str64c1f67d_14:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_15:
	.db 91, 83, 79, 93, 32, 69, 82, 82, 79, 58, 32, 83, 101, 109, 32, 113, 117, 97, 100, 114, 111, 115, 32, 102, 105, 115, 105, 99, 111, 115, 32, 112, 97, 114, 97, 32, 97, 116, 101, 110, 100, 101, 114, 32, 102, 97, 108, 116, 97, 32, 100, 101, 32, 112, 97, 103, 105, 110, 97, 33, 0
_str64c1f67d_16:
	.db 91, 83, 79, 93, 32, 70, 97, 108, 104, 97, 32, 100, 101, 32, 112, 97, 103, 105, 110, 97, 32, 102, 111, 114, 97, 32, 100, 101, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 118, 97, 108, 105, 100, 111, 33, 32, 80, 97, 114, 97, 110, 100, 111, 46, 0
_str64c1f67d_17:
	.db 10, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_18:
	.db 91, 83, 79, 93, 32, 69, 88, 67, 69, 67, 65, 79, 58, 32, 70, 65, 76, 72, 65, 32, 68, 69, 32, 80, 65, 71, 73, 78, 65, 32, 73, 76, 69, 71, 65, 76, 33, 0
_str64c1f67d_19:
	.db 91, 83, 79, 93, 32, 80, 73, 68, 58, 32, 0
_str64c1f67d_20:
	.db 32, 124, 32, 73, 80, 58, 32, 48, 120, 0
_str64c1f67d_21:
	.db 32, 124, 32, 80, 97, 103, 58, 32, 0
_str64c1f67d_22:
	.db 91, 83, 79, 93, 32, 69, 110, 99, 101, 114, 114, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 46, 46, 46, 0
_str64c1f67d_23:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_24:
	.db 91, 83, 79, 93, 32, 69, 82, 82, 79, 58, 32, 70, 97, 108, 104, 97, 32, 100, 101, 32, 112, 97, 103, 105, 110, 97, 32, 105, 110, 101, 115, 112, 101, 114, 97, 100, 97, 32, 101, 109, 32, 109, 111, 100, 111, 32, 67, 97, 114, 103, 97, 32, 67, 111, 109, 112, 108, 101, 116, 97, 33, 0
_str64c1f67d_25:
	.db 10, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_26:
	.db 91, 83, 79, 93, 32, 69, 88, 67, 69, 67, 65, 79, 58, 32, 70, 65, 76, 72, 65, 32, 68, 69, 32, 80, 65, 71, 73, 78, 65, 32, 69, 77, 32, 68, 65, 68, 79, 83, 32, 40, 78, 65, 79, 32, 82, 69, 67, 85, 80, 69, 82, 65, 86, 69, 76, 41, 33, 0
_str64c1f67d_27:
	.db 91, 83, 79, 93, 32, 80, 73, 68, 58, 32, 0
_str64c1f67d_28:
	.db 32, 124, 32, 73, 80, 58, 32, 48, 120, 0
_str64c1f67d_29:
	.db 91, 83, 79, 93, 32, 69, 110, 99, 101, 114, 114, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 46, 46, 46, 0
_str64c1f67d_30:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_31:
	.db 91, 83, 79, 93, 32, 69, 82, 82, 79, 58, 32, 83, 101, 109, 32, 113, 117, 97, 100, 114, 111, 115, 32, 102, 105, 115, 105, 99, 111, 115, 32, 112, 97, 114, 97, 32, 97, 116, 101, 110, 100, 101, 114, 32, 102, 97, 108, 116, 97, 32, 100, 101, 32, 112, 97, 103, 105, 110, 97, 33, 0
_str64c1f67d_32:
	.db 10, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_33:
	.db 91, 83, 79, 93, 32, 86, 73, 79, 76, 65, 67, 65, 79, 32, 68, 69, 32, 80, 82, 79, 84, 69, 67, 65, 79, 32, 40, 73, 78, 84, 32, 49, 41, 33, 0
_str64c1f67d_34:
	.db 91, 83, 79, 93, 32, 80, 73, 68, 58, 32, 0
_str64c1f67d_35:
	.db 32, 116, 101, 110, 116, 111, 117, 32, 101, 115, 99, 114, 105, 116, 97, 32, 101, 109, 32, 99, 111, 100, 105, 103, 111, 33, 0
_str64c1f67d_36:
	.db 91, 83, 79, 93, 32, 73, 80, 58, 32, 48, 120, 0
_str64c1f67d_37:
	.db 91, 83, 79, 93, 32, 84, 101, 114, 109, 105, 110, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 102, 97, 108, 116, 111, 115, 111, 46, 46, 46, 0
_str64c1f67d_38:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_39:
	.db 10, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_40:
	.db 91, 83, 79, 93, 32, 86, 73, 79, 76, 65, 67, 65, 79, 32, 68, 69, 32, 80, 82, 79, 84, 69, 67, 65, 79, 32, 40, 73, 78, 84, 32, 49, 41, 33, 0
_str64c1f67d_41:
	.db 91, 83, 79, 93, 32, 80, 73, 68, 58, 32, 0
_str64c1f67d_42:
	.db 32, 116, 101, 110, 116, 111, 117, 32, 101, 115, 99, 114, 105, 116, 97, 32, 101, 109, 32, 99, 111, 100, 105, 103, 111, 33, 0
_str64c1f67d_43:
	.db 91, 83, 79, 93, 32, 73, 80, 58, 32, 48, 120, 0
_str64c1f67d_44:
	.db 91, 83, 79, 93, 32, 84, 101, 114, 109, 105, 110, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 102, 97, 108, 116, 111, 115, 111, 46, 46, 46, 0
_str64c1f67d_45:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_46:
	.db 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 0
_str64c1f67d_47:
	.db 32, 32, 82, 69, 76, 65, 84, 79, 82, 73, 79, 32, 68, 69, 32, 69, 88, 69, 67, 85, 67, 65, 79, 32, 68, 79, 32, 83, 79, 32, 77, 65, 78, 67, 72, 65, 32, 40, 84, 51, 41, 0
_str64c1f67d_48:
	.db 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 0
_str64c1f67d_49:
	.db 69, 115, 99, 97, 108, 111, 110, 97, 100, 111, 114, 58, 32, 0
_str64c1f67d_50:
	.db 83, 73, 77, 80, 76, 69, 83, 32, 40, 67, 111, 111, 112, 101, 114, 97, 116, 105, 118, 111, 41, 0
_str64c1f67d_51:
	.db 67, 73, 82, 67, 85, 76, 65, 82, 32, 40, 82, 111, 117, 110, 100, 45, 82, 111, 98, 105, 110, 41, 0
_str64c1f67d_52:
	.db 80, 82, 73, 79, 82, 73, 68, 65, 68, 69, 32, 68, 73, 78, 65, 77, 73, 67, 65, 0
_str64c1f67d_53:
	.db 81, 117, 97, 110, 116, 117, 109, 58, 32, 0
_str64c1f67d_54:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 40, 0
_str64c1f67d_55:
	.db 48, 48, 48, 32, 105, 110, 115, 116, 41, 0
_str64c1f67d_56:
	.db 77, 111, 100, 111, 32, 80, 97, 103, 58, 32, 0
_str64c1f67d_57:
	.db 80, 111, 114, 32, 68, 101, 109, 97, 110, 100, 97, 32, 40, 80, 97, 114, 116, 101, 115, 32, 73, 73, 47, 73, 73, 73, 41, 0
_str64c1f67d_58:
	.db 67, 97, 114, 103, 97, 32, 67, 111, 109, 112, 108, 101, 116, 97, 32, 40, 80, 97, 114, 116, 101, 32, 73, 41, 0
_str64c1f67d_59:
	.db 65, 108, 103, 111, 114, 105, 116, 109, 111, 32, 83, 117, 98, 115, 116, 58, 32, 0
_str64c1f67d_60:
	.db 76, 82, 85, 32, 40, 69, 110, 118, 101, 108, 104, 101, 99, 105, 109, 101, 110, 116, 111, 41, 0
_str64c1f67d_61:
	.db 70, 73, 70, 79, 0
_str64c1f67d_62:
	.db 76, 105, 109, 105, 116, 101, 32, 81, 117, 97, 100, 114, 111, 115, 58, 32, 0
_str64c1f67d_63:
	.db 32, 113, 117, 97, 100, 114, 111, 115, 0
_str64c1f67d_64:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_65:
	.db 77, 69, 84, 82, 73, 67, 65, 83, 32, 71, 69, 82, 65, 73, 83, 32, 68, 79, 32, 83, 73, 83, 84, 69, 77, 65, 58, 0
_str64c1f67d_66:
	.db 32, 32, 84, 111, 116, 97, 108, 32, 112, 114, 111, 99, 32, 99, 114, 105, 97, 100, 111, 115, 58, 32, 0
_str64c1f67d_67:
	.db 32, 32, 84, 101, 109, 112, 111, 32, 116, 111, 116, 97, 108, 32, 101, 120, 101, 99, 58, 32, 32, 32, 0
_str64c1f67d_68:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 100, 101, 32, 114, 101, 108, 111, 103, 105, 111, 0
_str64c1f67d_69:
	.db 32, 32, 84, 101, 109, 112, 111, 32, 111, 99, 105, 111, 115, 111, 58, 32, 32, 32, 32, 32, 32, 32, 0
_str64c1f67d_70:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 100, 101, 32, 114, 101, 108, 111, 103, 105, 111, 0
_str64c1f67d_71:
	.db 32, 32, 84, 111, 116, 97, 108, 32, 112, 114, 101, 101, 109, 112, 99, 111, 101, 115, 58, 32, 32, 32, 0
_str64c1f67d_72:
	.db 32, 32, 70, 97, 108, 116, 97, 115, 32, 100, 101, 32, 80, 97, 103, 105, 110, 97, 58, 32, 32, 32, 0
_str64c1f67d_73:
	.db 32, 32, 83, 117, 98, 115, 116, 105, 116, 117, 105, 99, 111, 101, 115, 58, 32, 32, 32, 32, 32, 32, 0
_str64c1f67d_74:
	.db 32, 32, 69, 115, 99, 114, 105, 116, 97, 115, 32, 68, 105, 115, 99, 111, 58, 32, 32, 32, 32, 32, 0
_str64c1f67d_75:
	.db 32, 32, 70, 97, 108, 104, 97, 115, 32, 83, 101, 103, 32, 40, 73, 110, 116, 32, 53, 41, 58, 32, 0
_str64c1f67d_76:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_77:
	.db 73, 78, 84, 69, 82, 82, 85, 80, 67, 79, 69, 83, 32, 82, 69, 67, 69, 66, 73, 68, 65, 83, 58, 0
_str64c1f67d_78:
	.db 32, 32, 91, 48, 93, 32, 32, 66, 111, 111, 116, 58, 32, 32, 32, 32, 32, 32, 32, 32, 32, 0
_str64c1f67d_79:
	.db 32, 32, 91, 49, 93, 32, 32, 80, 114, 111, 116, 101, 99, 97, 111, 32, 83, 101, 103, 58, 32, 0
_str64c1f67d_80:
	.db 32, 32, 91, 53, 93, 32, 32, 70, 97, 108, 116, 97, 32, 80, 97, 103, 105, 110, 97, 58, 32, 0
_str64c1f67d_81:
	.db 32, 32, 91, 55, 93, 32, 32, 83, 121, 115, 99, 97, 108, 108, 115, 58, 32, 32, 32, 32, 32, 0
_str64c1f67d_82:
	.db 32, 32, 91, 56, 93, 32, 32, 67, 111, 110, 115, 111, 108, 101, 58, 32, 32, 32, 32, 32, 32, 0
_str64c1f67d_83:
	.db 32, 32, 91, 49, 48, 93, 32, 82, 101, 108, 111, 103, 105, 111, 58, 32, 32, 32, 32, 32, 32, 0
_str64c1f67d_84:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_85:
	.db 77, 69, 84, 82, 73, 67, 65, 83, 32, 80, 79, 82, 32, 80, 82, 79, 67, 69, 83, 83, 79, 58, 0
_str64c1f67d_86:
	.db 77, 101, 116, 114, 105, 99, 97, 32, 32, 32, 32, 0
_str64c1f67d_87:
	.db 32, 124, 32, 0
_str64c1f67d_88:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_89:
	.db 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_90:
	.db 80, 114, 111, 103, 32, 32, 32, 32, 32, 32, 32, 0
_str64c1f67d_91:
	.db 32, 124, 32, 0
_str64c1f67d_92:
	.db 80, 114, 111, 103, 73, 68, 32, 32, 32, 32, 32, 0
_str64c1f67d_93:
	.db 32, 124, 32, 0
_str64c1f67d_94:
	.db 82, 101, 116, 111, 114, 110, 111, 32, 32, 32, 32, 0
_str64c1f67d_95:
	.db 32, 124, 32, 0
_str64c1f67d_96:
	.db 80, 114, 101, 101, 109, 112, 32, 32, 32, 32, 32, 0
_str64c1f67d_97:
	.db 32, 124, 32, 0
_str64c1f67d_98:
	.db 70, 97, 108, 116, 97, 115, 32, 32, 32, 32, 32, 0
_str64c1f67d_99:
	.db 32, 124, 32, 0
_str64c1f67d_100:
	.db 80, 114, 111, 110, 116, 111, 40, 118, 47, 116, 41, 0
_str64c1f67d_101:
	.db 32, 124, 32, 0
_str64c1f67d_102:
	.db 66, 108, 111, 113, 40, 118, 47, 116, 41, 32, 32, 0
_str64c1f67d_103:
	.db 32, 124, 32, 0
_str64c1f67d_104:
	.db 69, 120, 101, 99, 40, 118, 47, 116, 41, 32, 32, 0
_str64c1f67d_105:
	.db 32, 124, 32, 0
_str64c1f67d_106:
	.db 82, 101, 115, 112, 46, 77, 101, 100, 32, 32, 32, 0
_str64c1f67d_107:
	.db 32, 124, 32, 0
_str64c1f67d_108:
	.db 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 0
_str64c1f67d_109:
	.db 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 0
_str64c1f67d_110:
	.db 32, 32, 82, 69, 76, 65, 84, 79, 82, 73, 79, 32, 68, 69, 32, 69, 88, 69, 67, 85, 67, 65, 79, 32, 68, 79, 32, 83, 79, 32, 77, 65, 78, 67, 72, 65, 32, 40, 84, 51, 41, 0
_str64c1f67d_111:
	.db 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 0
_str64c1f67d_112:
	.db 69, 115, 99, 97, 108, 111, 110, 97, 100, 111, 114, 58, 32, 0
_str64c1f67d_113:
	.db 83, 73, 77, 80, 76, 69, 83, 32, 40, 67, 111, 111, 112, 101, 114, 97, 116, 105, 118, 111, 41, 0
_str64c1f67d_114:
	.db 67, 73, 82, 67, 85, 76, 65, 82, 32, 40, 82, 111, 117, 110, 100, 45, 82, 111, 98, 105, 110, 41, 0
_str64c1f67d_115:
	.db 80, 82, 73, 79, 82, 73, 68, 65, 68, 69, 32, 68, 73, 78, 65, 77, 73, 67, 65, 0
_str64c1f67d_116:
	.db 81, 117, 97, 110, 116, 117, 109, 58, 32, 0
_str64c1f67d_117:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 40, 0
_str64c1f67d_118:
	.db 48, 48, 48, 32, 105, 110, 115, 116, 41, 0
_str64c1f67d_119:
	.db 77, 111, 100, 111, 32, 80, 97, 103, 58, 32, 0
_str64c1f67d_120:
	.db 80, 111, 114, 32, 68, 101, 109, 97, 110, 100, 97, 32, 40, 80, 97, 114, 116, 101, 115, 32, 73, 73, 47, 73, 73, 73, 41, 0
_str64c1f67d_121:
	.db 67, 97, 114, 103, 97, 32, 67, 111, 109, 112, 108, 101, 116, 97, 32, 40, 80, 97, 114, 116, 101, 32, 73, 41, 0
_str64c1f67d_122:
	.db 65, 108, 103, 111, 114, 105, 116, 109, 111, 32, 83, 117, 98, 115, 116, 58, 32, 0
_str64c1f67d_123:
	.db 76, 82, 85, 32, 40, 69, 110, 118, 101, 108, 104, 101, 99, 105, 109, 101, 110, 116, 111, 41, 0
_str64c1f67d_124:
	.db 70, 73, 70, 79, 0
_str64c1f67d_125:
	.db 76, 105, 109, 105, 116, 101, 32, 81, 117, 97, 100, 114, 111, 115, 58, 32, 0
_str64c1f67d_126:
	.db 32, 113, 117, 97, 100, 114, 111, 115, 0
_str64c1f67d_127:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_128:
	.db 77, 69, 84, 82, 73, 67, 65, 83, 32, 71, 69, 82, 65, 73, 83, 32, 68, 79, 32, 83, 73, 83, 84, 69, 77, 65, 58, 0
_str64c1f67d_129:
	.db 32, 32, 84, 111, 116, 97, 108, 32, 112, 114, 111, 99, 32, 99, 114, 105, 97, 100, 111, 115, 58, 32, 0
_str64c1f67d_130:
	.db 32, 32, 84, 101, 109, 112, 111, 32, 116, 111, 116, 97, 108, 32, 101, 120, 101, 99, 58, 32, 32, 32, 0
_str64c1f67d_131:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 100, 101, 32, 114, 101, 108, 111, 103, 105, 111, 0
_str64c1f67d_132:
	.db 32, 32, 84, 101, 109, 112, 111, 32, 111, 99, 105, 111, 115, 111, 58, 32, 32, 32, 32, 32, 32, 32, 0
_str64c1f67d_133:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 100, 101, 32, 114, 101, 108, 111, 103, 105, 111, 0
_str64c1f67d_134:
	.db 32, 32, 84, 111, 116, 97, 108, 32, 112, 114, 101, 101, 109, 112, 99, 111, 101, 115, 58, 32, 32, 32, 0
_str64c1f67d_135:
	.db 32, 32, 70, 97, 108, 116, 97, 115, 32, 100, 101, 32, 80, 97, 103, 105, 110, 97, 58, 32, 32, 32, 0
_str64c1f67d_136:
	.db 32, 32, 83, 117, 98, 115, 116, 105, 116, 117, 105, 99, 111, 101, 115, 58, 32, 32, 32, 32, 32, 32, 0
_str64c1f67d_137:
	.db 32, 32, 69, 115, 99, 114, 105, 116, 97, 115, 32, 68, 105, 115, 99, 111, 58, 32, 32, 32, 32, 32, 0
_str64c1f67d_138:
	.db 32, 32, 70, 97, 108, 104, 97, 115, 32, 83, 101, 103, 32, 40, 73, 110, 116, 32, 53, 41, 58, 32, 0
_str64c1f67d_139:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_140:
	.db 73, 78, 84, 69, 82, 82, 85, 80, 67, 79, 69, 83, 32, 82, 69, 67, 69, 66, 73, 68, 65, 83, 58, 0
_str64c1f67d_141:
	.db 32, 32, 91, 48, 93, 32, 32, 66, 111, 111, 116, 58, 32, 32, 32, 32, 32, 32, 32, 32, 32, 0
_str64c1f67d_142:
	.db 32, 32, 91, 49, 93, 32, 32, 80, 114, 111, 116, 101, 99, 97, 111, 32, 83, 101, 103, 58, 32, 0
_str64c1f67d_143:
	.db 32, 32, 91, 53, 93, 32, 32, 70, 97, 108, 116, 97, 32, 80, 97, 103, 105, 110, 97, 58, 32, 0
_str64c1f67d_144:
	.db 32, 32, 91, 55, 93, 32, 32, 83, 121, 115, 99, 97, 108, 108, 115, 58, 32, 32, 32, 32, 32, 0
_str64c1f67d_145:
	.db 32, 32, 91, 56, 93, 32, 32, 67, 111, 110, 115, 111, 108, 101, 58, 32, 32, 32, 32, 32, 32, 0
_str64c1f67d_146:
	.db 32, 32, 91, 49, 48, 93, 32, 82, 101, 108, 111, 103, 105, 111, 58, 32, 32, 32, 32, 32, 32, 0
_str64c1f67d_147:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_148:
	.db 77, 69, 84, 82, 73, 67, 65, 83, 32, 80, 79, 82, 32, 80, 82, 79, 67, 69, 83, 83, 79, 58, 0
_str64c1f67d_149:
	.db 77, 101, 116, 114, 105, 99, 97, 32, 32, 32, 32, 0
_str64c1f67d_150:
	.db 32, 124, 32, 0
_str64c1f67d_151:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_152:
	.db 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str64c1f67d_153:
	.db 80, 114, 111, 103, 32, 32, 32, 32, 32, 32, 32, 0
_str64c1f67d_154:
	.db 32, 124, 32, 0
_str64c1f67d_155:
	.db 80, 114, 111, 103, 73, 68, 32, 32, 32, 32, 32, 0
_str64c1f67d_156:
	.db 32, 124, 32, 0
_str64c1f67d_157:
	.db 82, 101, 116, 111, 114, 110, 111, 32, 32, 32, 32, 0
_str64c1f67d_158:
	.db 32, 124, 32, 0
_str64c1f67d_159:
	.db 80, 114, 101, 101, 109, 112, 32, 32, 32, 32, 32, 0
_str64c1f67d_160:
	.db 32, 124, 32, 0
_str64c1f67d_161:
	.db 70, 97, 108, 116, 97, 115, 32, 32, 32, 32, 32, 0
_str64c1f67d_162:
	.db 32, 124, 32, 0
_str64c1f67d_163:
	.db 80, 114, 111, 110, 116, 111, 40, 118, 47, 116, 41, 0
_str64c1f67d_164:
	.db 32, 124, 32, 0
_str64c1f67d_165:
	.db 66, 108, 111, 113, 40, 118, 47, 116, 41, 32, 32, 0
_str64c1f67d_166:
	.db 32, 124, 32, 0
_str64c1f67d_167:
	.db 69, 120, 101, 99, 40, 118, 47, 116, 41, 32, 32, 0
_str64c1f67d_168:
	.db 32, 124, 32, 0
_str64c1f67d_169:
	.db 82, 101, 115, 112, 46, 77, 101, 100, 32, 32, 32, 0
_str64c1f67d_170:
	.db 32, 124, 32, 0
_str64c1f67d_171:
	.db 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 0
