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
	jmpc ge, _Lbc8739ab_6
	ld r0, 0
	jmp _Lbc8739ab_7
_Lbc8739ab_6:
	ld r0, 1
_Lbc8739ab_7:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_8
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_8:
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
	jmpc ge, _Lbc8739ab_9
	ld r0, 0
	jmp _Lbc8739ab_10
_Lbc8739ab_9:
	ld r0, 1
_Lbc8739ab_10:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_11
	ld r0, 0
	st r0, (_g_fila_fim)
_Lbc8739ab_11:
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
	jmpc eq, _Lbc8739ab_18
	ld r0, 0
	jmp _Lbc8739ab_19
_Lbc8739ab_18:
	ld r0, 1
_Lbc8739ab_19:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_20
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_20:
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
	jmpc ge, _Lbc8739ab_21
	ld r0, 0
	jmp _Lbc8739ab_22
_Lbc8739ab_21:
	ld r0, 1
_Lbc8739ab_22:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_23
	ld r0, 0
	st r0, (_g_fila_inicio)
_Lbc8739ab_23:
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
_Lbc8739ab_42:
	ld r0, (bp+-4)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8739ab_44
	ld r0, 0
	jmp _Lbc8739ab_45
_Lbc8739ab_44:
	ld r0, 1
_Lbc8739ab_45:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_43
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
	jmpc eq, _Lbc8739ab_48
	ld r0, 0
	jmp _Lbc8739ab_49
_Lbc8739ab_48:
	ld r0, 1
_Lbc8739ab_49:
	cmp r0, 0
	jmpc ne, _Lbc8739ab_47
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
	jmpc eq, _Lbc8739ab_50
	ld r0, 0
	jmp _Lbc8739ab_51
_Lbc8739ab_50:
	ld r0, 1
_Lbc8739ab_51:
	cmp r0, 0
	jmpc ne, _Lbc8739ab_47
	ld r0, 0
	jmp _Lbc8739ab_46
_Lbc8739ab_47:
	ld r0, 1
_Lbc8739ab_46:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_52
	ld r0, (bp+-4)
	st r0, (bp+-2)
	jmp _Lbc8739ab_43
_Lbc8739ab_52:
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-4)
	jmp _Lbc8739ab_42
_Lbc8739ab_43:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_53
	ld r0, 0
	jmp _Lbc8739ab_54
_Lbc8739ab_53:
	ld r0, 1
_Lbc8739ab_54:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_55
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_55:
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
_Lbc8739ab_56:
	ld r0, (bp+-4)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8739ab_58
	ld r0, 0
	jmp _Lbc8739ab_59
_Lbc8739ab_58:
	ld r0, 1
_Lbc8739ab_59:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_57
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
	jmp _Lbc8739ab_56
_Lbc8739ab_57:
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
	jmpc gt, _Lbc8739ab_98
	ld r0, 0
	jmp _Lbc8739ab_99
_Lbc8739ab_98:
	ld r0, 1
_Lbc8739ab_99:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_100
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_101
	ld r0, 0
	jmp _Lbc8739ab_102
_Lbc8739ab_101:
	ld r0, 1
_Lbc8739ab_102:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_103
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
	jmp _Lbc8739ab_104
_Lbc8739ab_103:
	ld r0, (bp+-6)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_105
	ld r0, 0
	jmp _Lbc8739ab_106
_Lbc8739ab_105:
	ld r0, 1
_Lbc8739ab_106:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_107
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
	jmp _Lbc8739ab_108
_Lbc8739ab_107:
	ld r0, (bp+-6)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_109
	ld r0, 0
	jmp _Lbc8739ab_110
_Lbc8739ab_109:
	ld r0, 1
_Lbc8739ab_110:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_111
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
_Lbc8739ab_111:
_Lbc8739ab_108:
_Lbc8739ab_104:
_Lbc8739ab_100:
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
	jmpc eq, _Lbc8739ab_112
	ld r0, 0
	jmp _Lbc8739ab_113
_Lbc8739ab_112:
	ld r0, 1
_Lbc8739ab_113:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_114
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
	jmpc eq, _Lbc8739ab_115
	ld r0, 0
	jmp _Lbc8739ab_116
_Lbc8739ab_115:
	ld r0, 1
_Lbc8739ab_116:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_117
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (_g_tempo_sistema)
	pop r1
	st r0, (r1+62)
_Lbc8739ab_117:
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_118
	ld r0, 0
	jmp _Lbc8739ab_119
_Lbc8739ab_118:
	ld r0, 1
_Lbc8739ab_119:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_120
	ld r0, (bp+4)
	push r0
	call _f_fila_insere
	add sp, 2
_Lbc8739ab_120:
	jmp _Lbc8739ab_121
_Lbc8739ab_114:
	ld r0, (bp+6)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_122
	ld r0, 0
	jmp _Lbc8739ab_123
_Lbc8739ab_122:
	ld r0, 1
_Lbc8739ab_123:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_124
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
	jmpc gt, _Lbc8739ab_125
	ld r0, 0
	jmp _Lbc8739ab_126
_Lbc8739ab_125:
	ld r0, 1
_Lbc8739ab_126:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_127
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
_Lbc8739ab_127:
	jmp _Lbc8739ab_128
_Lbc8739ab_124:
	ld r0, (bp+6)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_129
	ld r0, 0
	jmp _Lbc8739ab_130
_Lbc8739ab_129:
	ld r0, 1
_Lbc8739ab_130:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_131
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
	jmp _Lbc8739ab_132
_Lbc8739ab_131:
	ld r0, (bp+6)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_133
	ld r0, 0
	jmp _Lbc8739ab_134
_Lbc8739ab_133:
	ld r0, 1
_Lbc8739ab_134:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_135
	ld r0, (bp+-2)
	ld r1, r0
	push r1
	ld r0, (_g_tempo_sistema)
	pop r1
	st r0, (r1+44)
