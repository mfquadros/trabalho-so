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
	jmpc ge, _L8ecf75f7_6
	ld r0, 0
	jmp _L8ecf75f7_7
_L8ecf75f7_6:
	ld r0, 1
_L8ecf75f7_7:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_8
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_8:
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
	jmpc ge, _L8ecf75f7_9
	ld r0, 0
	jmp _L8ecf75f7_10
_L8ecf75f7_9:
	ld r0, 1
_L8ecf75f7_10:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_11
	ld r0, 0
	st r0, (_g_fila_fim)
_L8ecf75f7_11:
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
	jmpc eq, _L8ecf75f7_18
	ld r0, 0
	jmp _L8ecf75f7_19
_L8ecf75f7_18:
	ld r0, 1
_L8ecf75f7_19:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_20
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_20:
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
	jmpc ge, _L8ecf75f7_21
	ld r0, 0
	jmp _L8ecf75f7_22
_L8ecf75f7_21:
	ld r0, 1
_L8ecf75f7_22:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_23
	ld r0, 0
	st r0, (_g_fila_inicio)
_L8ecf75f7_23:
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
_f_so_cria_proc_interno:
	push bp
	ld bp, sp
	sub sp, 6
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (bp+-2)
	ld r0, 0
	st r0, (bp+-4)
_L8ecf75f7_42:
	ld r0, (bp+-4)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L8ecf75f7_44
	ld r0, 0
	jmp _L8ecf75f7_45
_L8ecf75f7_44:
	ld r0, 1
_L8ecf75f7_45:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_43
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-4)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_48
	ld r0, 0
	jmp _L8ecf75f7_49
_L8ecf75f7_48:
	ld r0, 1
_L8ecf75f7_49:
	cmp r0, 0
	jmpc ne, _L8ecf75f7_47
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-4)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_50
	ld r0, 0
	jmp _L8ecf75f7_51
_L8ecf75f7_50:
	ld r0, 1
_L8ecf75f7_51:
	cmp r0, 0
	jmpc ne, _L8ecf75f7_47
	ld r0, 0
	jmp _L8ecf75f7_46
_L8ecf75f7_47:
	ld r0, 1
_L8ecf75f7_46:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_52
	ld r0, (bp+-4)
	st r0, (bp+-2)
	jmp _L8ecf75f7_43
_L8ecf75f7_52:
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-4)
	jmp _L8ecf75f7_42
_L8ecf75f7_43:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_53
	ld r0, 0
	jmp _L8ecf75f7_54
_L8ecf75f7_53:
	ld r0, 1
_L8ecf75f7_54:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_55
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_55:
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, r1
	st r0, (bp+-6)
	ld r0, (bp+-6)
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
	ld r0, (bp+-6)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+4)
	ld r0, (bp+-6)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+6)
	ld r0, (bp+-6)
	ld r1, r0
	push r1
	ld r0, 500
	pop r1
	st r0, (r1+8)
	ld r0, 0
	st r0, (bp+-4)
_L8ecf75f7_56:
	ld r0, (bp+-4)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L8ecf75f7_58
	ld r0, 0
	jmp _L8ecf75f7_59
_L8ecf75f7_58:
	ld r0, 1
_L8ecf75f7_59:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_57
	ld r0, (bp+-6)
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
	jmp _L8ecf75f7_56
_L8ecf75f7_57:
	ld r0, (bp+-6)
	ld r1, r0
	ld r0, r1
	add r0, 10
	push r0
	ld r0, 6
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_pilhas_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 256
	pop r1
	add r1, r0
	ld r0, r1
	push r0
	ld r0, 128
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, r1
	pop r1
	st r0, (r1)
	ld r0, (bp+-6)
	ld r1, r0
	ld r0, r1
	add r0, 10
	push r0
	ld r0, 7
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+4)
	pop r1
	st r0, (r1)
	ld r0, (bp+-6)
	ld r1, r0
	ld r0, r1
	add r0, 10
	push r0
	ld r0, 8
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1)
	ld r0, (bp+-6)
	ld r1, r0
	push r1
	ld r0, (_g_tempo_sistema)
	pop r1
	st r0, (r1+42)
	ld r0, (bp+-6)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+44)
	ld r0, (bp+-6)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+46)
	ld r0, (bp+-6)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+48)
	ld r0, (bp+-6)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+50)
	ld r0, (bp+-6)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+52)
	ld r0, (bp+-6)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+54)
	ld r0, (bp+-6)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+56)
	ld r0, (bp+-6)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+58)
	ld r0, (bp+-6)
	ld r1, r0
	push r1
	ld r0, (_g_tempo_sistema)
	pop r1
	st r0, (r1+60)
	ld r0, (bp+-6)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+62)
	ld r0, (bp+-6)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+64)
	ld r0, (bp+-6)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+66)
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
	ld r0, (bp+-6)
	ld r1, r0
	ld r0, (r1)
	ld sp, bp
	pop bp
	ret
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
	mul r0, 68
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
	ld r0, (r1+60)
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
	jmpc gt, _L8ecf75f7_98
	ld r0, 0
	jmp _L8ecf75f7_99
_L8ecf75f7_98:
	ld r0, 1
_L8ecf75f7_99:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_100
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_101
	ld r0, 0
	jmp _L8ecf75f7_102
_L8ecf75f7_101:
	ld r0, 1
_L8ecf75f7_102:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_103
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+54)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+54)
	jmp _L8ecf75f7_104
_L8ecf75f7_103:
	ld r0, (bp+-6)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_105
	ld r0, 0
	jmp _L8ecf75f7_106
_L8ecf75f7_105:
	ld r0, 1
_L8ecf75f7_106:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_107
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+58)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+58)
	jmp _L8ecf75f7_108
_L8ecf75f7_107:
	ld r0, (bp+-6)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_109
	ld r0, 0
	jmp _L8ecf75f7_110
_L8ecf75f7_109:
	ld r0, 1
_L8ecf75f7_110:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_111
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+56)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+56)
_L8ecf75f7_111:
_L8ecf75f7_108:
_L8ecf75f7_104:
_L8ecf75f7_100:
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
	st r0, (r1+60)
	ld r0, (bp+6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_112
	ld r0, 0
	jmp _L8ecf75f7_113
_L8ecf75f7_112:
	ld r0, 1
_L8ecf75f7_113:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_114
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+48)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+48)
	ld r0, (bp+-6)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_115
	ld r0, 0
	jmp _L8ecf75f7_116
_L8ecf75f7_115:
	ld r0, 1
_L8ecf75f7_116:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_117
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (_g_tempo_sistema)
	pop r1
	st r0, (r1+62)
_L8ecf75f7_117:
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_118
	ld r0, 0
	jmp _L8ecf75f7_119
_L8ecf75f7_118:
	ld r0, 1
_L8ecf75f7_119:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_120
	ld r0, (bp+4)
	push r0
	call _f_fila_insere
	add sp, 2
_L8ecf75f7_120:
	jmp _L8ecf75f7_121
_L8ecf75f7_114:
	ld r0, (bp+6)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_122
	ld r0, 0
	jmp _L8ecf75f7_123
_L8ecf75f7_122:
	ld r0, 1
_L8ecf75f7_123:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_124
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
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+62)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L8ecf75f7_125
	ld r0, 0
	jmp _L8ecf75f7_126
