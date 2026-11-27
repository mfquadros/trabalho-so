_f_so_le:
        push    bp
        ld      bp, sp
        ld      r0, 1
        trap    7
        ld      sp, bp
        pop     bp
        ret

_f_so_escreve:
        push    bp
        ld      bp, sp
        ld      r0, 2
        ld      r1, (bp+4)
        trap    7
        ld      sp, bp
        pop     bp
        ret

_f_so_cria_proc:
        push    bp
        ld      bp, sp
        ld      r0, 3
        ld      r1, (bp+4)
        trap    7
        ld      sp, bp
        pop     bp
        ret

_f_so_mata_proc:
        push    bp
        ld      bp, sp
        ld      r0, 4
        ld      r1, (bp+4)
        trap    7
        ld      sp, bp
        pop     bp
        ret

_f_so_espera_proc:
        push    bp
        ld      bp, sp
        ld      r0, 5
        ld      r1, (bp+4)
        trap    7
        ld      sp, bp
        pop     bp
        ret

_f_putchar:
        push    bp
        ld      bp, sp
        ld      r0, 2
        ld      r1, (bp+4)
        trap    7
        ld      sp, bp
        pop     bp
        ret

_f_getchar:
        push    bp
        ld      bp, sp
        ld      r0, 1
        trap    7
        ld      sp, bp
        pop     bp
        ret
