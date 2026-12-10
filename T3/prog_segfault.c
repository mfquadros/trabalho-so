#include "u_lib.h"

void main_segfault(void)
{
    int *ptr_invalido;
    int val;

    so_escreve('['); so_escreve('S'); so_escreve('E'); so_escreve('G'); so_escreve('F'); so_escreve(']'); so_escreve(' ');
    ptr_invalido = (int *) 0x0400;
    val = *ptr_invalido;
    (void) val;

    so_escreve('E'); so_escreve('R'); so_escreve('R'); so_escreve('\n');
    so_mata_proc(0);
}