_L8ecf75f7_125:
	ld r0, 1
_L8ecf75f7_126:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_127
	ld r0, (_g_tempo_sistema)
	push r0
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+62)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-4)
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+64)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+64)
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+66)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+66)
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+62)
_L8ecf75f7_127:
	jmp _L8ecf75f7_128
_L8ecf75f7_124:
	ld r0, (bp+6)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_129
	ld r0, 0
	jmp _L8ecf75f7_130
_L8ecf75f7_129:
	ld r0, 1
_L8ecf75f7_130:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_131
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (bp+-2)
	ld r1, r0
	ld r0, (r1+50)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+50)
	jmp _L8ecf75f7_132
_L8ecf75f7_131:
	ld r0, (bp+6)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_133
	ld r0, 0
	jmp _L8ecf75f7_134
_L8ecf75f7_133:
	ld r0, 1
_L8ecf75f7_134:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_135
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (_g_tempo_sistema)
	pop r1
	st r0, (r1+44)
_L8ecf75f7_135:
_L8ecf75f7_132:
_L8ecf75f7_128:
_L8ecf75f7_121:
	ld sp, bp
	pop bp
	ret
_f_so_escolhe_proximo:
	push bp
	ld bp, sp
	sub sp, 10
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_191
	ld r0, 0
	jmp _L8ecf75f7_192
_L8ecf75f7_191:
	ld r0, 1
_L8ecf75f7_192:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_193
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L8ecf75f7_194
	ld r0, 0
	jmp _L8ecf75f7_195
_L8ecf75f7_194:
	ld r0, 1
_L8ecf75f7_195:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_196
	ld r0, _g_tab_processos
	push r0
	ld r0, (_g_processo_atual)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_197
	ld r0, 0
	jmp _L8ecf75f7_198
_L8ecf75f7_197:
	ld r0, 1
_L8ecf75f7_198:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_199
	ld r0, (_g_processo_atual)
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_199:
_L8ecf75f7_196:
	ld r0, 0
	st r0, (bp+-2)
_L8ecf75f7_200:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L8ecf75f7_202
	ld r0, 0
	jmp _L8ecf75f7_203
_L8ecf75f7_202:
	ld r0, 1
_L8ecf75f7_203:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_201
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_204
	ld r0, 0
	jmp _L8ecf75f7_205
_L8ecf75f7_204:
	ld r0, 1
_L8ecf75f7_205:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_206
	ld r0, (bp+-2)
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_206:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L8ecf75f7_200
_L8ecf75f7_201:
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
	jmp _L8ecf75f7_207
_L8ecf75f7_193:
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_208
	ld r0, 0
	jmp _L8ecf75f7_209
_L8ecf75f7_208:
	ld r0, 1
_L8ecf75f7_209:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_210
_L8ecf75f7_211:
	ld r0, (_g_fila_n)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L8ecf75f7_213
	ld r0, 0
	jmp _L8ecf75f7_214
_L8ecf75f7_213:
	ld r0, 1
_L8ecf75f7_214:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_212
	call _f_fila_retira
	st r0, (bp+-4)
	ld r0, (bp+-4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L8ecf75f7_217
	ld r0, 0
	jmp _L8ecf75f7_218
_L8ecf75f7_217:
	ld r0, 1
_L8ecf75f7_218:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_216
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-4)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_219
	ld r0, 0
	jmp _L8ecf75f7_220
_L8ecf75f7_219:
	ld r0, 1
_L8ecf75f7_220:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_216
	ld r0, 1
	jmp _L8ecf75f7_215
_L8ecf75f7_216:
	ld r0, 0
_L8ecf75f7_215:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_221
	ld r0, (bp+-4)
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_221:
	jmp _L8ecf75f7_211
_L8ecf75f7_212:
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
	jmp _L8ecf75f7_222
_L8ecf75f7_210:
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_223
	ld r0, 0
	jmp _L8ecf75f7_224
_L8ecf75f7_223:
	ld r0, 1
_L8ecf75f7_224:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_225
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (bp+-4)
	ld r0, 32767
	st r0, (bp+-6)
	ld r0, 0
	st r0, (bp+-8)
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-10)
	ld r0, (bp+-10)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L8ecf75f7_228
	ld r0, 0
	jmp _L8ecf75f7_229
_L8ecf75f7_228:
	ld r0, 1
_L8ecf75f7_229:
	cmp r0, 0
	jmpc ne, _L8ecf75f7_227
	ld r0, (bp+-10)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L8ecf75f7_230
	ld r0, 0
	jmp _L8ecf75f7_231
_L8ecf75f7_230:
	ld r0, 1
_L8ecf75f7_231:
	cmp r0, 0
	jmpc ne, _L8ecf75f7_227
	ld r0, 0
	jmp _L8ecf75f7_226
_L8ecf75f7_227:
	ld r0, 1
_L8ecf75f7_226:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_232
	ld r0, 0
	st r0, (bp+-10)
_L8ecf75f7_232:
_L8ecf75f7_233:
	ld r0, (bp+-8)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L8ecf75f7_235
	ld r0, 0
	jmp _L8ecf75f7_236
_L8ecf75f7_235:
	ld r0, 1
_L8ecf75f7_236:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_234
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-10)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_237
	ld r0, 0
	jmp _L8ecf75f7_238
_L8ecf75f7_237:
	ld r0, 1
_L8ecf75f7_238:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_239
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-10)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+8)
	push r0
	ld r0, (bp+-6)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L8ecf75f7_240
	ld r0, 0
	jmp _L8ecf75f7_241
_L8ecf75f7_240:
	ld r0, 1
_L8ecf75f7_241:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_242
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-10)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+8)
	st r0, (bp+-6)
	ld r0, (bp+-10)
	st r0, (bp+-4)
_L8ecf75f7_242:
_L8ecf75f7_239:
	ld r0, (bp+-10)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-10)
	ld r0, (bp+-10)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L8ecf75f7_243
	ld r0, 0
	jmp _L8ecf75f7_244
_L8ecf75f7_243:
	ld r0, 1
_L8ecf75f7_244:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_245
	ld r0, 0
	st r0, (bp+-10)
_L8ecf75f7_245:
	ld r0, (bp+-8)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-8)
	jmp _L8ecf75f7_233
_L8ecf75f7_234:
	ld r0, (bp+-4)
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_225:
_L8ecf75f7_222:
_L8ecf75f7_207:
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
	sub sp, 4
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+4)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, r1
	st r0, (bp+-4)
	ld r0, 0
	st r0, (bp+-2)
_L8ecf75f7_250:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L8ecf75f7_252
	ld r0, 0
	jmp _L8ecf75f7_253
_L8ecf75f7_252:
	ld r0, 1
_L8ecf75f7_253:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_251
	ld r0, (bp+-4)
	ld r1, r0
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
	jmp _L8ecf75f7_250
_L8ecf75f7_251:
	ld sp, bp
	pop bp
	ret
_f_so_restaura_quadro:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+4)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, r1
	st r0, (bp+-4)
	ld r0, 0
	st r0, (bp+-2)
_L8ecf75f7_258:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L8ecf75f7_260
	ld r0, 0
	jmp _L8ecf75f7_261