_Lbc8739ab_135:
_Lbc8739ab_132:
_Lbc8739ab_128:
_Lbc8739ab_121:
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
	jmpc eq, _Lbc8739ab_191
	ld r0, 0
	jmp _Lbc8739ab_192
_Lbc8739ab_191:
	ld r0, 1
_Lbc8739ab_192:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_193
	ld r0, (_g_processo_atual)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _Lbc8739ab_194
	ld r0, 0
	jmp _Lbc8739ab_195
_Lbc8739ab_194:
	ld r0, 1
_Lbc8739ab_195:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_196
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
	jmpc eq, _Lbc8739ab_197
	ld r0, 0
	jmp _Lbc8739ab_198
_Lbc8739ab_197:
	ld r0, 1
_Lbc8739ab_198:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_199
	ld r0, (_g_processo_atual)
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_199:
_Lbc8739ab_196:
	ld r0, 0
	st r0, (bp+-2)
_Lbc8739ab_200:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8739ab_202
	ld r0, 0
	jmp _Lbc8739ab_203
_Lbc8739ab_202:
	ld r0, 1
_Lbc8739ab_203:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_201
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
	jmpc eq, _Lbc8739ab_204
	ld r0, 0
	jmp _Lbc8739ab_205
_Lbc8739ab_204:
	ld r0, 1
_Lbc8739ab_205:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_206
	ld r0, (bp+-2)
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_206:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _Lbc8739ab_200
_Lbc8739ab_201:
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
	jmp _Lbc8739ab_207
_Lbc8739ab_193:
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_208
	ld r0, 0
	jmp _Lbc8739ab_209
_Lbc8739ab_208:
	ld r0, 1
_Lbc8739ab_209:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_210
_Lbc8739ab_211:
	ld r0, (_g_fila_n)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _Lbc8739ab_213
	ld r0, 0
	jmp _Lbc8739ab_214
_Lbc8739ab_213:
	ld r0, 1
_Lbc8739ab_214:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_212
	call _f_fila_retira
	st r0, (bp+-4)
	ld r0, (bp+-4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ge, _Lbc8739ab_217
	ld r0, 0
	jmp _Lbc8739ab_218
_Lbc8739ab_217:
	ld r0, 1
_Lbc8739ab_218:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_216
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
	jmpc eq, _Lbc8739ab_219
	ld r0, 0
	jmp _Lbc8739ab_220
_Lbc8739ab_219:
	ld r0, 1
_Lbc8739ab_220:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_216
	ld r0, 1
	jmp _Lbc8739ab_215
_Lbc8739ab_216:
	ld r0, 0
_Lbc8739ab_215:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_221
	ld r0, (bp+-4)
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_221:
	jmp _Lbc8739ab_211
_Lbc8739ab_212:
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
	jmp _Lbc8739ab_222
_Lbc8739ab_210:
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_223
	ld r0, 0
	jmp _Lbc8739ab_224
_Lbc8739ab_223:
	ld r0, 1
_Lbc8739ab_224:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_225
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
	jmpc ge, _Lbc8739ab_228
	ld r0, 0
	jmp _Lbc8739ab_229
_Lbc8739ab_228:
	ld r0, 1
_Lbc8739ab_229:
	cmp r0, 0
	jmpc ne, _Lbc8739ab_227
	ld r0, (bp+-10)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8739ab_230
	ld r0, 0
	jmp _Lbc8739ab_231
_Lbc8739ab_230:
	ld r0, 1
_Lbc8739ab_231:
	cmp r0, 0
	jmpc ne, _Lbc8739ab_227
	ld r0, 0
	jmp _Lbc8739ab_226
_Lbc8739ab_227:
	ld r0, 1
_Lbc8739ab_226:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_232
	ld r0, 0
	st r0, (bp+-10)
_Lbc8739ab_232:
_Lbc8739ab_233:
	ld r0, (bp+-8)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8739ab_235
	ld r0, 0
	jmp _Lbc8739ab_236
_Lbc8739ab_235:
	ld r0, 1
_Lbc8739ab_236:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_234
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
	jmpc eq, _Lbc8739ab_237
	ld r0, 0
	jmp _Lbc8739ab_238
_Lbc8739ab_237:
	ld r0, 1
_Lbc8739ab_238:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_239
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
	jmpc lt, _Lbc8739ab_240
	ld r0, 0
	jmp _Lbc8739ab_241
_Lbc8739ab_240:
	ld r0, 1
_Lbc8739ab_241:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_242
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
_Lbc8739ab_242:
_Lbc8739ab_239:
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
	jmpc ge, _Lbc8739ab_243
	ld r0, 0
	jmp _Lbc8739ab_244
_Lbc8739ab_243:
	ld r0, 1
_Lbc8739ab_244:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_245
	ld r0, 0
	st r0, (bp+-10)
_Lbc8739ab_245:
	ld r0, (bp+-8)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-8)
	jmp _Lbc8739ab_233
_Lbc8739ab_234:
	ld r0, (bp+-4)
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_225:
_Lbc8739ab_222:
_Lbc8739ab_207:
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
_Lbc8739ab_250:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8739ab_252
	ld r0, 0
	jmp _Lbc8739ab_253
_Lbc8739ab_252:
	ld r0, 1
_Lbc8739ab_253:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_251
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
	jmp _Lbc8739ab_250
_Lbc8739ab_251:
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
_Lbc8739ab_258:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8739ab_260
	ld r0, 0
	jmp _Lbc8739ab_261
_Lbc8739ab_260:
	ld r0, 1
_Lbc8739ab_261:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_259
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
	jmp _Lbc8739ab_258
_Lbc8739ab_259:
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
	jmpc ge, _Lbc8739ab_265
	ld r0, 0
	jmp _Lbc8739ab_266
_Lbc8739ab_265:
	ld r0, 1
_Lbc8739ab_266:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_267
	ld r0, (bp+4)
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_restaura_quadro
	add sp, 4
