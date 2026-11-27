#ifndef SO_H
#define SO_H

#define MAX_PROCESSOS               8
#define MAX_PROGRAMAS               8

#define TAM_PAGINA                  512
#define NUM_ENTRADAS_TABELA         256
#define PAGINA_DADOS_OFFSET         128

#define TIPO_AUSENTE                0
#define TIPO_LEITURA                1
#define TIPO_ESCRITA_LIMPA          2
#define TIPO_ESCRITA_MODIF          3

#define MASK_TIPO                   0xC000
#define MASK_ACESSO                 0x2000
#define MASK_QUADRO                 0x1FFF

#define ENTRADA_CODIGO(q)           (0x6000 | ((q) & MASK_QUADRO))
#define ENTRADA_DADOS(q)            (0xE000 | ((q) & MASK_QUADRO))

#define ESC_SIMPLES                 0
#define ESC_CIRCULAR                1
#define ESC_PRIORIDADE              2

#ifndef CONFIG_ESCALONADOR
#define CONFIG_ESCALONADOR          ESC_CIRCULAR
#endif

#define TICKS_POR_CLOCK             10000
#define QUANTUM_PADRAO              4

#ifndef CONFIG_QUANTUM
#define CONFIG_QUANTUM              QUANTUM_PADRAO
#endif

#define MODO_CARGA_COMPLETA         0
#define MODO_POR_DEMANDA            1

#ifndef CONFIG_DEMAND_PAGING
#define CONFIG_DEMAND_PAGING        MODO_POR_DEMANDA
#endif

#define SUBST_FIFO                  0
#define SUBST_LRU                   1

#ifndef CONFIG_SUBST_ALGO
#define CONFIG_SUBST_ALGO           SUBST_LRU
#endif

#ifndef CONFIG_MAX_QUADROS_USUARIO
#define CONFIG_MAX_QUADROS_USUARIO  8
#endif

#define PRIMEIRO_QUADRO_USUARIO     80

#define PROC_LIVRE                  0
#define PROC_PRONTO                 1
#define PROC_EXECUTANDO             2
#define PROC_BLOQUEADO              3
#define PROC_MORTO                  4

#define BLOQ_NENHUM                 0
#define BLOQ_CONSOLE_LE             1
#define BLOQ_ESPERA_PROC            2

#define SO_LE                       1
#define SO_ESCREVE                  2
#define SO_CRIA_PROC                3
#define SO_MATA_PROC                4
#define SO_ESPERA_PROC              5

#define TROCOU_PROCESSO             9999

#define PROG_INIT                   0
#define PROG_COMP_A                 1
#define PROG_COMP_B                 2
#define PROG_IO                     3
#define PROG_MULTIPAGE              4
#define PROG_PROTECAO               5

struct ProgramaDisco {
    int id;
    int setor_inicial;
    int n_paginas_codigo;
    char nome[16];
};

struct QuadroInfo {
    int ocupado;
    int pid_dono;
    int proc_slot;
    int pag_virtual;
    int eh_dados;
    int ordem_insercao;
    int idade;
};

struct Metricas {
    int n_processos_criados;
    int tempo_total;
    int tempo_ocioso;
    int n_preempcoes_total;
    int n_faltas_pagina_total;
    int n_substituicoes_total;
    int n_escritas_disco_total;
    int n_interrupcoes[16];
};

struct Processo {
    int pid;
    int estado;
    int bloqueado_por;
    int esperando_pid;
    int prioridade;
    int quadro[16];

    int prog_id;
    int n_paginas_codigo;
    int n_paginas_dados;
    int *tabela_paginas;
    int quadro_dados;

    int faltas_pagina;
    int t_criacao;
    int t_termino;
    int n_preempcoes;
    int vezes_pronto;
    int vezes_bloqueado;
    int vezes_executando;
    int tempo_pronto;
    int tempo_bloqueado;
    int tempo_executando;
    int t_ultimo_estado;
    int t_desbloqueou;
    int soma_tempo_resposta;
    int n_respostas;
};

void so_inicializa(int *quadro_boot);
void so_trata_pendencias(void);
void so_tique_relogio(int *quadro);
int  so_trata_syscall(int *quadro, int num, int arg1, int arg2);
int  so_trata_pagina_ausente(int *quadro, int ip_falta);
void so_trata_violacao_protecao(int *quadro, int ip_falta);
void so_restaura_atual(int *quadro_destino);
void so_imprime_relatorio(void);

int  so_obtem_relogio_cont(void);
void so_escreve_caractere(int c);
void so_halt(void);
int  bios_console_disponivel(void);
int  bios_console_le(void);
int  so_disco_le_setor(int face, int trilha, int setor, int end_destino);
int  so_disco_escreve_setor(int face, int trilha, int setor, int end_fonte);

void so_puts(char *s);
void so_nova_linha(void);
void so_print_str(char *s);
void so_print_dec(int v);
void so_print_hex(int v);

#endif
