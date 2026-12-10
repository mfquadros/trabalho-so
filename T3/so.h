#ifndef SO_H
#define SO_H

#define MAX_PROCESSOS               8      // Máximo de processos simultâneos na tabela
#define MAX_PROGRAMAS               8      // Máximo de binários catalogados no disco simulado

// Parâmetros da MMU do processador Mancha
#define TAM_PAGINA                  512    // Tamanho fixo de página/quadro em hardware (9 bits de deslocamento)
#define NUM_ENTRADAS_TABELA         256    // Tabela de páginas por processo: 256 entradas de 2 bytes (512 bytes)
#define PAGINA_DADOS_OFFSET         128    // Entradas 0..127 = código; Entradas 128..255 = dados/pilha

// Tipos de permissão codificados nos 2 bits mais altos (bits 15..14) de cada entrada da tabela
#define TIPO_AUSENTE                0      // Página não mapeada (acesso dispara Interrupção 5)
#define TIPO_LEITURA                1      // Página de código somente leitura (escrita dispara Interrupção 1)
#define TIPO_ESCRITA_LIMPA          2      // Página de leitura/escrita ainda não modificada
#define TIPO_ESCRITA_MODIF          3      // Página de dados modificada (exige gravação em swap ao expulsar)

// Máscaras de bits da entrada de 16 bits: [tipo (2b) | acesso (1b) | quadro físico (13b)]
#define MASK_TIPO                   0xC000 // Isola bits 15..14 (tipo)
#define MASK_ACESSO                 0x2000 // Isola bit 13 (ligado pela MMU ao acessar a página; usado no LRU)
#define MASK_QUADRO                 0x1FFF // Isola bits 12..0 (número do quadro físico na RAM)

// Macros para montar entradas prontas da tabela de páginas:
#define ENTRADA_CODIGO(q)           (0x6000 | ((q) & MASK_QUADRO)) // Tipo 1 (01) + Acesso 1 (1) = 0x6000
#define ENTRADA_DADOS(q)            (0xE000 | ((q) & MASK_QUADRO)) // Tipo 3 (11) + Acesso 1 (1) = 0xE000

// Políticas de escalonamento (herdadas do T2)
#define ESC_SIMPLES                 0
#define ESC_CIRCULAR                1
#define ESC_PRIORIDADE              2

#ifndef CONFIG_ESCALONADOR
#define CONFIG_ESCALONADOR          ESC_CIRCULAR
#endif

#define TICKS_POR_CLOCK             10000  // 10.000 instruções por tique de relógio
#define QUANTUM_PADRAO              4      // Quantum = 4 tiques (40.000 instruções)

#ifndef CONFIG_QUANTUM
#define CONFIG_QUANTUM              QUANTUM_PADRAO
#endif

// Modos de paginação (Parte I vs Partes II/III)
#define MODO_CARGA_COMPLETA         0      // Parte I: carrega todo o código do disco na criação do processo
#define MODO_POR_DEMANDA            1      // Partes II/III: carrega páginas de código apenas sob falta (Int 5)

#ifndef CONFIG_DEMAND_PAGING
#define CONFIG_DEMAND_PAGING        MODO_POR_DEMANDA
#endif

// Algoritmos de substituição de páginas (Parte III)
#define SUBST_FIFO                  0      // Expulsa a página carregada há mais tempo
#define SUBST_LRU                   1      // Expulsa a página menos recentemente usada (aging de 16 bits)

#ifndef CONFIG_SUBST_ALGO
#define CONFIG_SUBST_ALGO           SUBST_LRU
#endif

// Limite artificial de quadros físicos disponíveis para processos de usuário (testado de 4 a 24)
#ifndef CONFIG_MAX_QUADROS_USUARIO
#define CONFIG_MAX_QUADROS_USUARIO  8
#endif

#ifndef CONFIG_TESTE_SEGFAULT
#define CONFIG_TESTE_SEGFAULT       0
#endif

// Quadros 0...79 (40 KB) ficam reservados para BIOS, vetor, kernel e tabelas de páginas
#define PRIMEIRO_QUADRO_USUARIO     80

// Estados e motivos de bloqueio do processo
#define PROC_LIVRE                  0
#define PROC_PRONTO                 1
#define PROC_EXECUTANDO             2
#define PROC_BLOQUEADO              3
#define PROC_MORTO                  4

#define BLOQ_NENHUM                 0
#define BLOQ_CONSOLE_LE             1
#define BLOQ_ESPERA_PROC            2