_L8ecf75f7_260:
	ld r0, 1
_L8ecf75f7_261:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_259
	ld r0, (bp+6)
	push r0
	ld r0, (bp+-2)
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+-4)
	ld r1, r0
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
	jmp _L8ecf75f7_258
_L8ecf75f7_259:
	ld sp, bp
	pop bp
	ret
_f_so_restaura_atual:
	push bp
	ld bp, sp
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _L8ecf75f7_265
	ld r0, 0
	jmp _L8ecf75f7_266
_L8ecf75f7_265:
	ld r0, 1
_L8ecf75f7_266:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_267
	ld r0, (bp+4)
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_restaura_quadro
	add sp, 4
_L8ecf75f7_267:
	ld sp, bp
	pop bp
	ret
_f_so_trata_pendencias:
	push bp
	ld bp, sp
	sub sp, 6
_L8ecf75f7_292:
	call _f_bios_console_disponivel
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L8ecf75f7_294
	ld r0, 0
	jmp _L8ecf75f7_295
_L8ecf75f7_294:
	ld r0, 1
_L8ecf75f7_295:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_293
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (bp+-4)
	ld r0, 0
	st r0, (bp+-2)
_L8ecf75f7_296:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L8ecf75f7_298
	ld r0, 0
	jmp _L8ecf75f7_299
_L8ecf75f7_298:
	ld r0, 1
_L8ecf75f7_299:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_297
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_300
	ld r0, 0
	jmp _L8ecf75f7_301
_L8ecf75f7_300:
	ld r0, 1
_L8ecf75f7_301:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_302
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_303
	ld r0, 0
	jmp _L8ecf75f7_304
_L8ecf75f7_303:
	ld r0, 1
_L8ecf75f7_304:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_305
	ld r0, (bp+-2)
	st r0, (bp+-4)
	jmp _L8ecf75f7_297
_L8ecf75f7_305:
_L8ecf75f7_302:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L8ecf75f7_296
_L8ecf75f7_297:
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L8ecf75f7_306
	ld r0, 0
	jmp _L8ecf75f7_307
_L8ecf75f7_306:
	ld r0, 1
_L8ecf75f7_307:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_308
	call _f_bios_console_le
	st r0, (bp+-6)
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-4)
	mul r0, 68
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
	ld r0, (bp+-6)
	pop r1
	st r0, (r1)
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-4)
	mul r0, 68
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+4)
	ld r0, 1
	push r0
	ld r0, (bp+-4)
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
	jmpc eq, _L8ecf75f7_309
	ld r0, 0
	jmp _L8ecf75f7_310
_L8ecf75f7_309:
	ld r0, 1
_L8ecf75f7_310:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_311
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
	jmpc ne, _L8ecf75f7_312
	ld r0, 0
	jmp _L8ecf75f7_313
_L8ecf75f7_312:
	ld r0, 1
_L8ecf75f7_313:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_314
	ld r0, 2
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (_g_quantum_config)
	st r0, (_g_quantum_restante)
_L8ecf75f7_314:
_L8ecf75f7_311:
	jmp _L8ecf75f7_315
_L8ecf75f7_308:
	jmp _L8ecf75f7_293
_L8ecf75f7_315:
	jmp _L8ecf75f7_292
_L8ecf75f7_293:
	ld sp, bp
	pop bp
	ret
_f_so_tique_relogio:
	push bp
	ld bp, sp
	sub sp, 8
	ld r0, _g_metricas+8
	push r0
	ld r0, 10
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_metricas+8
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
	ld r0, (_g_tempo_sistema)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_tempo_sistema)
	ld r0, (_g_metricas+2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_metricas+2)
	call _f_so_trata_pendencias
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_338
	ld r0, 0
	jmp _L8ecf75f7_339
_L8ecf75f7_338:
	ld r0, 1
_L8ecf75f7_339:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_340
	ld r0, (_g_metricas+4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_metricas+4)
	call _f_so_escolhe_proximo
	st r0, (bp+-4)
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L8ecf75f7_341
	ld r0, 0
	jmp _L8ecf75f7_342
_L8ecf75f7_341:
	ld r0, 1
_L8ecf75f7_342:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_343
	ld r0, (bp+-4)
	st r0, (_g_processo_atual)
	ld r0, 2
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (_g_quantum_config)
	st r0, (_g_quantum_restante)
	ld r0, (bp+4)
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_restaura_quadro
	add sp, 4
_L8ecf75f7_343:
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_340:
	ld r0, (_g_processo_atual)
	st r0, (bp+-2)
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
	jmpc eq, _L8ecf75f7_344
	ld r0, 0
	jmp _L8ecf75f7_345
_L8ecf75f7_344:
	ld r0, 1
_L8ecf75f7_345:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_346
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_346:
	ld r0, (_g_quantum_restante)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc le, _L8ecf75f7_347
	ld r0, 0
	jmp _L8ecf75f7_348
_L8ecf75f7_347:
	ld r0, 1
_L8ecf75f7_348:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_349
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_350
	ld r0, 0
	jmp _L8ecf75f7_351
_L8ecf75f7_350:
	ld r0, 1
_L8ecf75f7_351:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_352
	ld r0, (_g_quantum_config)
	push r0
	ld r0, (_g_quantum_restante)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-6)
	ld r0, (bp+-6)
	push r0
	ld r0, (_g_quantum_config)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L8ecf75f7_353
	ld r0, 0
	jmp _L8ecf75f7_354
_L8ecf75f7_353:
	ld r0, 1
_L8ecf75f7_354:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_355
	ld r0, (_g_quantum_config)
	st r0, (bp+-6)
_L8ecf75f7_355:
	ld r0, (bp+-6)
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
	st r0, (bp+-8)
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 68
	pop r1
	add r1, r0
	push r1
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+8)
	push r0
	ld r0, (bp+-8)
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
_L8ecf75f7_352:
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_so_salva_quadro
	add sp, 4
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 68
	pop r1
	add r1, r0
	push r1
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+46)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	st r0, (r1+46)
	ld r0, (_g_metricas+6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (_g_metricas+6)
	ld r0, 1
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_so_muda_estado
	add sp, 4
	call _f_so_escolhe_proximo
	st r0, (bp+-4)
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_356
	ld r0, 0
	jmp _L8ecf75f7_357
_L8ecf75f7_356:
	ld r0, 1
_L8ecf75f7_357:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_358
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (_g_processo_atual)
	jmp _L8ecf75f7_359
_L8ecf75f7_358:
	ld r0, (bp+-4)
	st r0, (_g_processo_atual)
	ld r0, 2
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (_g_quantum_config)
	st r0, (_g_quantum_restante)
	ld r0, (bp+4)
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_restaura_quadro
	add sp, 4
_L8ecf75f7_359:
_L8ecf75f7_349:
	ld sp, bp
	pop bp
	ret
_f_so_trata_syscall:
	push bp
	ld bp, sp
	sub sp, 16
	ld r0, _g_metricas+8
	push r0
	ld r0, 7
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, _g_metricas+8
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
	jmpc eq, _L8ecf75f7_483
	ld r0, 0
	jmp _L8ecf75f7_484
_L8ecf75f7_483:
	ld r0, 1
_L8ecf75f7_484:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_485
	call _f_bios_console_disponivel
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L8ecf75f7_486
	ld r0, 0
	jmp _L8ecf75f7_487
_L8ecf75f7_486:
	ld r0, 1
_L8ecf75f7_487:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_488
	call _f_bios_console_le
	st r0, (bp+-16)
	ld r0, (bp+-16)
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_488:
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_so_salva_quadro
	add sp, 4
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 68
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
	jmpc eq, _L8ecf75f7_489
	ld r0, 0
	jmp _L8ecf75f7_490
_L8ecf75f7_489:
	ld r0, 1
_L8ecf75f7_490:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_491
	ld r0, (_g_quantum_config)
	push r0
	ld r0, (_g_quantum_restante)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-12)
	ld r0, (bp+-12)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L8ecf75f7_492
	ld r0, 0
	jmp _L8ecf75f7_493