_Lbc8739ab_267:
	ld sp, bp
	pop bp
	ret
_f_so_trata_pendencias:
	push bp
	ld bp, sp
	sub sp, 6
_Lbc8739ab_292:
	call _f_bios_console_disponivel
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _Lbc8739ab_294
	ld r0, 0
	jmp _Lbc8739ab_295
_Lbc8739ab_294:
	ld r0, 1
_Lbc8739ab_295:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_293
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (bp+-4)
	ld r0, 0
	st r0, (bp+-2)
_Lbc8739ab_296:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8739ab_298
	ld r0, 0
	jmp _Lbc8739ab_299
_Lbc8739ab_298:
	ld r0, 1
_Lbc8739ab_299:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_297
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
	jmpc eq, _Lbc8739ab_300
	ld r0, 0
	jmp _Lbc8739ab_301
_Lbc8739ab_300:
	ld r0, 1
_Lbc8739ab_301:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_302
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
	jmpc eq, _Lbc8739ab_303
	ld r0, 0
	jmp _Lbc8739ab_304
_Lbc8739ab_303:
	ld r0, 1
_Lbc8739ab_304:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_305
	ld r0, (bp+-2)
	st r0, (bp+-4)
	jmp _Lbc8739ab_297
_Lbc8739ab_305:
_Lbc8739ab_302:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _Lbc8739ab_296
_Lbc8739ab_297:
	ld r0, (bp+-4)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _Lbc8739ab_306
	ld r0, 0
	jmp _Lbc8739ab_307
_Lbc8739ab_306:
	ld r0, 1
_Lbc8739ab_307:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_308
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
	jmpc eq, _Lbc8739ab_309
	ld r0, 0
	jmp _Lbc8739ab_310
_Lbc8739ab_309:
	ld r0, 1
_Lbc8739ab_310:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_311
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
	jmpc ne, _Lbc8739ab_312
	ld r0, 0
	jmp _Lbc8739ab_313
_Lbc8739ab_312:
	ld r0, 1
_Lbc8739ab_313:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_314
	ld r0, 2
	push r0
	ld r0, (_g_processo_atual)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, (_g_quantum_config)
	st r0, (_g_quantum_restante)
_Lbc8739ab_314:
_Lbc8739ab_311:
	jmp _Lbc8739ab_315
_Lbc8739ab_308:
	jmp _Lbc8739ab_293
_Lbc8739ab_315:
	jmp _Lbc8739ab_292
_Lbc8739ab_293:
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
	jmpc eq, _Lbc8739ab_338
	ld r0, 0
	jmp _Lbc8739ab_339
_Lbc8739ab_338:
	ld r0, 1
_Lbc8739ab_339:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_340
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
	jmpc ne, _Lbc8739ab_341
	ld r0, 0
	jmp _Lbc8739ab_342
_Lbc8739ab_341:
	ld r0, 1
_Lbc8739ab_342:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_343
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
_Lbc8739ab_343:
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_340:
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
	jmpc eq, _Lbc8739ab_344
	ld r0, 0
	jmp _Lbc8739ab_345
_Lbc8739ab_344:
	ld r0, 1
_Lbc8739ab_345:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_346
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_346:
	ld r0, (_g_quantum_restante)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc le, _Lbc8739ab_347
	ld r0, 0
	jmp _Lbc8739ab_348
_Lbc8739ab_347:
	ld r0, 1
_Lbc8739ab_348:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_349
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_350
	ld r0, 0
	jmp _Lbc8739ab_351
_Lbc8739ab_350:
	ld r0, 1
_Lbc8739ab_351:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_352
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
	jmpc gt, _Lbc8739ab_353
	ld r0, 0
	jmp _Lbc8739ab_354
_Lbc8739ab_353:
	ld r0, 1
_Lbc8739ab_354:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_355
	ld r0, (_g_quantum_config)
	st r0, (bp+-6)
_Lbc8739ab_355:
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
_Lbc8739ab_352:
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
	jmpc eq, _Lbc8739ab_356
	ld r0, 0
	jmp _Lbc8739ab_357
_Lbc8739ab_356:
	ld r0, 1
_Lbc8739ab_357:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_358
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (_g_processo_atual)
	jmp _Lbc8739ab_359
_Lbc8739ab_358:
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
_Lbc8739ab_359:
_Lbc8739ab_349:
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
	jmpc eq, _Lbc8739ab_483
	ld r0, 0
	jmp _Lbc8739ab_484
_Lbc8739ab_483:
	ld r0, 1
_Lbc8739ab_484:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_485
	call _f_bios_console_disponivel
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _Lbc8739ab_486
	ld r0, 0
	jmp _Lbc8739ab_487
_Lbc8739ab_486:
	ld r0, 1
_Lbc8739ab_487:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_488
	call _f_bios_console_le
	st r0, (bp+-16)
	ld r0, (bp+-16)
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_488:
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
	jmpc eq, _Lbc8739ab_489
	ld r0, 0
	jmp _Lbc8739ab_490
_Lbc8739ab_489:
	ld r0, 1
_Lbc8739ab_490:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_491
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
	jmpc lt, _Lbc8739ab_492
	ld r0, 0
	jmp _Lbc8739ab_493
_Lbc8739ab_492:
	ld r0, 1
_Lbc8739ab_493:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_494
	ld r0, 0
	st r0, (bp+-12)
_Lbc8739ab_494:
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
_Lbc8739ab_491:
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
	jmpc eq, _Lbc8739ab_495
	ld r0, 0
	jmp _Lbc8739ab_496
_Lbc8739ab_495:
	ld r0, 1
_Lbc8739ab_496:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_497
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (_g_processo_atual)
	jmp _Lbc8739ab_498
_Lbc8739ab_497:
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
_Lbc8739ab_498:
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_485:
	ld r0, (bp+6)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_499
	ld r0, 0
	jmp _Lbc8739ab_500
_Lbc8739ab_499:
	ld r0, 1
