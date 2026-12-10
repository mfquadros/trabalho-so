#include "u_lib.h"

void print_rotulo_init(void);
void print_pid(int val);

/* main_init: Primeiro e último processo: cria os 6 filhos, espera todos com SO_ESPERA_PROC e imprime o relatório final. */
void main_init(void)
{
    int pid_a1;
    int pid_a2;
    int pid_b;
    int pid_io;
    int pid_multi;
    int pid_prot;
    int res;

    so_escreve('\n');
    print_rotulo_init();
    so_escreve('I'); so_escreve('N'); so_escreve('I'); so_escreve('C'); so_escreve('I'); so_escreve('O'); so_escreve('\n');

    pid_a1 = so_cria_proc(PROG_COMP_A);     /* prog_id=1 -> recebe PID 2 no batch padrão */
    print_rotulo_init();
    so_escreve('A'); so_escreve('1'); so_escreve(':'); print_pid(pid_a1); so_escreve('\n');

    pid_a2 = so_cria_proc(PROG_COMP_A);     /* prog_id=1 -> recebe PID 3 no batch padrão */
    print_rotulo_init();
    so_escreve('A'); so_escreve('2'); so_escreve(':'); print_pid(pid_a2); so_escreve('\n');

    pid_b = so_cria_proc(PROG_COMP_B);      /* prog_id=2 -> recebe PID 4 no batch padrão */
    print_rotulo_init();
    so_escreve('B'); so_escreve(':'); print_pid(pid_b); so_escreve('\n');

    pid_io = so_cria_proc(PROG_IO);         /* prog_id=3 -> recebe PID 5 no batch padrão */
    print_rotulo_init();
    so_escreve('I'); so_escreve('O'); so_escreve(':'); print_pid(pid_io); so_escreve('\n');

    pid_multi = so_cria_proc(PROG_MULTIPAGE); /* prog_id=4 -> recebe PID 6 no batch padrão */
    print_rotulo_init();
    so_escreve('M'); so_escreve(':'); print_pid(pid_multi); so_escreve('\n');

    pid_prot = so_cria_proc(PROG_PROTECAO); /* prog_id=5 -> recebe PID 7 no batch padrão */
    print_rotulo_init();
    so_escreve('P'); so_escreve(':'); print_pid(pid_prot); so_escreve('\n');

    print_rotulo_init(); so_escreve('E'); so_escreve('s'); so_escreve('p'); so_escreve('\n');

    res = so_espera_proc(pid_a1);
    res = so_espera_proc(pid_a2);
    res = so_espera_proc(pid_b);
    res = so_espera_proc(pid_io);
    res = so_espera_proc(pid_multi);
    res = so_espera_proc(pid_prot);

    res = so_espera_proc(1);
    (void) res;
    res = so_espera_proc(99);
    (void) res;

    print_rotulo_init(); so_escreve('F'); so_escreve('I'); so_escreve('M'); so_escreve('\n');
    so_mata_proc(0);
}

void print_rotulo_init(void)
{
    so_escreve('['); so_escreve('I'); so_escreve('N'); so_escreve('I'); so_escreve('T'); so_escreve(']'); so_escreve(' ');
}

void print_pid(int val)
{
    so_escreve(val + '0');
}