_L8ecf75f7_492:
	ld r0, 1
_L8ecf75f7_493:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_494
	ld r0, 0
	st r0, (bp+-12)
_L8ecf75f7_494:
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
	ld r0, (bp+-2)
	mul r0, 68
	pop r1
	add r1, r0
	push r1
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 68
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
_L8ecf75f7_491:
	ld r0, 3
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_so_muda_estado
	add sp, 4
	call _f_so_escolhe_proximo
	st r0, (bp+-4)
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_495
	ld r0, 0
	jmp _L8ecf75f7_496
_L8ecf75f7_495:
	ld r0, 1
_L8ecf75f7_496:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_497
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (_g_processo_atual)
	jmp _L8ecf75f7_498
_L8ecf75f7_497:
	ld r0, (bp+-4)
	st r0, (_g_processo_atual)
	ld r0, 2
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (_g_quantum_config)
	st r0, (_g_quantum_restante)
	ld r0, (bp+4)
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_restaura_quadro
	add sp, 4
_L8ecf75f7_498:
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_485:
	ld r0, (bp+6)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_499
	ld r0, 0
	jmp _L8ecf75f7_500
_L8ecf75f7_499:
	ld r0, 1
_L8ecf75f7_500:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_501
	ld r0, (bp+8)
	push r0
	call _f_so_escreve_caractere
	add sp, 2
	ld r0, 0
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_501:
	ld r0, (bp+6)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_502
	ld r0, 0
	jmp _L8ecf75f7_503
_L8ecf75f7_502:
	ld r0, 1
_L8ecf75f7_503:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_504
	ld r0, (bp+8)
	push r0
	call _f_so_cria_proc_interno
	add sp, 2
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_504:
	ld r0, (bp+6)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_505
	ld r0, 0
	jmp _L8ecf75f7_506
_L8ecf75f7_505:
	ld r0, 1
_L8ecf75f7_506:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_507
	ld r0, (bp+8)
	st r0, (bp+-8)
	ld r0, (bp+-8)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_510
	ld r0, 0
	jmp _L8ecf75f7_511
_L8ecf75f7_510:
	ld r0, 1
_L8ecf75f7_511:
	cmp r0, 0
	jmpc ne, _L8ecf75f7_509
	ld r0, (bp+-8)
	push r0
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_512
	ld r0, 0
	jmp _L8ecf75f7_513
_L8ecf75f7_512:
	ld r0, 1
_L8ecf75f7_513:
	cmp r0, 0
	jmpc ne, _L8ecf75f7_509
	ld r0, 0
	jmp _L8ecf75f7_508
_L8ecf75f7_509:
	ld r0, 1
_L8ecf75f7_508:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_514
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1)
	st r0, (bp+-8)
	ld r0, 4
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, 0
	st r0, (bp+-6)
_L8ecf75f7_515:
	ld r0, (bp+-6)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L8ecf75f7_517
	ld r0, 0
	jmp _L8ecf75f7_518
_L8ecf75f7_517:
	ld r0, 1
_L8ecf75f7_518:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_516
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_519
	ld r0, 0
	jmp _L8ecf75f7_520
_L8ecf75f7_519:
	ld r0, 1
_L8ecf75f7_520:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_521
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+4)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_524
	ld r0, 0
	jmp _L8ecf75f7_525
_L8ecf75f7_524:
	ld r0, 1
_L8ecf75f7_525:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_523
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+6)
	push r0
	ld r0, (bp+-8)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_526
	ld r0, 0
	jmp _L8ecf75f7_527
_L8ecf75f7_526:
	ld r0, 1
_L8ecf75f7_527:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_523
	ld r0, 1
	jmp _L8ecf75f7_522
_L8ecf75f7_523:
	ld r0, 0
_L8ecf75f7_522:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_528
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 68
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+4)
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 68
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+6)
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 68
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
_L8ecf75f7_528:
_L8ecf75f7_521:
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-6)
	jmp _L8ecf75f7_515
_L8ecf75f7_516:
	ld r0, (bp+-8)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_529
	ld r0, 0
	jmp _L8ecf75f7_530
_L8ecf75f7_529:
	ld r0, 1
_L8ecf75f7_530:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_531
	call _f_so_imprime_relatorio
	call _f_so_halt
	ld r0, 0
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_531:
	call _f_so_escolhe_proximo
	st r0, (bp+-4)
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_532
	ld r0, 0
	jmp _L8ecf75f7_533
_L8ecf75f7_532:
	ld r0, 1
_L8ecf75f7_533:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_534
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (_g_processo_atual)
	jmp _L8ecf75f7_535
_L8ecf75f7_534:
	ld r0, (bp+-4)
	st r0, (_g_processo_atual)
	ld r0, 2
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (_g_quantum_config)
	st r0, (_g_quantum_restante)
	ld r0, (bp+4)
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_restaura_quadro
	add sp, 4
_L8ecf75f7_535:
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_514:
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (bp+-10)
	ld r0, 0
	st r0, (bp+-6)
_L8ecf75f7_536:
	ld r0, (bp+-6)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L8ecf75f7_538
	ld r0, 0
	jmp _L8ecf75f7_539
_L8ecf75f7_538:
	ld r0, 1
_L8ecf75f7_539:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_537
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, (bp+-8)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_544
	ld r0, 0
	jmp _L8ecf75f7_545
_L8ecf75f7_544:
	ld r0, 1
_L8ecf75f7_545:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_543
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L8ecf75f7_546
	ld r0, 0
	jmp _L8ecf75f7_547
_L8ecf75f7_546:
	ld r0, 1
_L8ecf75f7_547:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_543
	ld r0, 1
	jmp _L8ecf75f7_542
_L8ecf75f7_543:
	ld r0, 0
_L8ecf75f7_542:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_541
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L8ecf75f7_548
	ld r0, 0
	jmp _L8ecf75f7_549
_L8ecf75f7_548:
	ld r0, 1
_L8ecf75f7_549:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_541
	ld r0, 1
	jmp _L8ecf75f7_540
_L8ecf75f7_541:
	ld r0, 0
_L8ecf75f7_540:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_550
	ld r0, (bp+-6)
	st r0, (bp+-10)
	jmp _L8ecf75f7_537
_L8ecf75f7_550:
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-6)
	jmp _L8ecf75f7_536
_L8ecf75f7_537:
	ld r0, (bp+-10)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_551
	ld r0, 0
	jmp _L8ecf75f7_552
_L8ecf75f7_551:
	ld r0, 1