_Lbc8739ab_500:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_501
	ld r0, (bp+8)
	push r0
	call _f_so_escreve_caractere
	add sp, 2
	ld r0, 0
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_501:
	ld r0, (bp+6)
	push r0
	ld r0, 3
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_502
	ld r0, 0
	jmp _Lbc8739ab_503
_Lbc8739ab_502:
	ld r0, 1
_Lbc8739ab_503:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_504
	ld r0, (bp+8)
	push r0
	call _f_so_cria_proc_interno
	add sp, 2
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_504:
	ld r0, (bp+6)
	push r0
	ld r0, 4
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_505
	ld r0, 0
	jmp _Lbc8739ab_506
_Lbc8739ab_505:
	ld r0, 1
_Lbc8739ab_506:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_507
	ld r0, (bp+8)
	st r0, (bp+-8)
	ld r0, (bp+-8)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_510
	ld r0, 0
	jmp _Lbc8739ab_511
_Lbc8739ab_510:
	ld r0, 1
_Lbc8739ab_511:
	cmp r0, 0
	jmpc ne, _Lbc8739ab_509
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
	jmpc eq, _Lbc8739ab_512
	ld r0, 0
	jmp _Lbc8739ab_513
_Lbc8739ab_512:
	ld r0, 1
_Lbc8739ab_513:
	cmp r0, 0
	jmpc ne, _Lbc8739ab_509
	ld r0, 0
	jmp _Lbc8739ab_508
_Lbc8739ab_509:
	ld r0, 1
_Lbc8739ab_508:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_514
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
_Lbc8739ab_515:
	ld r0, (bp+-6)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8739ab_517
	ld r0, 0
	jmp _Lbc8739ab_518
_Lbc8739ab_517:
	ld r0, 1
_Lbc8739ab_518:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_516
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
	jmpc eq, _Lbc8739ab_519
	ld r0, 0
	jmp _Lbc8739ab_520
_Lbc8739ab_519:
	ld r0, 1
_Lbc8739ab_520:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_521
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
	jmpc eq, _Lbc8739ab_524
	ld r0, 0
	jmp _Lbc8739ab_525
_Lbc8739ab_524:
	ld r0, 1
_Lbc8739ab_525:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_523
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
	jmpc eq, _Lbc8739ab_526
	ld r0, 0
	jmp _Lbc8739ab_527
_Lbc8739ab_526:
	ld r0, 1
_Lbc8739ab_527:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_523
	ld r0, 1
	jmp _Lbc8739ab_522
_Lbc8739ab_523:
	ld r0, 0
_Lbc8739ab_522:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_528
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
_Lbc8739ab_528:
_Lbc8739ab_521:
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-6)
	jmp _Lbc8739ab_515
_Lbc8739ab_516:
	ld r0, (bp+-8)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_529
	ld r0, 0
	jmp _Lbc8739ab_530
_Lbc8739ab_529:
	ld r0, 1
_Lbc8739ab_530:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_531
	call _f_so_imprime_relatorio
	call _f_so_halt
	ld r0, 0
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_531:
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
	jmpc eq, _Lbc8739ab_532
	ld r0, 0
	jmp _Lbc8739ab_533
_Lbc8739ab_532:
	ld r0, 1
_Lbc8739ab_533:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_534
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (_g_processo_atual)
	jmp _Lbc8739ab_535
_Lbc8739ab_534:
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
_Lbc8739ab_535:
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_514:
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (bp+-10)
	ld r0, 0
	st r0, (bp+-6)
_Lbc8739ab_536:
	ld r0, (bp+-6)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8739ab_538
	ld r0, 0
	jmp _Lbc8739ab_539
_Lbc8739ab_538:
	ld r0, 1
_Lbc8739ab_539:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_537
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
	jmpc eq, _Lbc8739ab_544
	ld r0, 0
	jmp _Lbc8739ab_545
_Lbc8739ab_544:
	ld r0, 1
_Lbc8739ab_545:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_543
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
	jmpc ne, _Lbc8739ab_546
	ld r0, 0
	jmp _Lbc8739ab_547
_Lbc8739ab_546:
	ld r0, 1
_Lbc8739ab_547:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_543
	ld r0, 1
	jmp _Lbc8739ab_542
_Lbc8739ab_543:
	ld r0, 0
_Lbc8739ab_542:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_541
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
	jmpc ne, _Lbc8739ab_548
	ld r0, 0
	jmp _Lbc8739ab_549
_Lbc8739ab_548:
	ld r0, 1
_Lbc8739ab_549:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_541
	ld r0, 1
	jmp _Lbc8739ab_540
_Lbc8739ab_541:
	ld r0, 0
_Lbc8739ab_540:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_550
	ld r0, (bp+-6)
	st r0, (bp+-10)
	jmp _Lbc8739ab_537
_Lbc8739ab_550:
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-6)
	jmp _Lbc8739ab_536
_Lbc8739ab_537:
	ld r0, (bp+-10)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_551
	ld r0, 0
	jmp _Lbc8739ab_552
_Lbc8739ab_551:
	ld r0, 1
_Lbc8739ab_552:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_553
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_553:
	ld r0, 4
	push r0
	ld r0, (bp+-10)
	push r0
	call _f_so_muda_estado
	add sp, 4
	ld r0, 0
	st r0, (bp+-6)
_Lbc8739ab_554:
	ld r0, (bp+-6)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8739ab_556
	ld r0, 0
	jmp _Lbc8739ab_557
_Lbc8739ab_556:
	ld r0, 1
_Lbc8739ab_557:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_555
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
	jmpc eq, _Lbc8739ab_558
	ld r0, 0
	jmp _Lbc8739ab_559
_Lbc8739ab_558:
	ld r0, 1
_Lbc8739ab_559:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_560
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
	jmpc eq, _Lbc8739ab_563
	ld r0, 0
	jmp _Lbc8739ab_564