// Códigos das chamadas de sistema (syscalls)
#define SO_LE                       1
#define SO_ESCREVE                  2
#define SO_CRIA_PROC                3
#define SO_MATA_PROC                4
#define SO_ESPERA_PROC              5

#define TROCOU_PROCESSO             9999

/*
 * prog_id (0..6): índice do programa no catálogo do disco (tabela_programas).
 * NÃO é o PID! PIDs são atribuídos em série na criação, começando em 1 (init).
 * Coincidência de namespaces: PROG_PROTECAO=5 é prog_id (no batch padrão recebe PID 7);
 * PID 5 é proc_io; SO_ESPERA_PROC=5 é o número da syscall.
 */
#define PROG_INIT                   0
#define PROG_COMP_A                 1
#define PROG_COMP_B                 2
#define PROG_IO                     3
#define PROG_MULTIPAGE              4
#define PROG_PROTECAO               5
#define PROG_SEGFAULT               6

// Descritor de um programa armazenado no disco
struct ProgramaDisco {
    int id;                        // Identificador do programa (PROG_*)
    int setor_inicial;             // Primeiro setor linear onde o binário está gravado no disco
    int n_paginas_codigo;          // Quantidade de páginas de 512 bytes que o código ocupa
    char nome[16];                 // Nome curto para exibição no relatório
};

// Metadados de cada quadro físico administrado pelo gerenciador de memória
struct QuadroInfo {
    int ocupado;                   // 1 se o quadro está alocado a algum processo; 0 se livre
    int pid_dono;                  // PID do processo proprietário do quadro
    int proc_slot;                 // Índice (0..7) do processo proprietário na tab_processos
    int pag_virtual;               // Número da página virtual mapeada neste quadro
    int eh_dados;                  // 1 se é quadro de dados/pilha (não pode ser expulso); 0 se é código
    int ordem_insercao;            // Carimbo cronológico crescente usado pelo algoritmo FIFO
    int idade;                     // Contador de 16 bits usado pelo algoritmo LRU por envelhecimento
};

// Métricas globais do sistema (inclui contadores de faltas de página, substituições e disco)
struct Metricas {
    int n_processos_criados;
    int tempo_total;
    int tempo_ocioso;
    int n_preempcoes_total;
    int n_faltas_pagina_total;     // Total de faltas de página legítimas atendidas
    int n_substituicoes_total;     // Total de vezes que um quadro ocupado precisou ser expulso
    int n_escritas_disco_total;    // Total de páginas sujas gravadas na área de swap do disco
    int n_falhas_seg;              // Total de falhas de segmentação (Int 5 ilegal ou em dados)
    int n_interrupcoes[16];
};

// PCB (Process Control Block) estendido com suporte à paginação
struct Processo {
    int pid;
    int estado;
    int bloqueado_por;
    int esperando_pid;
    int prioridade;
    int quadro[16];                // quadro[12] guarda o registrador supervisor s4 (pt = tabela de páginas)

    int prog_id;                   // Programa em disco que originou este processo
    int n_paginas_codigo;          // Limite de páginas válidas de código (para detectar acesso ilegal)
    int n_paginas_dados;           // Quantidade de páginas de dados alocadas (padrão = 1)
    int *tabela_paginas;           // Ponteiro para as 256 entradas da tabela de páginas deste processo
    int quadro_dados;              // Índice do quadro físico fixo de dados/pilha

    int faltas_pagina;             // Contador individual de faltas de página deste processo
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

// Funções do kernel em C
void so_inicializa(int *quadro_boot);
void so_trata_pendencias(void);
void so_tique_relogio(int *quadro);
int  so_trata_syscall(int *quadro, int num, int arg1, int arg2);
int  so_trata_pagina_ausente(int *quadro, int ip_falta);
void so_trata_violacao_protecao(int *quadro, int ip_falta);
void so_restaura_atual(int *quadro_destino);
void so_imprime_relatorio(void);

// Funções de ponte assembly (hardware/BIOS)
int  so_obtem_relogio_cont(void);
void so_escreve_caractere(int c);
void so_halt(void);
int  bios_console_disponivel(void);
int  bios_console_le(void);
int  so_disco_le_setor(int face, int trilha, int setor, int end_destino);
int  so_disco_escreve_setor(int face, int trilha, int setor, int end_fonte);

// Funções auxiliares de saída
void so_puts(char *s);
void so_nova_linha(void);
void so_print_str(char *s);
void so_print_dec(int v);
void so_print_hex(int v);

#endif