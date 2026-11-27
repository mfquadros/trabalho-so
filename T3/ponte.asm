.equ    TICKS_POR_CLOCK = 10000

_kernel_inicio:

        ld      r0, escalonador_trampolim
        st      r0, (retomada_escalonador)

        ld      r1, syscall_trampolim
        ld      r0, tabela_syscalls
        add     r0, 2
        st      r1, (r0)
        ld      r0, tabela_syscalls
        add     r0, 4
        st      r1, (r0)
        ld      r0, tabela_syscalls
        add     r0, 6
        st      r1, (r0)
        ld      r0, tabela_syscalls
        add     r0, 8
        st      r1, (r0)
        ld      r0, tabela_syscalls
        add     r0, 10
        st      r1, (r0)

        ld      r0, meu_handler_pagina_ausente
        st      r0, (40)

        ld      r0, meu_handler_violacao_protecao
        st      r0, (8)

        ld      r0, pilha_sistema
        add     r0, -32
        push    r0
        call    _f_so_inicializa
        add     sp, 2

        ld      r0, TICKS_POR_CLOCK
        ld      r1, r0
        shr     r1, 8
        outb    r1, (0x22)
        outb    r0, (0x23)

        ld      r0, 5
        outb    r0, (0x30)

        ld      sp, pilha_sistema
        add     sp, -32
        rete

meu_handler_pagina_ausente:
        ld      r0, (sp+14)
        push    r0
        ld      r1, sp
        add     r1, 2
        push    r1
        call    _f_so_trata_pagina_ausente
        add     sp, 4

        cmp     r0, 9999
        jmpc    eq, _pa_trocou

        ld      sp, pilha_sistema
        add     sp, -32
        rete

_pa_trocou:
        ld      r0, (_g_processo_atual)
        cmp     r0, -1
        jmpc    eq, _ponte_vai_idle

        ld      sp, pilha_sistema
        add     sp, -32
        rete

meu_handler_violacao_protecao:
        ld      r0, (sp+14)
        push    r0
        ld      r1, sp
        add     r1, 2
        push    r1
        call    _f_so_trata_violacao_protecao
        add     sp, 4

        ld      r0, (_g_processo_atual)
        cmp     r0, -1
        jmpc    eq, _ponte_vai_idle

        ld      sp, pilha_sistema
        add     sp, -32
        rete

escalonador_trampolim:
        ld      r0, sp
        push    r0
        call    _f_so_tique_relogio
        add     sp, 2

        ld      r0, (_g_processo_atual)
        cmp     r0, -1
        jmpc    eq, _ponte_vai_idle

        ld      sp, pilha_sistema
        add     sp, -32
        rete

_ponte_vai_idle:
        ld      sp, pilha_nucleo
        jmp     _so_idle_loop

syscall_trampolim:
        ld      r3, pilha_sistema
        add     r3, -32
        push    r2
        push    r1
        push    r0
        push    r3
        call    _f_so_trata_syscall
        add     sp, 8

        cmp     r0, 9999
        jmpc    eq, _ponte_sc_trocou
        ret

_ponte_sc_trocou:
        ld      r0, (_g_processo_atual)
        cmp     r0, -1
        jmpc    eq, _ponte_vai_idle

        ld      sp, pilha_sistema
        add     sp, -32
        rete

_so_idle_loop:
        ei
_so_idle_laco:
        call    _f_so_trata_pendencias
        ld      r0, (_g_processo_atual)
        cmp     r0, -1
        jmpc    ne, _so_idle_sai
        jmp     _so_idle_laco

_so_idle_sai:
        ld      r0, pilha_sistema
        add     r0, -32
        push    r0
        call    _f_so_restaura_atual
        add     sp, 2
        ld      sp, pilha_sistema
        add     sp, -32
        rete

_f_so_disco_le_setor:
        push    bp
        ld      bp, sp
        ld      r0, (bp+4)
        ld      r1, (bp+6)
        ld      r2, (bp+8)
        ld      r3, (bp+10)
        call    bios_disco_le_setor
        call    bios_disco_erro
        ld      sp, bp
        pop     bp
        ret

_f_so_disco_escreve_setor:
        push    bp
        ld      bp, sp
        ld      r0, (bp+4)
        ld      r1, (bp+6)
        ld      r2, (bp+8)
        ld      r3, (bp+10)
        call    bios_disco_escreve_setor
        call    bios_disco_erro
        ld      sp, bp
        pop     bp
        ret

_f_so_escreve_caractere:
        push    bp
        ld      bp, sp
        ld      r0, (bp+4)
        outb    r0, (1)
        ld      sp, bp
        pop     bp
        ret

_f_so_obtem_relogio_cont:
        push    bp
        ld      bp, sp
        inb     r0, (0x20)
        shl     r0, 8
        inb     r1, (0x21)
        and     r1, 255
        or      r0, r1
        ld      sp, bp
        pop     bp
        ret

_f_so_halt:
        halt
        ret

_f_bios_console_disponivel:
        push    bp
        ld      bp, sp
        call    bios_console_disponivel
        ld      sp, bp
        pop     bp
        ret

_f_bios_console_le:
        push    bp
        ld      bp, sp
        call    bios_console_le
        ld      sp, bp
        pop     bp
        ret

_f_so_print_hex:
        push    bp
        ld      bp, sp
        ld      r0, (bp+4)
        call    bios_imprime_hex
        ld      sp, bp
        pop     bp
        ret