_Lbc8739ab_563:
	ld r0, 1
_Lbc8739ab_564:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_562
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
	jmpc eq, _Lbc8739ab_565
	ld r0, 0
	jmp _Lbc8739ab_566
_Lbc8739ab_565:
	ld r0, 1
_Lbc8739ab_566:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_562
	ld r0, 1
	jmp _Lbc8739ab_561
_Lbc8739ab_562:
	ld r0, 0
_Lbc8739ab_561:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_567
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
_Lbc8739ab_567:
_Lbc8739ab_560:
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-6)
	jmp _Lbc8739ab_554
_Lbc8739ab_555:
	ld r0, 0
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_507:
	ld r0, (bp+6)
	push r0
	ld r0, 5
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_568
	ld r0, 0
	jmp _Lbc8739ab_569
_Lbc8739ab_568:
	ld r0, 1
_Lbc8739ab_569:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_570
	ld r0, (bp+8)
	st r0, (bp+-8)
	ld r0, (bp+-8)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc le, _Lbc8739ab_573
	ld r0, 0
	jmp _Lbc8739ab_574
_Lbc8739ab_573:
	ld r0, 1
_Lbc8739ab_574:
	cmp r0, 0
	jmpc ne, _Lbc8739ab_572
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
	jmpc eq, _Lbc8739ab_575
	ld r0, 0
	jmp _Lbc8739ab_576
_Lbc8739ab_575:
	ld r0, 1
_Lbc8739ab_576:
	cmp r0, 0
	jmpc ne, _Lbc8739ab_572
	ld r0, 0
	jmp _Lbc8739ab_571
_Lbc8739ab_572:
	ld r0, 1
_Lbc8739ab_571:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_577
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_577:
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (bp+-10)
	ld r0, 0
	st r0, (bp+-6)
_Lbc8739ab_578:
	ld r0, (bp+-6)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8739ab_580
	ld r0, 0
	jmp _Lbc8739ab_581
_Lbc8739ab_580:
	ld r0, 1
_Lbc8739ab_581:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_579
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
	jmpc eq, _Lbc8739ab_586
	ld r0, 0
	jmp _Lbc8739ab_587
_Lbc8739ab_586:
	ld r0, 1
_Lbc8739ab_587:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_585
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
	jmpc ne, _Lbc8739ab_588
	ld r0, 0
	jmp _Lbc8739ab_589
_Lbc8739ab_588:
	ld r0, 1
_Lbc8739ab_589:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_585
	ld r0, 1
	jmp _Lbc8739ab_584
_Lbc8739ab_585:
	ld r0, 0
_Lbc8739ab_584:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_583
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
	jmpc ne, _Lbc8739ab_590
	ld r0, 0
	jmp _Lbc8739ab_591
_Lbc8739ab_590:
	ld r0, 1
_Lbc8739ab_591:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_583
	ld r0, 1
	jmp _Lbc8739ab_582
_Lbc8739ab_583:
	ld r0, 0
_Lbc8739ab_582:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_592
	ld r0, (bp+-6)
	st r0, (bp+-10)
	jmp _Lbc8739ab_579
_Lbc8739ab_592:
	ld r0, (bp+-6)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-6)
	jmp _Lbc8739ab_578
_Lbc8739ab_579:
	ld r0, (bp+-10)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_593
	ld r0, 0
	jmp _Lbc8739ab_594
_Lbc8739ab_593:
	ld r0, 1
_Lbc8739ab_594:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_595
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_595:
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
	jmpc eq, _Lbc8739ab_596
	ld r0, 0
	jmp _Lbc8739ab_597
_Lbc8739ab_596:
	ld r0, 1
_Lbc8739ab_597:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_598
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
	jmpc lt, _Lbc8739ab_599
	ld r0, 0
	jmp _Lbc8739ab_600
_Lbc8739ab_599:
	ld r0, 1
_Lbc8739ab_600:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_601
	ld r0, 0
	st r0, (bp+-12)
_Lbc8739ab_601:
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
_Lbc8739ab_598:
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
	jmpc eq, _Lbc8739ab_602
	ld r0, 0
	jmp _Lbc8739ab_603
_Lbc8739ab_602:
	ld r0, 1
_Lbc8739ab_603:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_604
	ld r0, 1
	xor r0, -1
	add r0, 1
	st r0, (_g_processo_atual)
	jmp _Lbc8739ab_605
_Lbc8739ab_604:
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
_Lbc8739ab_605:
	ld r0, 9999
	ld sp, bp
	pop bp
	ret
_Lbc8739ab_570:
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
_Lbc8739ab_614:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8739ab_616
	ld r0, 0
	jmp _Lbc8739ab_617
_Lbc8739ab_616:
	ld r0, 1
_Lbc8739ab_617:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_615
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
	jmp _Lbc8739ab_614
_Lbc8739ab_615:
	ld r0, 0
	st r0, (bp+-2)
_Lbc8739ab_618:
	ld r0, (bp+-2)
	push r0
	ld r0, 16
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8739ab_620
	ld r0, 0
	jmp _Lbc8739ab_621
_Lbc8739ab_620:
	ld r0, 1
_Lbc8739ab_621:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_619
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
	jmp _Lbc8739ab_618
_Lbc8739ab_619:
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
_Lbc8739ab_626:
	ld r0, (bp+4)
	ld r1, r0
	ldb r0, (r1)
	and r0, 255
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _Lbc8739ab_628
	ld r0, 0
	jmp _Lbc8739ab_629
_Lbc8739ab_628:
	ld r0, 1
_Lbc8739ab_629:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_627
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
	jmp _Lbc8739ab_626
_Lbc8739ab_627:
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
	ld r0, _strbc8739ab_1
	push r0
	call _f_k_puts
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_k_linha_traco:
	push bp
	ld bp, sp
	ld r0, _strbc8739ab_3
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
	jmpc lt, _Lbc8739ab_645
	ld r0, 0
	jmp _Lbc8739ab_646