_L8ecf75f7_552:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_553
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_553:
	ld r0, 4
	push r0
	ld r0, (bp+-10)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, 0
	st r0, (bp+-6)
_L8ecf75f7_554:
	ld r0, (bp+-6)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L8ecf75f7_556
	ld r0, 0
	jmp _L8ecf75f7_557
_L8ecf75f7_556:
	ld r0, 1
_L8ecf75f7_557:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_555
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_558
	ld r0, 0
	jmp _L8ecf75f7_559
_L8ecf75f7_558:
	ld r0, 1
_L8ecf75f7_559:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_560
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+4)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_563
	ld r0, 0
	jmp _L8ecf75f7_564
_L8ecf75f7_563:
	ld r0, 1
_L8ecf75f7_564:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_562
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+6)
	push r0
	ld r0, (bp+-8)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_565
	ld r0, 0
	jmp _L8ecf75f7_566
_L8ecf75f7_565:
	ld r0, 1
_L8ecf75f7_566:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_562
	ld r0, 1
	jmp _L8ecf75f7_561
_L8ecf75f7_562:
	ld r0, 0
_L8ecf75f7_561:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_567
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 68
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+4)
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 68
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+6)
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 68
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
_L8ecf75f7_567:
_L8ecf75f7_560:
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-6)
	jmp _L8ecf75f7_554
_L8ecf75f7_555:
	ld r0, 0
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_507:
	ld r0, (bp+6)
	push r0
	ld r0, 5
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_568
	ld r0, 0
	jmp _L8ecf75f7_569
_L8ecf75f7_568:
	ld r0, 1
_L8ecf75f7_569:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_570
	ld r0, (bp+8)
	st r0, (bp+-8)
	ld r0, (bp+-8)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc le, _L8ecf75f7_573
	ld r0, 0
	jmp _L8ecf75f7_574
_L8ecf75f7_573:
	ld r0, 1
_L8ecf75f7_574:
	cmp r0, 0
	jmpc ne, _L8ecf75f7_572
	ld r0, (bp+-8)
	push r0
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_575
	ld r0, 0
	jmp _L8ecf75f7_576
_L8ecf75f7_575:
	ld r0, 1
_L8ecf75f7_576:
	cmp r0, 0
	jmpc ne, _L8ecf75f7_572
	ld r0, 0
	jmp _L8ecf75f7_571
_L8ecf75f7_572:
	ld r0, 1
_L8ecf75f7_571:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_577
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_577:
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (bp+-10)
	ld r0, 0
	st r0, (bp+-6)
_L8ecf75f7_578:
	ld r0, (bp+-6)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L8ecf75f7_580
	ld r0, 0
	jmp _L8ecf75f7_581
_L8ecf75f7_580:
	ld r0, 1
_L8ecf75f7_581:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_579
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	ld r0, (bp+-8)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_586
	ld r0, 0
	jmp _L8ecf75f7_587
_L8ecf75f7_586:
	ld r0, 1
_L8ecf75f7_587:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_585
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L8ecf75f7_588
	ld r0, 0
	jmp _L8ecf75f7_589
_L8ecf75f7_588:
	ld r0, 1
_L8ecf75f7_589:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_585
	ld r0, 1
	jmp _L8ecf75f7_584
_L8ecf75f7_585:
	ld r0, 0
_L8ecf75f7_584:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_583
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-6)
	mul r0, 68
	pop r1
	add r1, r0
	ld r0, (r1+2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L8ecf75f7_590
	ld r0, 0
	jmp _L8ecf75f7_591
_L8ecf75f7_590:
	ld r0, 1
_L8ecf75f7_591:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_583
	ld r0, 1
	jmp _L8ecf75f7_582
_L8ecf75f7_583:
	ld r0, 0
_L8ecf75f7_582:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_592
	ld r0, (bp+-6)
	st r0, (bp+-10)
	jmp _L8ecf75f7_579
_L8ecf75f7_592:
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-6)
	jmp _L8ecf75f7_578
_L8ecf75f7_579:
	ld r0, (bp+-10)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_593
	ld r0, 0
	jmp _L8ecf75f7_594
_L8ecf75f7_593:
	ld r0, 1
_L8ecf75f7_594:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_595
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_595:
	ld r0, (bp+4)
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_so_salva_quadro
	add sp, 4
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 68
	pop r1
	add r1, r0
	push r1
	ld r0, 2
	pop r1
	st r0, (r1+4)
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 68
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+-8)
	pop r1
	st r0, (r1+6)
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_596
	ld r0, 0
	jmp _L8ecf75f7_597
_L8ecf75f7_596:
	ld r0, 1
_L8ecf75f7_597:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_598
	ld r0, (_g_quantum_config)
	push r0
	ld r0, (_g_quantum_restante)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-12)
	ld r0, (bp+-12)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L8ecf75f7_599
	ld r0, 0
	jmp _L8ecf75f7_600
_L8ecf75f7_599:
	ld r0, 1
_L8ecf75f7_600:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_601
	ld r0, 0
	st r0, (bp+-12)
_L8ecf75f7_601:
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
	ld r0, (bp+-2)
	mul r0, 68
	pop r1
	add r1, r0
	push r1
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 68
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
_L8ecf75f7_598:
	ld r0, 3
	push r0
	ld r0, (bp+-2)
	push r0
	call _f_so_muda_estado
	add sp, 4
	call _f_so_escolhe_proximo
	st r0, (bp+-4)
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_602
	ld r0, 0
	jmp _L8ecf75f7_603
_L8ecf75f7_602:
	ld r0, 1
_L8ecf75f7_603:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_604
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (_g_processo_atual)
	jmp _L8ecf75f7_605
_L8ecf75f7_604:
	ld r0, (bp+-4)
	st r0, (_g_processo_atual)
	ld r0, 2
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (_g_quantum_config)
	st r0, (_g_quantum_restante)
	ld r0, (bp+4)
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_restaura_quadro
	add sp, 4
_L8ecf75f7_605:
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_L8ecf75f7_570:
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
	sub sp, 6
	call _f_fila_inicializa
	ld r0, 0
	st r0, (bp+-2)
_L8ecf75f7_614:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L8ecf75f7_616
	ld r0, 0
	jmp _L8ecf75f7_617
_L8ecf75f7_616:
	ld r0, 1
_L8ecf75f7_617:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_615
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 68
	pop r1
	add r1, r0
	push r1
	ld r0, 0
	pop r1
	st r0, (r1+2)
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 68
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
	jmp _L8ecf75f7_614
_L8ecf75f7_615:
	ld r0, 0
	st r0, (bp+-2)
_L8ecf75f7_618:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L8ecf75f7_620
	ld r0, 0
	jmp _L8ecf75f7_621
_L8ecf75f7_620:
	ld r0, 1
_L8ecf75f7_621:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_619
	ld r0, _g_metricas+8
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
	jmp _L8ecf75f7_618
