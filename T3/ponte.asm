; ponte.asm (T3) -- Ponte entre hardware/BIOS e o kernel com suporte a MMU e Disco
.equ    TICKS_POR_CLOCK = 10000             ; Intervalo de 10.000 instruções por tique de relógio

_kernel_inicio:
        ; 1. Instala o escalonador no gancho do relógio da BIOS
        ld      r0, escalonador_trampolim
        st      r0, (retomada_escalonador)

        ; 2. Registra o trampolim das 5 syscalls na tabela_syscalls da BIOS
        ld      r1, syscall_trampolim
        ld      r0, tabela_syscalls
        add     r0, 2                       ; Syscall 1: SO_LE
        st      r1, (r0)
        ld      r0, tabela_syscalls
        add     r0, 4                       ; Syscall 2: SO_ESCREVE
        st      r1, (r0)
        ld      r0, tabela_syscalls
        add     r0, 6                       ; Syscall 3: SO_CRIA_PROC
        st      r1, (r0)
        ld      r0, tabela_syscalls
        add     r0, 8                       ; Syscall 4: SO_MATA_PROC
        st      r1, (r0)
        ld      r0, tabela_syscalls
        add     r0, 10                      ; Syscall 5: SO_ESPERA_PROC
        st      r1, (r0)

        ; 3. Sobrescreve a entrada 5 do vetor de interrupções (endereço físico 5*8 = 40)
        ;    para tratar falta de página (page fault) no nosso kernel em vez do pânico da BIOS
        ld      r0, meu_handler_pagina_ausente
        st      r0, (40)

        ; 4. Sobrescreve a entrada 1 do vetor de interrupções (endereço físico 1*8 = 8)
        ;    para tratar violação de proteção (escrita em página de código somente leitura)
        ld      r0, meu_handler_violacao_protecao
        st      r0, (8)

        ; 5. Inicializa estruturas do kernel, disco, pool de quadros e cria o processo init
        ld      r0, pilha_sistema
        add     r0, -32
        push    r0
        call    _f_so_inicializa
        add     sp, 2

        ; 6. Programa o relógio para disparar a cada 10.000 instruções
        ld      r0, TICKS_POR_CLOCK
        ld      r1, r0
        shr     r1, 8
        outb    r1, (0x22)
        outb    r0, (0x23)

        ; 7. Habilita interrupções de console (1) e relógio (4) -> máscara 5
        ld      r0, 5
        outb    r0, (0x30)

        ; 8. Lança o processo init em modo usuário com paginação ligada (sr=0x4000, s4=pt)
        ld      sp, pilha_sistema
        add     sp, -32
        rete

; ============================================ Handler da Interrupção 5 (Page Fault)
; Disparado pela MMU quando o processo acessa uma página com tipo 0 (ausente).
meu_handler_pagina_ausente:
        ld      r0, (sp+14)                 ; Lê o IP salvo no quadro (endereço exato da instrução que falhou)
        push    r0                          ; 2º argumento: ip_falta
        ld      r1, sp
        add     r1, 2                       ; Calcula endereço base do quadro de 16 registradores (pilha_sistema - 32)
        push    r1                          ; 1º argumento: quadro
        call    _f_so_trata_pagina_ausente  ; Chama so_trata_pagina_ausente(quadro, ip_falta)
        add     sp, 4                       ; Limpa argumentos

        cmp     r0, 9999                    ; Se retornou TROCOU_PROCESSO (falta ilegal -> processo morto)
        jmpc    eq, _pa_trocou

        ; Página carregada com sucesso do disco: rete volta para o MESMO IP e repete a instrução!
        ld      sp, pilha_sistema
        add     sp, -32
        rete

_pa_trocou:
        ld      r0, (_g_processo_atual)
        cmp     r0, -1
        jmpc    eq, _ponte_vai_idle         ; Se não restou processo pronto, vai para modo ocioso

        ld      sp, pilha_sistema
        add     sp, -32
        rete                                ; Executa o próximo processo pronto

; ======================================= Handler da Interrupção 1 (Proteção)
; Disparado pela MMU quando o processo tenta escrever em página de código (tipo 1).
meu_handler_violacao_protecao:
        ld      r0, (sp+14)                 ; Lê o IP da instrução infratora
        push    r0                          ; 2º argumento: ip_falta
        ld      r1, sp
        add     r1, 2
        push    r1                          ; 1º argumento: quadro
        call    _f_so_trata_violacao_protecao ; Encerra o processo faltoso e escalona o próximo
        add     sp, 4

        ld      r0, (_g_processo_atual)
        cmp     r0, -1
        jmpc    eq, _ponte_vai_idle

        ld      sp, pilha_sistema
        add     sp, -32
        rete

; ============================================ Trampolim do Relógio (Escalonador)
escalonador_trampolim:
        ld      r0, sp
        push    r0
        call    _f_so_tique_relogio         ; Atualiza relógio, envelhecimento LRU e preempção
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

; ============================================ Trampolim de Chamadas de Sistema
syscall_trampolim:
        ld      r3, pilha_sistema
        add     r3, -32
        push    r2                          ; arg2
        push    r1                          ; arg1
        push    r0                          ; num
        push    r3                          ; quadro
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

; =================================================================== Laço Ocioso
_so_idle_loop:
        ei                                  ; Habilita interrupções enquanto espera E/S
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

; ========================================================= Primitivas de Disco e E/S
; Ponte C -> BIOS para leitura de setor de disco (512 bytes) para um endereço físico da RAM
_f_so_disco_le_setor:
        push    bp
        ld      bp, sp
        ld      r0, (bp+4)                  ; Argumento 1: face (0 ou 1)
        ld      r1, (bp+6)                  ; Argumento 2: trilha (0..39)
        ld      r2, (bp+8)                  ; Argumento 3: setor (0..17)
        ld      r3, (bp+10)                 ; Argumento 4: endereço físico de destino na RAM
        call    bios_disco_le_setor         ; Rotina síncrona de leitura da BIOS
        call    bios_disco_erro             ; Retorna código de erro em r0 (0 = sucesso)
        ld      sp, bp
        pop     bp
        ret

; Ponte C -> BIOS para escrita de um quadro físico (512 bytes) em um setor do disco (swap)
_f_so_disco_escreve_setor:
        push    bp
        ld      bp, sp
        ld      r0, (bp+4)                  ; face
        ld      r1, (bp+6)                  ; trilha
        ld      r2, (bp+8)                  ; setor
        ld      r3, (bp+10)                 ; endereço físico de origem na RAM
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

; Chama rotina da BIOS para imprimir número em hexadecimal (usado nos diagnósticos de exceção)
_f_so_print_hex:
        push    bp
        ld      bp, sp
        ld      r0, (bp+4)
        call    bios_imprime_hex
        ld      sp, bp
        pop     bp
        ret