_Lbc8739ab_645:
	ld r0, 1
_Lbc8739ab_646:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_647
	ld r0, 1
	st r0, (bp+-12)
	ld r0, (bp+4)
	xor r0, -1
	add r0, 1
	st r0, (bp+4)
_Lbc8739ab_647:
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_648
	ld r0, 0
	jmp _Lbc8739ab_649
_Lbc8739ab_648:
	ld r0, 1
_Lbc8739ab_649:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_650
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
_Lbc8739ab_650:
_Lbc8739ab_651:
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _Lbc8739ab_653
	ld r0, 0
	jmp _Lbc8739ab_654
_Lbc8739ab_653:
	ld r0, 1
_Lbc8739ab_654:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_652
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
	jmp _Lbc8739ab_651
_Lbc8739ab_652:
	ld r0, (bp+-12)
	cmp r0, 0
	jmpc eq, _Lbc8739ab_655
	ld r0, 45
	push r0
	call _f_so_escreve_caractere
	add sp, 2
_Lbc8739ab_655:
_Lbc8739ab_656:
	ld r0, (bp+-10)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _Lbc8739ab_658
	ld r0, 0
	jmp _Lbc8739ab_659
_Lbc8739ab_658:
	ld r0, 1
_Lbc8739ab_659:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_657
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
	jmp _Lbc8739ab_656
_Lbc8739ab_657:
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
	jmpc le, _Lbc8739ab_674
	ld r0, 0
	jmp _Lbc8739ab_675
_Lbc8739ab_674:
	ld r0, 1
_Lbc8739ab_675:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_676
	ld r0, 1
	st r0, (bp+-4)
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8739ab_677
	ld r0, 0
	jmp _Lbc8739ab_678
_Lbc8739ab_677:
	ld r0, 1
_Lbc8739ab_678:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_679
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
_Lbc8739ab_679:
_Lbc8739ab_676:
_Lbc8739ab_680:
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _Lbc8739ab_682
	ld r0, 0
	jmp _Lbc8739ab_683
_Lbc8739ab_682:
	ld r0, 1
_Lbc8739ab_683:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_681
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
	jmp _Lbc8739ab_680
_Lbc8739ab_681:
	ld r0, (bp+6)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-6)
_Lbc8739ab_684:
	ld r0, (bp+-6)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _Lbc8739ab_686
	ld r0, 0
	jmp _Lbc8739ab_687
_Lbc8739ab_686:
	ld r0, 1
_Lbc8739ab_687:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_685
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
	jmp _Lbc8739ab_684
_Lbc8739ab_685:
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
	ld r0, _strbc8739ab_35
	push r0
	call _f_k_puts
	add sp, 2
	call _f_k_linha_igual
	ld r0, _strbc8739ab_36
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_712
	ld r0, 0
	jmp _Lbc8739ab_713
_Lbc8739ab_712:
	ld r0, 1
_Lbc8739ab_713:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_714
	ld r0, _strbc8739ab_37
	push r0
	call _f_k_puts
	add sp, 2
	jmp _Lbc8739ab_715
_Lbc8739ab_714:
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_716
	ld r0, 0
	jmp _Lbc8739ab_717
_Lbc8739ab_716:
	ld r0, 1
_Lbc8739ab_717:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_718
	ld r0, _strbc8739ab_38
	push r0
	call _f_k_puts
	add sp, 2
	jmp _Lbc8739ab_719
_Lbc8739ab_718:
	ld r0, (_g_escalonador_tipo)
	push r0
	ld r0, 2
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _Lbc8739ab_720
	ld r0, 0
	jmp _Lbc8739ab_721
_Lbc8739ab_720:
	ld r0, 1
_Lbc8739ab_721:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_722
	ld r0, _strbc8739ab_39
	push r0
	call _f_k_puts
	add sp, 2
_Lbc8739ab_722:
_Lbc8739ab_719:
_Lbc8739ab_715:
	ld r0, _strbc8739ab_40
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, (_g_quantum_config)
	push r0
	call _f_k_print_dec
	add sp, 2
	ld r0, _strbc8739ab_41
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
	ld r0, _strbc8739ab_42
	push r0
	call _f_k_puts
	add sp, 2
	call _f_k_linha_traco
	ld r0, _strbc8739ab_43
	push r0
	call _f_k_puts
	add sp, 2
	ld r0, _strbc8739ab_44
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, (_g_metricas)
	push r0
	call _f_k_print_dec
	add sp, 2
	call _f_k_nova_linha
	ld r0, _strbc8739ab_45
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, (_g_metricas+2)
	push r0
	call _f_k_print_dec
	add sp, 2
	ld r0, _strbc8739ab_46
	push r0
	call _f_k_puts
	add sp, 2
	ld r0, _strbc8739ab_47
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, (_g_metricas+4)
	push r0
	call _f_k_print_dec
	add sp, 2
	ld r0, _strbc8739ab_48
	push r0
	call _f_k_puts
	add sp, 2
	ld r0, _strbc8739ab_49
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, (_g_metricas+6)
	push r0
	call _f_k_print_dec
	add sp, 2
	call _f_k_nova_linha
	call _f_k_linha_traco
	ld r0, _strbc8739ab_50
	push r0
	call _f_k_puts
	add sp, 2
	ld r0, _strbc8739ab_51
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
	ld r0, _strbc8739ab_52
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
	ld r0, _strbc8739ab_53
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
	ld r0, _strbc8739ab_54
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
	ld r0, _strbc8739ab_55
	push r0
	call _f_k_puts
	add sp, 2
	ld r0, _strbc8739ab_56
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, _strbc8739ab_57
	push r0
	call _f_k_puts
	add sp, 2
	ld r0, _strbc8739ab_58
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, _strbc8739ab_59
	push r0
	call _f_k_puts
	add sp, 2
	ld r0, 0
	st r0, (bp+-2)