_L8ecf75f7_619:
	ld r0, 0
	st r0, (_g_metricas)
	ld r0, 0
	st r0, (_g_metricas+2)
	ld r0, 0
	st r0, (_g_metricas+4)
	ld r0, 0
	st r0, (_g_metricas+6)
	ld r0, _g_metricas+8
	push r0
	ld r0, 0
	mul r0, 2
	pop r1
	add r1, r0
	push r1
	ld r0, 1
	pop r1
	st r0, (r1)
	ld r0, 1
	st r0, (_g_proximo_pid)
	ld r0, 0
	st r0, (_g_tempo_sistema)
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (_g_processo_atual)
	ld r0, 1
	st r0, (_g_escalonador_tipo)
	ld r0, 4
	st r0, (_g_quantum_config)
	ld r0, (_g_quantum_config)
	st r0, (_g_quantum_restante)
	ld r0, _f_proc_init
	push r0
	call _f_so_cria_proc_interno
	add sp, 2
	st r0, (bp+-4)
	call _f_so_escolhe_proximo
	st r0, (bp+-6)
	ld r0, (bp+-6)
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
	ld sp, bp
	pop bp
	ret
_f_k_print_str:
	push bp
	ld bp, sp
_L8ecf75f7_626:
	ld r0, (bp+4)
	ld r1, r0
	ldb r0, (r1)
	and r0, 255
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L8ecf75f7_628
	ld r0, 0
	jmp _L8ecf75f7_629
_L8ecf75f7_628:
	ld r0, 1
_L8ecf75f7_629:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_627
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
	jmp _L8ecf75f7_626
_L8ecf75f7_627:
	ld sp, bp
	pop bp
	ret
_f_k_puts:
	push bp
	ld bp, sp
	ld r0, (bp+4)
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, 10
	push r0
	call _f_so_escreve_caractere
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_k_nova_linha:
	push bp
	ld bp, sp
	ld r0, 10
	push r0
	call _f_so_escreve_caractere
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_k_linha_igual:
	push bp
	ld bp, sp
	ld r0, _str8ecf75f7_1
	push r0
	call _f_k_puts
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_k_linha_traco:
	push bp
	ld bp, sp
	ld r0, _str8ecf75f7_3
	push r0
	call _f_k_puts
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_k_print_dec:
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
	jmpc lt, _L8ecf75f7_645
	ld r0, 0
	jmp _L8ecf75f7_646
_L8ecf75f7_645:
	ld r0, 1
_L8ecf75f7_646:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_647
	ld r0, 1
	st r0, (bp+-12)
	ld r0, (bp+4)
	xor r0, -1
	add r0, 1
	st r0, (bp+4)
_L8ecf75f7_647:
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_648
	ld r0, 0
	jmp _L8ecf75f7_649
_L8ecf75f7_648:
	ld r0, 1
_L8ecf75f7_649:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_650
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
_L8ecf75f7_650:
_L8ecf75f7_651:
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L8ecf75f7_653
	ld r0, 0
	jmp _L8ecf75f7_654
_L8ecf75f7_653:
	ld r0, 1
_L8ecf75f7_654:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_652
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
	jmp _L8ecf75f7_651
_L8ecf75f7_652:
	ld r0, (bp+-12)
	cmp r0, 0
	jmpc eq, _L8ecf75f7_655
	ld r0, 45
	push r0
	call _f_so_escreve_caractere
	add sp, 2
_L8ecf75f7_655:
_L8ecf75f7_656:
	ld r0, (bp+-10)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L8ecf75f7_658
	ld r0, 0
	jmp _L8ecf75f7_659
_L8ecf75f7_658:
	ld r0, 1
_L8ecf75f7_659:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_657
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
	jmp _L8ecf75f7_656
_L8ecf75f7_657:
	ld sp, bp
	pop bp
	ret
_f_k_print_campo:
	push bp
	ld bp, sp
	sub sp, 6
	ld r0, (bp+4)
	st r0, (bp+-2)
	ld r0, 0
	st r0, (bp+-4)
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc le, _L8ecf75f7_674
	ld r0, 0
	jmp _L8ecf75f7_675
_L8ecf75f7_674:
	ld r0, 1
_L8ecf75f7_675:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_676
	ld r0, 1
	st r0, (bp+-4)
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L8ecf75f7_677
	ld r0, 0
	jmp _L8ecf75f7_678
_L8ecf75f7_677:
	ld r0, 1
_L8ecf75f7_678:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_679
	ld r0, (bp+-2)
	xor r0, -1
	add r0, 1
	st r0, (bp+-2)
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-4)
_L8ecf75f7_679:
_L8ecf75f7_676:
_L8ecf75f7_680:
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L8ecf75f7_682
	ld r0, 0
	jmp _L8ecf75f7_683
_L8ecf75f7_682:
	ld r0, 1
_L8ecf75f7_683:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_681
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
	jmp _L8ecf75f7_680
_L8ecf75f7_681:
	ld r0, (bp+6)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-6)
_L8ecf75f7_684:
	ld r0, (bp+-6)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L8ecf75f7_686
	ld r0, 0
	jmp _L8ecf75f7_687
_L8ecf75f7_686:
	ld r0, 1
_L8ecf75f7_687:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_685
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
	jmp _L8ecf75f7_684
_L8ecf75f7_685:
	ld r0, (bp+4)
	push r0
	call _f_k_print_dec
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_so_imprime_relatorio:
	push bp
	ld bp, sp
	sub sp, 8
	call _f_k_nova_linha
	call _f_k_linha_igual
	ld r0, _str8ecf75f7_35
	push r0
	call _f_k_puts
	add sp, 2
	call _f_k_linha_igual
	ld r0, _str8ecf75f7_36
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_712
	ld r0, 0
	jmp _L8ecf75f7_713
_L8ecf75f7_712:
	ld r0, 1
_L8ecf75f7_713:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_714
	ld r0, _str8ecf75f7_37
	push r0
	call _f_k_puts
	add sp, 2
	jmp _L8ecf75f7_715
_L8ecf75f7_714:
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_716
	ld r0, 0
	jmp _L8ecf75f7_717
_L8ecf75f7_716:
	ld r0, 1
_L8ecf75f7_717:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_718
	ld r0, _str8ecf75f7_38
	push r0
	call _f_k_puts
	add sp, 2
	jmp _L8ecf75f7_719
_L8ecf75f7_718:
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L8ecf75f7_720
	ld r0, 0
	jmp _L8ecf75f7_721
_L8ecf75f7_720:
	ld r0, 1
_L8ecf75f7_721:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_722
	ld r0, _str8ecf75f7_39
	push r0
	call _f_k_puts
	add sp, 2