_Lbc8739ab_723:
	ld r0, (bp+-2)
	push r0
	ld r0, 8
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _Lbc8739ab_725
	ld r0, 0
	jmp _Lbc8739ab_726
_Lbc8739ab_725:
	ld r0, 1
_Lbc8739ab_726:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_724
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
	jmpc gt, _Lbc8739ab_727
	ld r0, 0
	jmp _Lbc8739ab_728
_Lbc8739ab_727:
	ld r0, 1
_Lbc8739ab_728:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_729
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
	jmpc lt, _Lbc8739ab_730
	ld r0, 0
	jmp _Lbc8739ab_731
_Lbc8739ab_730:
	ld r0, 1
_Lbc8739ab_731:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_732
	ld r0, (_g_tempo_sistema)
	push r0
	ld r0, (bp+-4)
	ld r1, r0
	ld r0, (r1+42)
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-6)
_Lbc8739ab_732:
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
	jmpc gt, _Lbc8739ab_733
	ld r0, 0
	jmp _Lbc8739ab_734
_Lbc8739ab_733:
	ld r0, 1
_Lbc8739ab_734:
	cmp r0, 0
	jmpc eq, _Lbc8739ab_735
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
_Lbc8739ab_735:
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
	ld r0, _strbc8739ab_60
	push r0
	call _f_k_print_str
	add sp, 2
	ld r0, 7
	push r0
	ld r0, (bp+-6)
	push r0
	call _f_k_print_campo
	add sp, 4
	ld r0, _strbc8739ab_61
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
	ld r0, _strbc8739ab_62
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
	ld r0, _strbc8739ab_63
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
	ld r0, _strbc8739ab_64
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
	ld r0, _strbc8739ab_65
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
_Lbc8739ab_729:
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _Lbc8739ab_723
_Lbc8739ab_724:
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
_strbc8739ab_0:
	.db 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 0
_strbc8739ab_1:
	.db 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 0
_strbc8739ab_2:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_strbc8739ab_3:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_strbc8739ab_4:
	.db 32, 32, 82, 69, 76, 65, 84, 79, 82, 73, 79, 32, 68, 69, 32, 69, 88, 69, 67, 85, 67, 65, 79, 32, 68, 79, 32, 83, 79, 0
_strbc8739ab_5:
	.db 69, 115, 99, 97, 108, 111, 110, 97, 100, 111, 114, 58, 32, 0
_strbc8739ab_6:
	.db 83, 73, 77, 80, 76, 69, 83, 32, 40, 67, 111, 111, 112, 101, 114, 97, 116, 105, 118, 111, 41, 0
_strbc8739ab_7:
	.db 67, 73, 82, 67, 85, 76, 65, 82, 32, 40, 82, 111, 117, 110, 100, 45, 82, 111, 98, 105, 110, 41, 0
_strbc8739ab_8:
	.db 80, 82, 73, 79, 82, 73, 68, 65, 68, 69, 32, 68, 73, 78, 65, 77, 73, 67, 65, 0
_strbc8739ab_9:
	.db 81, 117, 97, 110, 116, 117, 109, 58, 32, 0
_strbc8739ab_10:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 40, 0
_strbc8739ab_11:
	.db 32, 105, 110, 115, 116, 41, 0
_strbc8739ab_12:
	.db 77, 69, 84, 82, 73, 67, 65, 83, 32, 71, 69, 82, 65, 73, 83, 32, 68, 79, 32, 83, 73, 83, 84, 69, 77, 65, 58, 0
_strbc8739ab_13:
	.db 32, 32, 84, 111, 116, 97, 108, 32, 112, 114, 111, 99, 32, 99, 114, 105, 97, 100, 111, 115, 58, 32, 0
_strbc8739ab_14:
	.db 32, 32, 84, 101, 109, 112, 111, 32, 116, 111, 116, 97, 108, 32, 101, 120, 101, 99, 58, 32, 32, 32, 0
_strbc8739ab_15:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 100, 101, 32, 114, 101, 108, 111, 103, 105, 111, 0
_strbc8739ab_16:
	.db 32, 32, 84, 101, 109, 112, 111, 32, 111, 99, 105, 111, 115, 111, 58, 32, 32, 32, 32, 32, 32, 32, 0
_strbc8739ab_17:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 100, 101, 32, 114, 101, 108, 111, 103, 105, 111, 0
_strbc8739ab_18:
	.db 32, 32, 84, 111, 116, 97, 108, 32, 112, 114, 101, 101, 109, 112, 99, 111, 101, 115, 58, 32, 32, 32, 0
_strbc8739ab_19:
	.db 73, 78, 84, 69, 82, 82, 85, 80, 67, 79, 69, 83, 32, 82, 69, 67, 69, 66, 73, 68, 65, 83, 58, 0
_strbc8739ab_20:
	.db 32, 32, 91, 48, 93, 32, 32, 66, 111, 111, 116, 58, 32, 32, 32, 32, 32, 32, 32, 32, 32, 0
_strbc8739ab_21:
	.db 32, 32, 91, 55, 93, 32, 32, 83, 121, 115, 99, 97, 108, 108, 115, 58, 32, 32, 32, 32, 32, 0
_strbc8739ab_22:
	.db 32, 32, 91, 56, 93, 32, 32, 67, 111, 110, 115, 111, 108, 101, 58, 32, 32, 32, 32, 32, 32, 0
_strbc8739ab_23:
	.db 32, 32, 91, 49, 48, 93, 32, 82, 101, 108, 111, 103, 105, 111, 58, 32, 32, 32, 32, 32, 32, 0
_strbc8739ab_24:
	.db 77, 69, 84, 82, 73, 67, 65, 83, 32, 80, 79, 82, 32, 80, 82, 79, 67, 69, 83, 83, 79, 58, 0
_strbc8739ab_25:
	.db 80, 73, 68, 32, 124, 32, 82, 101, 116, 111, 114, 110, 111, 32, 124, 32, 80, 114, 101, 101, 109, 112, 32, 124, 32, 80, 114, 111, 110, 116, 111, 40, 118, 47, 116, 41, 32, 124, 32, 0
_strbc8739ab_26:
	.db 66, 108, 111, 113, 40, 118, 47, 116, 41, 32, 124, 32, 69, 120, 101, 99, 40, 118, 47, 116, 41, 32, 124, 32, 82, 101, 115, 112, 46, 77, 101, 100, 0
_strbc8739ab_27:
	.db 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 0
_strbc8739ab_28:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_strbc8739ab_29:
	.db 32, 124, 32, 0
_strbc8739ab_30:
	.db 32, 124, 32, 0
_strbc8739ab_31:
	.db 32, 124, 32, 0
_strbc8739ab_32:
	.db 32, 124, 32, 0
_strbc8739ab_33:
	.db 32, 124, 32, 0
_strbc8739ab_34:
	.db 32, 124, 32, 0
_strbc8739ab_35:
	.db 32, 32, 82, 69, 76, 65, 84, 79, 82, 73, 79, 32, 68, 69, 32, 69, 88, 69, 67, 85, 67, 65, 79, 32, 68, 79, 32, 83, 79, 0
_strbc8739ab_36:
	.db 69, 115, 99, 97, 108, 111, 110, 97, 100, 111, 114, 58, 32, 0
_strbc8739ab_37:
	.db 83, 73, 77, 80, 76, 69, 83, 32, 40, 67, 111, 111, 112, 101, 114, 97, 116, 105, 118, 111, 41, 0
_strbc8739ab_38:
	.db 67, 73, 82, 67, 85, 76, 65, 82, 32, 40, 82, 111, 117, 110, 100, 45, 82, 111, 98, 105, 110, 41, 0
_strbc8739ab_39:
	.db 80, 82, 73, 79, 82, 73, 68, 65, 68, 69, 32, 68, 73, 78, 65, 77, 73, 67, 65, 0
_strbc8739ab_40:
	.db 81, 117, 97, 110, 116, 117, 109, 58, 32, 0
_strbc8739ab_41:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 40, 0
_strbc8739ab_42:
	.db 32, 105, 110, 115, 116, 41, 0
_strbc8739ab_43:
	.db 77, 69, 84, 82, 73, 67, 65, 83, 32, 71, 69, 82, 65, 73, 83, 32, 68, 79, 32, 83, 73, 83, 84, 69, 77, 65, 58, 0
_strbc8739ab_44:
	.db 32, 32, 84, 111, 116, 97, 108, 32, 112, 114, 111, 99, 32, 99, 114, 105, 97, 100, 111, 115, 58, 32, 0
_strbc8739ab_45:
	.db 32, 32, 84, 101, 109, 112, 111, 32, 116, 111, 116, 97, 108, 32, 101, 120, 101, 99, 58, 32, 32, 32, 0
_strbc8739ab_46:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 100, 101, 32, 114, 101, 108, 111, 103, 105, 111, 0
_strbc8739ab_47:
	.db 32, 32, 84, 101, 109, 112, 111, 32, 111, 99, 105, 111, 115, 111, 58, 32, 32, 32, 32, 32, 32, 32, 0
_strbc8739ab_48:
	.db 32, 116, 105, 113, 117, 101, 115, 32, 100, 101, 32, 114, 101, 108, 111, 103, 105, 111, 0
_strbc8739ab_49:
	.db 32, 32, 84, 111, 116, 97, 108, 32, 112, 114, 101, 101, 109, 112, 99, 111, 101, 115, 58, 32, 32, 32, 0
_strbc8739ab_50:
	.db 73, 78, 84, 69, 82, 82, 85, 80, 67, 79, 69, 83, 32, 82, 69, 67, 69, 66, 73, 68, 65, 83, 58, 0
_strbc8739ab_51:
	.db 32, 32, 91, 48, 93, 32, 32, 66, 111, 111, 116, 58, 32, 32, 32, 32, 32, 32, 32, 32, 32, 0
_strbc8739ab_52:
	.db 32, 32, 91, 55, 93, 32, 32, 83, 121, 115, 99, 97, 108, 108, 115, 58, 32, 32, 32, 32, 32, 0
_strbc8739ab_53:
	.db 32, 32, 91, 56, 93, 32, 32, 67, 111, 110, 115, 111, 108, 101, 58, 32, 32, 32, 32, 32, 32, 0
_strbc8739ab_54:
	.db 32, 32, 91, 49, 48, 93, 32, 82, 101, 108, 111, 103, 105, 111, 58, 32, 32, 32, 32, 32, 32, 0
_strbc8739ab_55:
	.db 77, 69, 84, 82, 73, 67, 65, 83, 32, 80, 79, 82, 32, 80, 82, 79, 67, 69, 83, 83, 79, 58, 0
_strbc8739ab_56:
	.db 80, 73, 68, 32, 124, 32, 82, 101, 116, 111, 114, 110, 111, 32, 124, 32, 80, 114, 101, 101, 109, 112, 32, 124, 32, 80, 114, 111, 110, 116, 111, 40, 118, 47, 116, 41, 32, 124, 32, 0
_strbc8739ab_57:
	.db 66, 108, 111, 113, 40, 118, 47, 116, 41, 32, 124, 32, 69, 120, 101, 99, 40, 118, 47, 116, 41, 32, 124, 32, 82, 101, 115, 112, 46, 77, 101, 100, 0
_strbc8739ab_58:
	.db 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 0
_strbc8739ab_59:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 43, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_strbc8739ab_60:
	.db 32, 124, 32, 0
_strbc8739ab_61:
	.db 32, 124, 32, 0
_strbc8739ab_62:
	.db 32, 124, 32, 0
_strbc8739ab_63:
	.db 32, 124, 32, 0
_strbc8739ab_64:
	.db 32, 124, 32, 0
_strbc8739ab_65:
	.db 32, 124, 32, 0