_L8ecf75f7_722:
_L8ecf75f7_719:
_L8ecf75f7_715:
	ld r0, _str8ecf75f7_40
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, (_g_quantum_config)
	push r0
	call _f_k_print_dec
	add sp, 2
	ld r0, _str8ecf75f7_41
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, (_g_quantum_config)
	push r0
	ld r0, 1000
	ld r1, r0
	pop r0
	mul r0, r1
	push r0
	call _f_k_print_dec
	add sp, 2
	ld r0, _str8ecf75f7_42
	push r0
	call _f_k_puts
	add sp, 2
	call _f_k_linha_traco
	ld r0, _str8ecf75f7_43
	push r0
	call _f_k_puts
	add sp, 2
	ld r0, _str8ecf75f7_44
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, (_g_metricas)
	push r0
	call _f_k_print_dec
	add sp, 2
	call _f_k_nova_linha
	ld r0, _str8ecf75f7_45
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, (_g_metricas+2)
	push r0
	call _f_k_print_dec
	add sp, 2
	ld r0, _str8ecf75f7_46
	push r0
	call _f_k_puts
	add sp, 2
	ld r0, _str8ecf75f7_47
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, (_g_metricas+4)
	push r0
	call _f_k_print_dec
	add sp, 2
	ld r0, _str8ecf75f7_48
	push r0
	call _f_k_puts
	add sp, 2
	ld r0, _str8ecf75f7_49
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, (_g_metricas+6)
	push r0
	call _f_k_print_dec
	add sp, 2
	call _f_k_nova_linha
	call _f_k_linha_traco
	ld r0, _str8ecf75f7_50
	push r0
	call _f_k_puts
	add sp, 2
	ld r0, _str8ecf75f7_51
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, _g_metricas+8
	push r0
	ld r0, 0
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	call _f_k_print_dec
	add sp, 2
	call _f_k_nova_linha
	ld r0, _str8ecf75f7_52
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, _g_metricas+8
	push r0
	ld r0, 7
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	call _f_k_print_dec
	add sp, 2
	call _f_k_nova_linha
	ld r0, _str8ecf75f7_53
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, _g_metricas+8
	push r0
	ld r0, 8
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	call _f_k_print_dec
	add sp, 2
	call _f_k_nova_linha
	ld r0, _str8ecf75f7_54
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, _g_metricas+8
	push r0
	ld r0, 10
	mul r0, 2
	pop r1
	add r1, r0
	ld r0, (r1)
	push r0
	call _f_k_print_dec
	add sp, 2
	call _f_k_nova_linha
	call _f_k_linha_traco
	ld r0, _str8ecf75f7_55
	push r0
	call _f_k_puts
	add sp, 2
	ld r0, _str8ecf75f7_56
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, _str8ecf75f7_57
	push r0
	call _f_k_puts
	add sp, 2
	ld r0, _str8ecf75f7_58
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, _str8ecf75f7_59
	push r0
	call _f_k_puts
	add sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L8ecf75f7_723:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L8ecf75f7_725
	ld r0, 0
	jmp _L8ecf75f7_726
_L8ecf75f7_725:
	ld r0, 1
_L8ecf75f7_726:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_724
	ld r0, _g_tab_processos
	push r0
	ld r0, (bp+-2)
	mul r0, 68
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
	jmpc gt, _L8ecf75f7_727
	ld r0, 0
	jmp _L8ecf75f7_728
_L8ecf75f7_727:
	ld r0, 1
_L8ecf75f7_728:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_729
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+44)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+42)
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
	jmpc lt, _L8ecf75f7_730
	ld r0, 0
	jmp _L8ecf75f7_731
_L8ecf75f7_730:
	ld r0, 1
_L8ecf75f7_731:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_732
	ld r0, (_g_tempo_sistema)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+42)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-6)
_L8ecf75f7_732:
	ld r0, 0
	st r0, (bp+-8)
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+66)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L8ecf75f7_733
	ld r0, 0
	jmp _L8ecf75f7_734
_L8ecf75f7_733:
	ld r0, 1
_L8ecf75f7_734:
	cmp r0, 0
	jmpc eq, _L8ecf75f7_735
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+64)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+66)
	ld r1, r0
	pop r0
	div r0, r1
	st r0, (bp+-8)
_L8ecf75f7_735:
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
	ld r0, _str8ecf75f7_60
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, 7
	push r0
	ld r0, (bp+-6)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, _str8ecf75f7_61
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, 6
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+46)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, _str8ecf75f7_62
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, 4
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+48)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, 47
	push r0
	call _f_so_escreve_caractere
	add sp, 2
	ld r0, 7
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+54)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, _str8ecf75f7_63
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, 3
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+50)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, 47
	push r0
	call _f_so_escreve_caractere
	add sp, 2
	ld r0, 7
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+56)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, _str8ecf75f7_64
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, 3
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+52)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, 47
	push r0
	call _f_so_escreve_caractere
	add sp, 2
	ld r0, 7
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+58)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, _str8ecf75f7_65
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, 7
	push r0
	ld r0, (bp+-8)
	push r0
	call _f_k_print_campo
	add sp, 4
	call _f_k_nova_linha
_L8ecf75f7_729:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L8ecf75f7_723
_L8ecf75f7_724:
	call _f_k_linha_igual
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
_g_pilhas_processos:
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
	.db 0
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

; ----- literais de string -----
_str8ecf75f7_0:
	.db 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 0
_str8ecf75f7_1:
	.db 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 0
_str8ecf75f7_2:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str8ecf75f7_3:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str8ecf75f7_4:
	.db 32, 32, 82, 69, 76, 65, 84, 79, 82, 73, 79, 32, 68, 69, 32, 69, 88, 69, 67, 85, 67, 65, 79, 32, 68, 79, 32, 83, 79, 0
_str8ecf75f7_5:
	.db 69, 115, 99, 97, 108, 111, 110, 97, 100, 111, 114, 58, 32, 0
_str8ecf75f7_6:
	.db 83, 73, 77, 80, 76, 69, 83, 32, 40, 67, 111, 111, 112, 101, 114, 97, 116, 105, 118, 111, 41, 0
_str8ecf75f7_7:
	.db 67, 73, 82, 67, 85, 76, 65, 82, 32, 40, 82, 111, 117, 110, 100, 45, 82, 111, 98, 105, 110, 41, 0
_str8ecf75f7_8:
	.db 80, 82, 73, 79, 82, 73, 68, 65, 68, 69, 32, 68, 73, 78, 65, 77, 73, 67, 65, 0
_str8ecf75f7_9:
	.db 81, 117, 97, 110, 116, 117, 109, 58, 32, 0
_str8ecf75f7_10:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 40, 0
_str8ecf75f7_11:
	.db 32, 105, 110, 115, 116, 41, 0
_str8ecf75f7_12:
	.db 77, 69, 84, 82, 73, 67, 65, 83, 32, 71, 69, 82, 65, 73, 83, 32, 68, 79, 32, 83, 73, 83, 84, 69, 77, 65, 58, 0
_str8ecf75f7_13:
	.db 32, 32, 84, 111, 116, 97, 108, 32, 112, 114, 111, 99, 32, 99, 114, 105, 97, 100, 111, 115, 58, 32, 0
_str8ecf75f7_14:
	.db 32, 32, 84, 101, 109, 112, 111, 32, 116, 111, 116, 97, 108, 32, 101, 120, 101, 99, 58, 32, 32, 32, 0
_str8ecf75f7_15:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 100, 101, 32, 114, 101, 108, 111, 103, 105, 111, 0
_str8ecf75f7_16:
	.db 32, 32, 84, 101, 109, 112, 111, 32, 111, 99, 105, 111, 115, 111, 58, 32, 32, 32, 32, 32, 32, 32, 0
_str8ecf75f7_17:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 100, 101, 32, 114, 101, 108, 111, 103, 105, 111, 0
_str8ecf75f7_18:
	.db 32, 32, 84, 111, 116, 97, 108, 32, 112, 114, 101, 101, 109, 112, 99, 111, 101, 115, 58, 32, 32, 32, 0
_str8ecf75f7_19:
	.db 73, 78, 84, 69, 82, 82, 85, 80, 67, 79, 69, 83, 32, 82, 69, 67, 69, 66, 73, 68, 65, 83, 58, 0
_str8ecf75f7_20:
	.db 32, 32, 91, 48, 93, 32, 32, 66, 111, 111, 116, 58, 32, 32, 32, 32, 32, 32, 32, 32, 32, 0
_str8ecf75f7_21:
	.db 32, 32, 91, 55, 93, 32, 32, 83, 121, 115, 99, 97, 108, 108, 115, 58, 32, 32, 32, 32, 32, 0
_str8ecf75f7_22:
	.db 32, 32, 91, 56, 93, 32, 32, 67, 111, 110, 115, 111, 108, 101, 58, 32, 32, 32, 32, 32, 32, 0
_str8ecf75f7_23:
	.db 32, 32, 91, 49, 48, 93, 32, 82, 101, 108, 111, 103, 105, 111, 58, 32, 32, 32, 32, 32, 32, 0
_str8ecf75f7_24:
	.db 77, 69, 84, 82, 73, 67, 65, 83, 32, 80, 79, 82, 32, 80, 82, 79, 67, 69, 83, 83, 79, 58, 0
_str8ecf75f7_25:
	.db 80, 73, 68, 32, 124, 32, 82, 101, 116, 111, 114, 110, 111, 32, 124, 32, 80, 114, 101, 101, 109, 112, 32, 124, 32, 80, 114, 111, 110, 116, 111, 40, 118, 47, 116, 41, 32, 124, 32, 0
_str8ecf75f7_26:
	.db 66, 108, 111, 113, 40, 118, 47, 116, 41, 32, 124, 32, 69, 120, 101, 99, 40, 118, 47, 116, 41, 32, 124, 32, 82, 101, 115, 112, 46, 77, 101, 100, 0
_str8ecf75f7_27:
	.db 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 0
_str8ecf75f7_28:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str8ecf75f7_29:
	.db 32, 124, 32, 0
_str8ecf75f7_30:
	.db 32, 124, 32, 0
_str8ecf75f7_31:
	.db 32, 124, 32, 0
_str8ecf75f7_32:
	.db 32, 124, 32, 0
_str8ecf75f7_33:
	.db 32, 124, 32, 0
_str8ecf75f7_34:
	.db 32, 124, 32, 0
_str8ecf75f7_35:
	.db 32, 32, 82, 69, 76, 65, 84, 79, 82, 73, 79, 32, 68, 69, 32, 69, 88, 69, 67, 85, 67, 65, 79, 32, 68, 79, 32, 83, 79, 0
_str8ecf75f7_36:
	.db 69, 115, 99, 97, 108, 111, 110, 97, 100, 111, 114, 58, 32, 0
_str8ecf75f7_37:
	.db 83, 73, 77, 80, 76, 69, 83, 32, 40, 67, 111, 111, 112, 101, 114, 97, 116, 105, 118, 111, 41, 0
_str8ecf75f7_38:
	.db 67, 73, 82, 67, 85, 76, 65, 82, 32, 40, 82, 111, 117, 110, 100, 45, 82, 111, 98, 105, 110, 41, 0
_str8ecf75f7_39:
	.db 80, 82, 73, 79, 82, 73, 68, 65, 68, 69, 32, 68, 73, 78, 65, 77, 73, 67, 65, 0
_str8ecf75f7_40:
	.db 81, 117, 97, 110, 116, 117, 109, 58, 32, 0
_str8ecf75f7_41:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 40, 0
_str8ecf75f7_42:
	.db 32, 105, 110, 115, 116, 41, 0
_str8ecf75f7_43:
	.db 77, 69, 84, 82, 73, 67, 65, 83, 32, 71, 69, 82, 65, 73, 83, 32, 68, 79, 32, 83, 73, 83, 84, 69, 77, 65, 58, 0
_str8ecf75f7_44:
	.db 32, 32, 84, 111, 116, 97, 108, 32, 112, 114, 111, 99, 32, 99, 114, 105, 97, 100, 111, 115, 58, 32, 0
_str8ecf75f7_45:
	.db 32, 32, 84, 101, 109, 112, 111, 32, 116, 111, 116, 97, 108, 32, 101, 120, 101, 99, 58, 32, 32, 32, 0
_str8ecf75f7_46:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 100, 101, 32, 114, 101, 108, 111, 103, 105, 111, 0
_str8ecf75f7_47:
	.db 32, 32, 84, 101, 109, 112, 111, 32, 111, 99, 105, 111, 115, 111, 58, 32, 32, 32, 32, 32, 32, 32, 0
_str8ecf75f7_48:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 100, 101, 32, 114, 101, 108, 111, 103, 105, 111, 0
_str8ecf75f7_49:
	.db 32, 32, 84, 111, 116, 97, 108, 32, 112, 114, 101, 101, 109, 112, 99, 111, 101, 115, 58, 32, 32, 32, 0
_str8ecf75f7_50:
	.db 73, 78, 84, 69, 82, 82, 85, 80, 67, 79, 69, 83, 32, 82, 69, 67, 69, 66, 73, 68, 65, 83, 58, 0
_str8ecf75f7_51:
	.db 32, 32, 91, 48, 93, 32, 32, 66, 111, 111, 116, 58, 32, 32, 32, 32, 32, 32, 32, 32, 32, 0
_str8ecf75f7_52:
	.db 32, 32, 91, 55, 93, 32, 32, 83, 121, 115, 99, 97, 108, 108, 115, 58, 32, 32, 32, 32, 32, 0
_str8ecf75f7_53:
	.db 32, 32, 91, 56, 93, 32, 32, 67, 111, 110, 115, 111, 108, 101, 58, 32, 32, 32, 32, 32, 32, 0
_str8ecf75f7_54:
	.db 32, 32, 91, 49, 48, 93, 32, 82, 101, 108, 111, 103, 105, 111, 58, 32, 32, 32, 32, 32, 32, 0
_str8ecf75f7_55:
	.db 77, 69, 84, 82, 73, 67, 65, 83, 32, 80, 79, 82, 32, 80, 82, 79, 67, 69, 83, 83, 79, 58, 0
_str8ecf75f7_56:
	.db 80, 73, 68, 32, 124, 32, 82, 101, 116, 111, 114, 110, 111, 32, 124, 32, 80, 114, 101, 101, 109, 112, 32, 124, 32, 80, 114, 111, 110, 116, 111, 40, 118, 47, 116, 41, 32, 124, 32, 0
_str8ecf75f7_57:
	.db 66, 108, 111, 113, 40, 118, 47, 116, 41, 32, 124, 32, 69, 120, 101, 99, 40, 118, 47, 116, 41, 32, 124, 32, 82, 101, 115, 112, 46, 77, 101, 100, 0
_str8ecf75f7_58:
	.db 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 0
_str8ecf75f7_59:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str8ecf75f7_60:
	.db 32, 124, 32, 0
_str8ecf75f7_61:
	.db 32, 124, 32, 0
_str8ecf75f7_62:
	.db 32, 124, 32, 0
_str8ecf75f7_63:
	.db 32, 124, 32, 0
_str8ecf75f7_64:
	.db 32, 124, 32, 0
_str8ecf75f7_65:
	.db 32, 124, 32, 0
