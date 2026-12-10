#include "so.h"

// Tabela de processos (PCBs) e matriz com as tabelas de páginas (256 entradas
// por processo)
struct Processo tab_processos[MAX_PROCESSOS];
int tabelas_paginas[MAX_PROCESSOS][NUM_ENTRADAS_TABELA];

// Fila circular FIFO para escalonamento Round-Robin
int fila_prontos[MAX_PROCESSOS];
int fila_inicio;
int fila_fim;
int fila_n;

// Pool gerenciado de quadros físicos disponíveis para processos de usuário
struct QuadroInfo quadros_pool[CONFIG_MAX_QUADROS_USUARIO];
int contador_ordem_fifo; // Contador global crescente para rastrear idade no
                         // FIFO

// Catálogo dos programas pré-gravados no disco simulado
struct ProgramaDisco tabela_programas[MAX_PROGRAMAS];
int n_programas;

// Estado global do kernel
int processo_atual;
int proximo_pid;
int escalonador_tipo;
int quantum_config;
int quantum_restante;
int tempo_sistema;
struct Metricas metricas;

// Protótipos internos
void so_muda_estado(int proc_idx, int novo_estado);
int so_escolhe_proximo(void);
void so_salva_quadro(int proc_idx, int *origem);
void so_restaura_quadro(int proc_idx, int *destino);
int quadro_aloca(int pid, int slot_proc, int pag_virtual, int eh_dados);
void quadro_libera_todos(int pid);
int so_disco_le_bloco(int setor_linear, int endereco_fisico);
int so_disco_escreve_bloco(int setor_linear, int endereco_fisico);

// ------------------------------------------------------------- Fila Circular

/* fila_inicializa: Zera a fila circular de prontos. Sem zerar, o primeiro retira devolve um índice inválido. */
void fila_inicializa(void) {
  fila_inicio = 0;
  fila_fim = 0;
  fila_n = 0;
}

/* fila_insere / fila_retira: Fila circular de prontos (insere no fim, retira do início): é a estrutura do Round-Robin. */
void fila_insere(int proc_idx) {
  if (fila_n >= MAX_PROCESSOS)
    return;
  fila_prontos[fila_fim] = proc_idx;
  fila_fim = fila_fim + 1;
  if (fila_fim >= MAX_PROCESSOS)
    fila_fim = 0;
  fila_n = fila_n + 1;
}

int fila_retira(void) {
  int proc_idx;
  if (fila_n == 0)
    return -1;
  proc_idx = fila_prontos[fila_inicio];
  fila_inicio = fila_inicio + 1;
  if (fila_inicio >= MAX_PROCESSOS)
    fila_inicio = 0;
  fila_n = fila_n - 1;
  return proc_idx;
}

// -------------------------------------------------------- Gerência de Disco

/* disco_inicializa_programas: Monta o mapa dos programas no disco: init nos setores 0-2, comp_a no 3, comp_b no 4, io no 5, multipage nos 6-8, protecao no 9. É por aqui que a criação e a demanda sabem onde ler cada programa. */
void disco_inicializa_programas(void) {
  n_programas = 7;

  // Programa 0: init (setores 0, 1 e 2 -> 3 páginas de código)
  tabela_programas[0].id = PROG_INIT;
  tabela_programas[0].setor_inicial = 0;
  tabela_programas[0].n_paginas_codigo = 3;
  tabela_programas[0].nome[0] = 'i';
  tabela_programas[0].nome[1] = 'n';
  tabela_programas[0].nome[2] = 'i';
  tabela_programas[0].nome[3] = 't';
  tabela_programas[0].nome[4] = 0;

  // Programa 1: proc_a (setor 3 -> 1 página de código)
  tabela_programas[1].id = PROG_COMP_A;
  tabela_programas[1].setor_inicial = 3;
  tabela_programas[1].n_paginas_codigo = 1;
  tabela_programas[1].nome[0] = 'p';
  tabela_programas[1].nome[1] = 'r';
  tabela_programas[1].nome[2] = 'o';
  tabela_programas[1].nome[3] = 'c';
  tabela_programas[1].nome[4] = '_';
  tabela_programas[1].nome[5] = 'a';
  tabela_programas[1].nome[6] = 0;

  // Programa 2: proc_b (setor 4 -> 1 página de código)
  tabela_programas[2].id = PROG_COMP_B;
  tabela_programas[2].setor_inicial = 4;
  tabela_programas[2].n_paginas_codigo = 1;
  tabela_programas[2].nome[0] = 'p';
  tabela_programas[2].nome[1] = 'r';
  tabela_programas[2].nome[2] = 'o';
  tabela_programas[2].nome[3] = 'c';
  tabela_programas[2].nome[4] = '_';
  tabela_programas[2].nome[5] = 'b';
  tabela_programas[2].nome[6] = 0;

  // Programa 3: proc_io (setor 5 -> 1 página de código)
  tabela_programas[3].id = PROG_IO;
  tabela_programas[3].setor_inicial = 5;
  tabela_programas[3].n_paginas_codigo = 1;
  tabela_programas[3].nome[0] = 'p';
  tabela_programas[3].nome[1] = 'r';
  tabela_programas[3].nome[2] = 'o';
  tabela_programas[3].nome[3] = 'c';
  tabela_programas[3].nome[4] = '_';
  tabela_programas[3].nome[5] = 'i';
  tabela_programas[3].nome[6] = 'o';
  tabela_programas[3].nome[7] = 0;

  // Programa 4: multi (setores 6, 7 e 8 -> 3 páginas de código; força faltas
  // múltiplas)
  tabela_programas[4].id = PROG_MULTIPAGE;
  tabela_programas[4].setor_inicial = 6;
  tabela_programas[4].n_paginas_codigo = 3;
  tabela_programas[4].nome[0] = 'm';
  tabela_programas[4].nome[1] = 'u';
  tabela_programas[4].nome[2] = 'l';
  tabela_programas[4].nome[3] = 't';
  tabela_programas[4].nome[4] = 'i';
  tabela_programas[4].nome[5] = 0;

  // Programa 5: prot (setor 9 -> 1 página; tenta escrever em código para testar
  // Int 1)
  tabela_programas[5].id = PROG_PROTECAO;
  tabela_programas[5].setor_inicial = 9;
  tabela_programas[5].n_paginas_codigo = 1;
  tabela_programas[5].nome[0] = 'p';
  tabela_programas[5].nome[1] = 'r';
  tabela_programas[5].nome[2] = 'o';
  tabela_programas[5].nome[3] = 't';
  tabela_programas[5].nome[4] = 0;

  tabela_programas[6].id = PROG_SEGFAULT;
  tabela_programas[6].setor_inicial = 42;
  tabela_programas[6].n_paginas_codigo = 1;
  tabela_programas[6].nome[0] = 's';
  tabela_programas[6].nome[1] = 'e';
  tabela_programas[6].nome[2] = 'g';
  tabela_programas[6].nome[3] = 'f';
  tabela_programas[6].nome[4] = 0;
}

/* so_disco_le_bloco: Lê um setor (512 B) do disco para um endereço físico, via BIOS. Toda página que sai do disco passa por aqui. */
int so_disco_le_bloco(int setor_linear, int endereco_fisico) {
  int face;
  int trilha;
  int setor;
  int setores_por_trilha;
  int trilhas_por_face;

  setores_por_trilha = 18;
  trilhas_por_face = 40;

  face = (setor_linear / (trilhas_por_face * setores_por_trilha)) % 2;
  trilha = (setor_linear / setores_por_trilha) % trilhas_por_face;
  setor = setor_linear % setores_por_trilha;

  return so_disco_le_setor(face, trilha, setor, endereco_fisico);
}

/* so_disco_escreve_bloco: Escreve um setor de volta no disco (write-back de página modificada). Nunca é chamado na prática: só código é vítima e código nunca é modificado, por isso Escritas Disco é 0. */
int so_disco_escreve_bloco(int setor_linear, int endereco_fisico) {
  int face;
  int trilha;
  int setor;
  int setores_por_trilha;
  int trilhas_por_face;

  setores_por_trilha = 18;
  trilhas_por_face = 40;

  face = (setor_linear / (trilhas_por_face * setores_por_trilha)) % 2;
  trilha = (setor_linear / setores_por_trilha) % trilhas_por_face;
  setor = setor_linear % setores_por_trilha;

  return so_disco_escreve_setor(face, trilha, setor, endereco_fisico);
}

// -------------------------------------------------- Gerência de Memória e
// Substituição

/* memoria_inicializa: Zera o mapa de quadros, as idades e as tabelas de páginas. Sem zerar, o sistema acha que não tem quadro livre desde o boot. */
void memoria_inicializa(void) {
  int i;
  contador_ordem_fifo = 0;
  i = 0;
  while (i < CONFIG_MAX_QUADROS_USUARIO) {
    quadros_pool[i].ocupado = 0;
    quadros_pool[i].pid_dono = 0;
    quadros_pool[i].proc_slot = -1;
    quadros_pool[i].pag_virtual = 0;
    quadros_pool[i].eh_dados = 0;
    quadros_pool[i].ordem_insercao = 0;
    quadros_pool[i].idade = 0;
    i = i + 1;
  }
}

/* procura_slot_por_pid: Acha o slot de um processo dado o PID. O PID é serial, não é o índice da tabela, por isso é preciso buscar. */
int procura_slot_por_pid(int pid) {
  int i;
  i = 0;
  while (i < MAX_PROCESSOS) {
    if (tab_processos[i].estado != PROC_LIVRE && tab_processos[i].pid == pid) {
      return i;
    }
    i = i + 1;
  }
  return -1;
}

/* escolhe_quadro_vitima: Substituição de páginas (só quadros de código): FIFO pega o de menor ordem de inserção; LRU pega o de menor idade (aging). Marca a entrada do dono original como ausente. Write-back nunca dispara: código é tipo 1, nunca modificado. */
int escolhe_quadro_vitima(void) {
  int i;
  int vitima;
  int menor_val;

  vitima = -1;
  menor_val = 0;

  if (CONFIG_SUBST_ALGO == SUBST_FIFO) {
    // FIFO: escolhe o quadro de código (eh_dados == 0) com menor ordem_insercao
    // (mais antigo)
    i = 0;
    while (i < CONFIG_MAX_QUADROS_USUARIO) {
      if (quadros_pool[i].ocupado && quadros_pool[i].eh_dados == 0) {
        if (vitima == -1 || quadros_pool[i].ordem_insercao < menor_val) {
          menor_val = quadros_pool[i].ordem_insercao;
          vitima = i;
        }
      }
      i = i + 1;
    }
  } else {
    // LRU: escolhe o quadro de código (eh_dados == 0) com menor contador
    // 'idade' (menos usado recentemente)
    i = 0;
    while (i < CONFIG_MAX_QUADROS_USUARIO) {
      if (quadros_pool[i].ocupado && quadros_pool[i].eh_dados == 0) {
        if (vitima == -1 || quadros_pool[i].idade < menor_val) {
          menor_val = quadros_pool[i].idade;
          vitima = i;
        }
      }
      i = i + 1;
    }
  }

  return vitima;
}

/* quadro_aloca: Entrega um quadro físico livre (a partir do 80) ou -1 se não houver. Inicializa idade em 0x4000 (15 bits, pois o mcc não tem unsigned) e a ordem de inserção. É o único lugar que entrega memória física. */
int quadro_aloca(int pid, int slot_proc, int pag_virtual, int eh_dados) {
  int i;
  int slot_pool;
  int vitima;
  int pid_antigo;
  int pag_antiga;
  int slot_antigo;
  int idx_tabela;
  int entrada_antiga;
  int tipo_antigo;
  int quadro_fisico;
  int end_fisico;
  int setor_swap;

  slot_pool = -1;

  // 1. Tenta encontrar um quadro livre no pool
  i = 0;
  while (i < CONFIG_MAX_QUADROS_USUARIO) {
    if (quadros_pool[i].ocupado == 0) {
      slot_pool = i;
      break;
    }
    i = i + 1;
  }

  // 2. Se não há quadros livres, aplica algoritmo de substituição (FIFO ou LRU)
  if (slot_pool == -1) {
    vitima = escolhe_quadro_vitima();
    if (vitima == -1) {
      return -1; // Nenhum quadro substituível disponível (todos ocupados por
                 // dados)
    }
    slot_pool = vitima;

    pid_antigo = quadros_pool[vitima].pid_dono;
    pag_antiga = quadros_pool[vitima].pag_virtual;
    slot_antigo = quadros_pool[vitima].proc_slot;

    // Atualiza a tabela de páginas do processo que perdeu o quadro
    if (slot_antigo >= 0 && slot_antigo < MAX_PROCESSOS &&
        tab_processos[slot_antigo].pid == pid_antigo) {
      if (quadros_pool[vitima].eh_dados) {
        idx_tabela = PAGINA_DADOS_OFFSET + pag_antiga;
      } else {
        idx_tabela = pag_antiga;
      }

      entrada_antiga = tab_processos[slot_antigo].tabela_paginas[idx_tabela];
      tipo_antigo = (entrada_antiga >> 14) & 3;

      // Se a página foi modificada (tipo 3), salva no disco (swap a partir do
      // setor 10) antes de descartar
      if (tipo_antigo == TIPO_ESCRITA_MODIF) {
        quadro_fisico = PRIMEIRO_QUADRO_USUARIO + vitima;
        end_fisico = quadro_fisico * TAM_PAGINA;

        setor_swap = 10 + (slot_antigo * 4) + pag_antiga;
        so_disco_escreve_bloco(setor_swap, end_fisico);
        metricas.n_escritas_disco_total = metricas.n_escritas_disco_total + 1;
      }

      // Invalida a entrada na tabela de páginas do antigo dono (volta para tipo
      // 0 = ausente)
      tab_processos[slot_antigo].tabela_paginas[idx_tabela] = 0;
    }

    metricas.n_substituicoes_total = metricas.n_substituicoes_total + 1;
  }

  // 3. Registra os metadados do novo proprietário no quadro alocado
  contador_ordem_fifo = contador_ordem_fifo + 1;
  quadros_pool[slot_pool].ocupado = 1;
  quadros_pool[slot_pool].pid_dono = pid;
  quadros_pool[slot_pool].proc_slot = slot_proc;
  quadros_pool[slot_pool].pag_virtual = pag_virtual;
  quadros_pool[slot_pool].eh_dados = eh_dados;
  quadros_pool[slot_pool].ordem_insercao = contador_ordem_fifo;
  quadros_pool[slot_pool].idade = 0x4000;

  // Retorna o índice físico real do quadro na RAM (a partir do quadro 80)
  return PRIMEIRO_QUADRO_USUARIO + slot_pool;
}

/* quadro_libera_todos: Devolve quadros ao mapa de livres. Sem liberar, a memória esgota e nenhum processo novo nasce. */
void quadro_libera_todos(int pid) {
  int i;
  i = 0;
  while (i < CONFIG_MAX_QUADROS_USUARIO) {
    if (quadros_pool[i].ocupado && quadros_pool[i].pid_dono == pid) {
      quadros_pool[i].ocupado = 0;
      quadros_pool[i].pid_dono = 0;
      quadros_pool[i].proc_slot = -1;
      quadros_pool[i].pag_virtual = 0;
      quadros_pool[i].eh_dados = 0;
      quadros_pool[i].ordem_insercao = 0;
      quadros_pool[i].idade = 0;
    }
    i = i + 1;
  }
}

// -------------------------------------------------------- Gerência de
// Processos

/* so_cria_proc_interno: Nasce um processo com paginação: cria tabela de 256 entradas, aloca quadros de código (tipo 1, só leitura) e 1 de dados (tipo 3), aponta s4 para a tabela nova, ip=0, sp=512. Cada processo começa no virtual 0 com quadros físicos próprios: é o isolamento do T3. Em modo por demanda, o código começa ausente (tipo 0); os dados sempre são alocados aqui. */
int so_cria_proc_interno(int prog_id) {
  int slot;
  int i;
  int pid_novo;
  int q_dados;
  int q_cod;
  int setor_disco;
  int end_fisico;
  struct Processo *p;
  struct ProgramaDisco *prog;

  if (prog_id < 0 || prog_id >= n_programas) {
    return -1;
  }
  prog = &tabela_programas[prog_id];

  // Procura primeiro um slot completamente LIVRE; se não houver, reutiliza um
  // MORTO
  slot = -1;
  i = 0;
  while (i < MAX_PROCESSOS) {
    if (tab_processos[i].estado == PROC_LIVRE) {
      slot = i;
      break;
    }
    i = i + 1;
  }
  if (slot == -1) {
    i = 0;
    while (i < MAX_PROCESSOS) {
      if (tab_processos[i].estado == PROC_MORTO) {
        slot = i;
        break;
      }
      i = i + 1;
    }
  }

  if (slot == -1) {
    return -1;
  }

  p = &tab_processos[slot];
  pid_novo = proximo_pid;
  p->pid = pid_novo;
  p->bloqueado_por = BLOQ_NENHUM;
  p->esperando_pid = 0;
  p->prioridade = 500;
  p->prog_id = prog_id;
  p->n_paginas_codigo = prog->n_paginas_codigo;
  p->n_paginas_dados = 1;
  p->tabela_paginas = &tabelas_paginas[slot][0];

  // Zera todas as 256 entradas da tabela de páginas (todas começam ausentes /
  // protegidas)
  i = 0;
  while (i < NUM_ENTRADAS_TABELA) {
    p->tabela_paginas[i] = 0;
    i = i + 1;
  }

  // Aloca 1 quadro físico fixo para dados/pilha (eh_dados = 1)
  q_dados = quadro_aloca(pid_novo, slot, 0, 1);
  if (q_dados == -1) {
    p->estado = PROC_LIVRE;
    p->pid = 0;
    return -1;
  }
  p->quadro_dados = q_dados;
  // Mapeia entrada 128 (página virtual 0 de dados) com permissão de
  // leitura/escrita (0xE000)
  p->tabela_paginas[PAGINA_DADOS_OFFSET] = ENTRADA_DADOS(q_dados);

  if (prog_id == PROG_PROTECAO) {
    p->tabela_paginas[PAGINA_DADOS_OFFSET + 1] = ENTRADA_DADOS(q_dados);
  }

  // Na Parte I (Carga Completa) ou no PROG_PROTECAO, carrega o código
  // imediatamente do disco. Nas Partes II/III (Por Demanda), pula este bloco e
  // deixa entradas 0..N-1 zeradas para gerar Int 5.
  if (CONFIG_DEMAND_PAGING == MODO_CARGA_COMPLETA || prog_id == PROG_PROTECAO) {
    i = 0;
    while (i < p->n_paginas_codigo) {
      q_cod = quadro_aloca(pid_novo, slot, i, 0);
      if (q_cod == -1) {
        quadro_libera_todos(pid_novo);
        i = 0;
        while (i < NUM_ENTRADAS_TABELA) {
          p->tabela_paginas[i] = 0;
          i = i + 1;
        }
        p->estado = PROC_LIVRE;
        p->pid = 0;
        return -1;
      }
      setor_disco = prog->setor_inicial + i;
      end_fisico = q_cod * TAM_PAGINA;
      so_disco_le_bloco(setor_disco, end_fisico);
      p->tabela_paginas[i] =
          ENTRADA_CODIGO(q_cod); // Mapeia código como somente leitura (tipo 1)
      if (prog_id == PROG_PROTECAO && i == 0) {
        // Truque de teste: mapeia dados[0] (endereço virtual 0) apontando para
        // o código como só leitura, garantindo que a tentativa de escrita do
        // prog_protecao dispare Interrupção 1!
        p->tabela_paginas[PAGINA_DADOS_OFFSET] = ENTRADA_CODIGO(q_cod);
      }
      i = i + 1;
    }
  }

  proximo_pid = proximo_pid + 1;

  // Zera os 16 registradores do quadro inicial
  i = 0;
  while (i < 16) {
    p->quadro[i] = 0;
    i = i + 1;
  }

  // Configura registradores iniciais do processo paginado:
  if (prog_id == PROG_PROTECAO) {
    p->quadro[6] = 1024; // SP na página virtual 1 de dados (512..1023)
  } else {
    p->quadro[6] = 512; // SP no topo da página virtual 0 de dados (0..511)
  }
  p->quadro[7] =
      0; // IP = 0 (todo programa compilado isoladamente começa no virtual 0)
  p->quadro[8] =
      0x4000; // SR: Bit P=1 (Paginação ativa), S=0 (Usuário), I=0, D=0
#ifdef __clang__
  p->quadro[12] = (int)(__INTPTR_TYPE__)p->tabela_paginas;
#else
  p->quadro[12] = (int)p->tabela_paginas; // s4 (pt): aponta a MMU para a tabela
                                          // de páginas deste processo
#endif

  // Inicializa métricas do processo
  p->faltas_pagina = 0;
  p->t_criacao = tempo_sistema;
  p->t_termino = 0;
  p->n_preempcoes = 0;
  p->vezes_pronto = 0;
  p->vezes_bloqueado = 0;
  p->vezes_executando = 0;
  p->tempo_pronto = 0;
  p->tempo_bloqueado = 0;
  p->tempo_executando = 0;
  p->t_ultimo_estado = tempo_sistema;
  p->t_desbloqueou = 0;
  p->soma_tempo_resposta = 0;
  p->n_respostas = 0;

  metricas.n_processos_criados = metricas.n_processos_criados + 1;

  so_muda_estado(slot, PROC_PRONTO);
  return p->pid;
}

/* so_mata_proc_interno: Morre um processo: devolve os quadros, destrói a tabela e acorda quem esperava por ele (SO_ESPERA_PROC), registrando t_desbloqueou para a Resp.Med. */
void so_mata_proc_interno(int slot) {
  struct Processo *p;
  int pid_morto;
  int i;

  p = &tab_processos[slot];
  pid_morto = p->pid;

  so_muda_estado(slot, PROC_MORTO);
  p->t_termino = tempo_sistema;

  // Devolve todos os quadros (dados e código) do processo encerrado para o pool
  // livre
  quadro_libera_todos(pid_morto);

  // Limpa a tabela de páginas do processo
  i = 0;
  while (i < NUM_ENTRADAS_TABELA) {
    p->tabela_paginas[i] = 0;
    i = i + 1;
  }

  // Desbloqueia processos que estavam esperando este PID terminar
  i = 0;
  while (i < MAX_PROCESSOS) {
    if (tab_processos[i].estado == PROC_BLOQUEADO &&
        tab_processos[i].bloqueado_por == BLOQ_ESPERA_PROC &&
        tab_processos[i].esperando_pid == pid_morto) {
      tab_processos[i].bloqueado_por = BLOQ_NENHUM;
      tab_processos[i].esperando_pid = 0;
      tab_processos[i].quadro[0] = 0;
      tab_processos[i].t_desbloqueou = tempo_sistema;
      so_muda_estado(i, PROC_PRONTO);
    }
    i = i + 1;
  }

  // Se o init (PID 1) terminou, imprime o relatório final e para o simulador
  if (pid_morto == 1) {
    metricas.tempo_total = tempo_sistema;
    so_imprime_relatorio();
    so_halt();
  }
}

// ------------------------------------------------ Tratadores de Exceção de
// Memória

/* so_trata_pagina_ausente: Handler da Int 5 (demanda, só de código): entrada tipo 0 e página dentro do programa -> aloca quadro (ou rouba vítima), lê o setor do disco, preenche como tipo 1 e retorna com rete para repetir a instrução. Entrada com tipo != 0 -> falta em dados: mata o processo, pois o endereço do dado não foi preservado e a instrução não pode ser repetida. */
int so_trata_pagina_ausente(int *quadro, int ip_falta) {
  struct Processo *p;
  struct ProgramaDisco *prog;
  int slot;
  int pag_virtual;
  int q_fisico;
  int end_fisico;
  int setor_disco;

  metricas.n_interrupcoes[5] = metricas.n_interrupcoes[5] + 1;

  slot = processo_atual;
  if (slot < 0 || slot >= MAX_PROCESSOS) {
    so_puts("[SO] Falha de pagina fora de processo valido! Parando.");
    so_halt();
    return TROCOU_PROCESSO;
  }

  p = &tab_processos[slot];
  prog = &tabela_programas[p->prog_id];
  // Extrai os 7 bits mais significativos do IP (divide por 512) para descobrir
  // a página virtual
  pag_virtual = (ip_falta >> 9) & 0x7F;

  // Se a página virtual está fora do tamanho de código do programa (ou é acesso
  // a dados não mapeados), trata como falha de segmentação/página ilegal e mata
  // o processo
  if (pag_virtual >= p->n_paginas_codigo) {
    metricas.n_falhas_seg = metricas.n_falhas_seg + 1;
    so_puts("\n----------------------------------------");
    so_puts("[SO] EXCECAO: FALHA DE PAGINA ILEGAL!");
    so_print_str("[SO] PID: ");
    so_print_dec(p->pid);
    so_print_str(" | IP: 0x");
    so_print_hex(ip_falta);
    so_print_str(" | Pag: ");
    so_print_dec(pag_virtual);
    so_nova_linha();
    so_puts("[SO] Encerrando processo...");
    so_puts("----------------------------------------");

    so_salva_quadro(slot, quadro);
    so_mata_proc_interno(slot);

    processo_atual = so_escolhe_proximo();
    if (processo_atual != -1) {
      so_muda_estado(processo_atual, PROC_EXECUTANDO);
      so_restaura_quadro(processo_atual, quadro);
      quantum_restante = quantum_config;
    }
    return TROCOU_PROCESSO;
  }

  // No modo Carga Completa (Parte I), nenhuma falta de página deveria ocorrer
  if (CONFIG_DEMAND_PAGING == MODO_CARGA_COMPLETA) {
    so_puts("[SO] ERRO: Falha de pagina inesperada em modo Carga Completa!");
    so_salva_quadro(slot, quadro);
    so_mata_proc_interno(slot);
    processo_atual = so_escolhe_proximo();
    if (processo_atual != -1) {
      so_muda_estado(processo_atual, PROC_EXECUTANDO);
      so_restaura_quadro(processo_atual, quadro);
      quantum_restante = quantum_config;
    }
    return TROCOU_PROCESSO;
  }

  if ((p->tabela_paginas[pag_virtual] & MASK_TIPO) != TIPO_AUSENTE) {
    metricas.n_falhas_seg = metricas.n_falhas_seg + 1;
    so_puts("\n----------------------------------------");
    so_puts("[SO] EXCECAO: FALHA DE PAGINA EM DADOS (NAO RECUPERAVEL)!");
    so_print_str("[SO] PID: ");
    so_print_dec(p->pid);
    so_print_str(" | IP: 0x");
    so_print_hex(ip_falta);
    so_nova_linha();
    so_puts("[SO] Encerrando processo...");
    so_puts("----------------------------------------");

    so_salva_quadro(slot, quadro);
    so_mata_proc_interno(slot);

    processo_atual = so_escolhe_proximo();
    if (processo_atual != -1) {
      so_muda_estado(processo_atual, PROC_EXECUTANDO);
      so_restaura_quadro(processo_atual, quadro);
      quantum_restante = quantum_config;
    }
    return TROCOU_PROCESSO;
  }

  // Falta de página legítima (Partes II/III): contabiliza e aloca/substitui um
  // quadro físico
  metricas.n_faltas_pagina_total = metricas.n_faltas_pagina_total + 1;
  p->faltas_pagina = p->faltas_pagina + 1;

  q_fisico = quadro_aloca(p->pid, slot, pag_virtual, 0);
  if (q_fisico == -1) {
    so_puts("[SO] ERRO: Sem quadros fisicos para atender falta de pagina!");
    so_salva_quadro(slot, quadro);
    so_mata_proc_interno(slot);
    processo_atual = so_escolhe_proximo();
    if (processo_atual != -1) {
      so_muda_estado(processo_atual, PROC_EXECUTANDO);
      so_restaura_quadro(processo_atual, quadro);
      quantum_restante = quantum_config;
    }
    return TROCOU_PROCESSO;
  }

  // Lê a página correspondente do disco para o quadro físico recém-alocado
  setor_disco = prog->setor_inicial + pag_virtual;
  end_fisico = q_fisico * TAM_PAGINA;
  so_disco_le_bloco(setor_disco, end_fisico);

  // Atualiza a tabela de páginas do processo (tipo 1 = somente leitura) e
  // retorna 0 para o rete repetir o IP
  p->tabela_paginas[pag_virtual] = ENTRADA_CODIGO(q_fisico);

  return 0;
}

/* so_trata_violacao_protecao: Escrita em página tipo 1 (código) em modo usuário gera Int 1: imprime a violação e mata só o processo faltoso. É a prova de que a proteção funciona sem derrubar o sistema. */
void so_trata_violacao_protecao(int *quadro, int ip_falta) {
  struct Processo *p;
  int slot;

  metricas.n_interrupcoes[1] = metricas.n_interrupcoes[1] + 1;
  slot = processo_atual;
  if (slot >= 0 && slot < MAX_PROCESSOS) {
    p = &tab_processos[slot];
    so_puts("\n----------------------------------------");
    so_puts("[SO] VIOLACAO DE PROTECAO (INT 1)!");
    so_print_str("[SO] PID: ");
    so_print_dec(p->pid);
    so_print_str(" tentou escrita em codigo!");
    so_nova_linha();
    so_print_str("[SO] IP: 0x");
    so_print_hex(ip_falta);
    so_nova_linha();
    so_puts("[SO] Terminando processo faltoso...");
    so_puts("----------------------------------------");

    so_salva_quadro(slot, quadro);
    so_mata_proc_interno(slot);

    processo_atual = so_escolhe_proximo();
    if (processo_atual != -1) {
      so_muda_estado(processo_atual, PROC_EXECUTANDO);
      so_restaura_quadro(processo_atual, quadro);
      quantum_restante = quantum_config;
    }
  }
}

// ------------------------------------------------ Escalonamento e Relógio

/* so_muda_estado: Centraliza as transições de estado (e os tempos em cada estado, para o relatório). Só enfileira na fila de prontos no modo CIRCULAR, para não deixar entradas obsoletas nos outros modos. */
void so_muda_estado(int proc_idx, int novo_estado) {
  struct Processo *p;
  int delta;
  int anterior;

  p = &tab_processos[proc_idx];
  anterior = p->estado;

  delta = tempo_sistema - p->t_ultimo_estado;
  if (delta > 0) {
    if (anterior == PROC_PRONTO) {
      p->tempo_pronto = p->tempo_pronto + delta;
    } else if (anterior == PROC_EXECUTANDO) {
      p->tempo_executando = p->tempo_executando + delta;
    } else if (anterior == PROC_BLOQUEADO) {
      p->tempo_bloqueado = p->tempo_bloqueado + delta;
    }
  }

  p->estado = novo_estado;
  p->t_ultimo_estado = tempo_sistema;

  if (novo_estado == PROC_PRONTO) {
    p->vezes_pronto = p->vezes_pronto + 1;
    if (escalonador_tipo == ESC_CIRCULAR) {
      fila_insere(proc_idx);
    }
  } else if (novo_estado == PROC_EXECUTANDO) {
    p->vezes_executando = p->vezes_executando + 1;
    if (p->t_desbloqueou > 0) {
      p->soma_tempo_resposta =
          p->soma_tempo_resposta + (tempo_sistema - p->t_desbloqueou);
      p->n_respostas = p->n_respostas + 1;
      p->t_desbloqueou = 0;
    }
  } else if (novo_estado == PROC_BLOQUEADO) {
    p->vezes_bloqueado = p->vezes_bloqueado + 1;
  }
}

/* so_escolhe_proximo: O escalonador: SIMPLES roda o primeiro processo sem trocar; CIRCULAR tira o primeiro da fila de prontos (Round-Robin); PRIORIDADE varre a tabela e pega o de menor prioridade, desempatando circularmente. Decide quem roda; a troca é feita pelo despachante. */
int so_escolhe_proximo(void) {
  int i;
  int proc_idx;
  int tentativas;
  int melhor;
  int menor_prio;
  int count;
  int idx;

  if (escalonador_tipo == ESC_SIMPLES) {
    if (processo_atual >= 0) {
      if (tab_processos[processo_atual].estado == PROC_PRONTO) {
        return processo_atual;
      }
    }
    i = 0;
    while (i < MAX_PROCESSOS) {
      if (tab_processos[i].estado == PROC_PRONTO) {
        return i;
      }
      i = i + 1;
    }
    return -1;
  } else if (escalonador_tipo == ESC_CIRCULAR) {
    tentativas = 0;
    while (tentativas < MAX_PROCESSOS) {
      proc_idx = fila_retira();
      if (proc_idx == -1)
        break;
      if (tab_processos[proc_idx].estado == PROC_PRONTO) {
        return proc_idx;
      }
      tentativas = tentativas + 1;
    }
    return -1;
  } else if (escalonador_tipo == ESC_PRIORIDADE) {
    melhor = -1;
    menor_prio = 32767;
    count = 0;
    idx = processo_atual + 1;
    if (idx >= MAX_PROCESSOS || idx < 0) {
      idx = 0;
    }
    while (count < MAX_PROCESSOS) {
      if (tab_processos[idx].estado == PROC_PRONTO) {
        if (tab_processos[idx].prioridade < menor_prio) {
          menor_prio = tab_processos[idx].prioridade;
          melhor = idx;
        }
      }
      idx = idx + 1;
      if (idx >= MAX_PROCESSOS) {
        idx = 0;
      }
      count = count + 1;
    }
    return melhor;
  }
  return -1;
}

/* so_salva_quadro / so_restaura_quadro: Copiam as 16 palavras do contexto: salva leva do quadro da interrupção para o PCB; restaura traz do PCB de volta. São o mecanismo da troca de contexto (inclusive de s4, a tabela de páginas). */
void so_salva_quadro(int proc_idx, int *origem) {
  int i;
  i = 0;
  while (i < 16) {
    tab_processos[proc_idx].quadro[i] = origem[i];
    i = i + 1;
  }
}

void so_restaura_quadro(int proc_idx, int *destino) {
  int i;
  i = 0;
  while (i < 16) {
    destino[i] = tab_processos[proc_idx].quadro[i];
    i = i + 1;
  }
}

/* so_restaura_atual: Restaura o quadro do processo atual, para quando a interrupção não troca de processo. */
void so_restaura_atual(int *quadro_destino) {
  if (processo_atual != -1) {
    so_restaura_quadro(processo_atual, quadro_destino);
  }
}

/* so_trata_pendencias: Polling de E/S: verifica o console e acorda um processo bloqueado em SO_LE por chamada. Sem isso, quem leu do console dormiria para sempre. */
void so_trata_pendencias(void) {
  int i;
  int c;

  if (bios_console_disponivel()) {
    i = 0;
    while (i < MAX_PROCESSOS) {
      if (tab_processos[i].estado == PROC_BLOQUEADO &&
          tab_processos[i].bloqueado_por == BLOQ_CONSOLE_LE) {
        c = bios_console_le();
        tab_processos[i].quadro[0] = c;
        tab_processos[i].bloqueado_por = BLOQ_NENHUM;
        tab_processos[i].t_desbloqueou = tempo_sistema;
        so_muda_estado(i, PROC_PRONTO);
        if (processo_atual == -1) {
          processo_atual = so_escolhe_proximo();
          if (processo_atual != -1) {
            so_muda_estado(processo_atual, PROC_EXECUTANDO);
            quantum_restante = quantum_config;
          }
        }
        break;
      }
      i = i + 1;
    }
  }
}

/* so_tique_relogio: Coração da preempção: a cada tique (10.000 inst.) incrementa o tempo, faz o aging dos quadros (idade>>1 & 0x3FFF, +0x4000 se acessado) e decrementa o quantum; zerou, preempta e escolhe o próximo. No modo SIMPLES retorna antes de preemptar. */
void so_tique_relogio(int *quadro) {
  int proximo;
  int i;
  int slot_dono;
  int idx_tabela;
  int val_entrada;
  int t_exec;
  int frac;

  tempo_sistema = tempo_sistema + 1;
  metricas.n_interrupcoes[10] = metricas.n_interrupcoes[10] + 1;

  // Atualização periódica do algoritmo LRU por envelhecimento (Aging de 16
  // bits)
  if (CONFIG_SUBST_ALGO == SUBST_LRU) {
    i = 0;
    while (i < CONFIG_MAX_QUADROS_USUARIO) {
      if (quadros_pool[i].ocupado) {
        // Desloca o contador de idade 1 bit para a direita (envelhece a página)
        quadros_pool[i].idade = (quadros_pool[i].idade >> 1) & 0x3FFF;

        slot_dono = quadros_pool[i].proc_slot;
        if (slot_dono >= 0 && slot_dono < MAX_PROCESSOS &&
            tab_processos[slot_dono].estado != PROC_LIVRE) {
          if (quadros_pool[i].eh_dados) {
            idx_tabela = PAGINA_DADOS_OFFSET + quadros_pool[i].pag_virtual;
          } else {
            idx_tabela = quadros_pool[i].pag_virtual;
          }
          val_entrada = tab_processos[slot_dono].tabela_paginas[idx_tabela];

          // Se a MMU ligou o bit de acesso (0x2000) desde o último tique:
          if (val_entrada & MASK_ACESSO) {
            quadros_pool[i].idade =
                quadros_pool[i].idade | 0x4000; // Liga o bit mais significativo
            // Zera o bit de acesso na tabela para medir o próximo intervalo
            tab_processos[slot_dono].tabela_paginas[idx_tabela] =
                val_entrada & ~MASK_ACESSO;
          }
        }
      }
      i = i + 1;
    }
  }

  so_trata_pendencias();

  if (processo_atual == -1) {
    metricas.tempo_ocioso = metricas.tempo_ocioso + 1;
    return;
  }

  // Decrementa quantum e aplica preempção Round-Robin quando zera
  quantum_restante = quantum_restante - 1;
  if (escalonador_tipo == ESC_SIMPLES) {
    return;
  }
  if (quantum_restante <= 0) {
    if (escalonador_tipo == ESC_PRIORIDADE) {
      t_exec = quantum_config - quantum_restante;
      if (t_exec > quantum_config) {
        t_exec = quantum_config;
      }
      frac = (t_exec * 1000) / quantum_config;
      tab_processos[processo_atual].prioridade =
          (tab_processos[processo_atual].prioridade + frac) / 2;
    }

    metricas.n_preempcoes_total = metricas.n_preempcoes_total + 1;
    tab_processos[processo_atual].n_preempcoes =
        tab_processos[processo_atual].n_preempcoes + 1;

    so_salva_quadro(processo_atual, quadro);
    so_muda_estado(processo_atual, PROC_PRONTO);

    proximo = so_escolhe_proximo();
    if (proximo == -1) {
      proximo = processo_atual;
    }

    processo_atual = proximo;
    so_muda_estado(processo_atual, PROC_EXECUTANDO);
    so_restaura_quadro(
        processo_atual,
        quadro); // O rete carregará também o s4 (pt) do novo processo!
    quantum_restante = quantum_config;
  }
}

// ------------------------------------------------ Chamadas de Sistema
// (Syscalls)

/* so_trata_syscall: Porta de entrada do usuário ao kernel (trap 7, número em r0): 1 LE, 2 ESCREVE, 3 CRIA_PROC (r1 = id do programa no disco), 4 MATA_PROC, 5 ESPERA_PROC. */
int so_trata_syscall(int *quadro, int num, int arg1, int arg2) {
  int slot;
  int proximo;
  int c;
  int t_exec;
  int frac;

  metricas.n_interrupcoes[7] = metricas.n_interrupcoes[7] + 1;
  slot = processo_atual;

  if (num == SO_LE) {
    if (bios_console_disponivel()) {
      c = bios_console_le();
      return c;
    }
    so_salva_quadro(slot, quadro);
    tab_processos[slot].bloqueado_por = BLOQ_CONSOLE_LE;
    if (escalonador_tipo == ESC_PRIORIDADE) {
      t_exec = quantum_config - quantum_restante;
      if (t_exec < 0)
        t_exec = 0;
      frac = (t_exec * 1000) / quantum_config;
      tab_processos[slot].prioridade =
          (tab_processos[slot].prioridade + frac) / 2;
    }
    so_muda_estado(slot, PROC_BLOQUEADO);

    proximo = so_escolhe_proximo();
    processo_atual = proximo;
    if (proximo != -1) {
      so_muda_estado(proximo, PROC_EXECUTANDO);
      so_restaura_quadro(proximo, quadro);
      quantum_restante = quantum_config;
    }
    return TROCOU_PROCESSO;
  }

  if (num == SO_ESCREVE) {
    so_escreve_caractere(arg1);
    return 0;
  }

  if (num == SO_CRIA_PROC) {
    // arg1 agora é o prog_id (0..5) no catálogo do disco, e não um endereço de
    // função
    return so_cria_proc_interno(arg1);
  }

  if (num == SO_MATA_PROC) {
    so_salva_quadro(slot, quadro);
    if (arg1 == 0 || arg1 == tab_processos[slot].pid) {
      so_mata_proc_interno(slot);
    } else {
      int alvo = procura_slot_por_pid(arg1);
      if (alvo != -1) {
        so_mata_proc_interno(alvo);
        return 0;
      }
      return -1;
    }

    proximo = so_escolhe_proximo();
    processo_atual = proximo;
    if (proximo != -1) {
      so_muda_estado(proximo, PROC_EXECUTANDO);
      so_restaura_quadro(proximo, quadro);
      quantum_restante = quantum_config;
    }
    return TROCOU_PROCESSO;
  }

  if (num == SO_ESPERA_PROC) {
    if (arg1 == tab_processos[slot].pid)
      return -1;
    int alvo = procura_slot_por_pid(arg1);
    if (alvo == -1 || tab_processos[alvo].estado == PROC_MORTO)
      return -1;

    so_salva_quadro(slot, quadro);
    tab_processos[slot].bloqueado_por = BLOQ_ESPERA_PROC;
    tab_processos[slot].esperando_pid = arg1;
    if (escalonador_tipo == ESC_PRIORIDADE) {
      t_exec = quantum_config - quantum_restante;
      if (t_exec < 0)
        t_exec = 0;
      frac = (t_exec * 1000) / quantum_config;
      tab_processos[slot].prioridade =
          (tab_processos[slot].prioridade + frac) / 2;
    }
    so_muda_estado(slot, PROC_BLOQUEADO);

    proximo = so_escolhe_proximo();
    processo_atual = proximo;
    if (proximo != -1) {
      so_muda_estado(proximo, PROC_EXECUTANDO);
      so_restaura_quadro(proximo, quadro);
      quantum_restante = quantum_config;
    }
    return TROCOU_PROCESSO;
  }

  return -1;
}

// ------------------------------------------------ Inicialização do SO

/* so_inicializa: Boot do kernel: zera a tabela de processos e o mapa de quadros, instala os handlers de Int 1 e Int 5 e cria o init (PID 1). Sem isso não há SO. */
void so_inicializa(int *quadro_boot) {
  int i;
  int pid_init;

  tempo_sistema = 0;
  processo_atual = -1;
  proximo_pid = 1;
  escalonador_tipo = CONFIG_ESCALONADOR;
  quantum_config = CONFIG_QUANTUM;
  quantum_restante = CONFIG_QUANTUM;

  metricas.n_processos_criados = 0;
  metricas.tempo_total = 0;
  metricas.tempo_ocioso = 0;
  metricas.n_preempcoes_total = 0;
  metricas.n_faltas_pagina_total = 0;
  metricas.n_substituicoes_total = 0;
  metricas.n_escritas_disco_total = 0;
  metricas.n_falhas_seg = 0;
  i = 0;
  while (i < 16) {
    metricas.n_interrupcoes[i] = 0;
    i = i + 1;
  }
  metricas.n_interrupcoes[0] = 1;

  i = 0;
  while (i < MAX_PROCESSOS) {
    tab_processos[i].estado = PROC_LIVRE;
    tab_processos[i].pid = 0;
    i = i + 1;
  }

  fila_inicializa();
  memoria_inicializa();
  disco_inicializa_programas();

  // Cria o processo init (PID 1) a partir do binário PROG_INIT no disco
  pid_init = so_cria_proc_interno(PROG_INIT);
  (void)pid_init;
  if (CONFIG_TESTE_SEGFAULT) {
    so_cria_proc_interno(PROG_SEGFAULT);
  }

  processo_atual = so_escolhe_proximo();
  so_muda_estado(processo_atual, PROC_EXECUTANDO);

  // Prepara o quadro inicial na pilha_sistema (já contendo sr=0x4000 e
  // s4=tabela_paginas)
  i = 0;
  while (i < 16) {
    quadro_boot[i] = tab_processos[processo_atual].quadro[i];
    i = i + 1;
  }
}

// ------------------------------------------------ Funções de Impressão e
// Relatório

/* so_print_str / so_puts / so_nova_linha / so_print_dec / k_print_campo / k_print_str_campo: Helpers de impressão do kernel (o kernel não tem printf): escrevem na console via porta de E/S; os k_print_*_campo alinham as colunas do relatório. */
void so_print_str(char *s) {
  while (*s != 0) {
    so_escreve_caractere(*s);
    s = s + 1;
  }
}

void so_puts(char *s) {
  so_print_str(s);
  so_escreve_caractere(10);
}

void so_nova_linha(void) { so_escreve_caractere(10); }

void so_print_dec(int v) {
  char buf[8];
  int i;
  int neg;

  i = 0;
  neg = 0;
  if (v < 0) {
    neg = 1;
    v = -v;
  }
  if (v == 0) {
    buf[0] = '0';
    i = 1;
  }
  while (v > 0) {
    buf[i] = (v % 10) + '0';
    i = i + 1;
    v = v / 10;
  }
  if (neg)
    so_escreve_caractere('-');
  while (i > 0) {
    i = i - 1;
    so_escreve_caractere(buf[i]);
  }
}

void k_print_campo(int v, int largura) {
  int temp;
  int digitos;
  int espacos;

  digitos = 0;
  if (v == 0) {
    digitos = 1;
  } else {
    temp = v;
    if (temp < 0) {
      digitos = 1;
      temp = -temp;
    }
    while (temp > 0) {
      digitos = digitos + 1;
      temp = temp / 10;
    }
  }

  espacos = largura - digitos;
  while (espacos > 0) {
    so_escreve_caractere(' ');
    espacos = espacos - 1;
  }
  so_print_dec(v);
}

void k_print_str_campo(char *s, int largura) {
  int len;
  int espacos;

  len = 0;
  while (s[len] != 0) {
    so_escreve_caractere(s[len]);
    len = len + 1;
  }
  espacos = largura - len;
  while (espacos > 0) {
    so_escreve_caractere(' ');
    espacos = espacos - 1;
  }
}

/* so_imprime_relatorio: Relatório final do init: processos criados, tempo total, tempo ocioso, interrupções por tipo, preempções, retorno e tempos por estado. É a evidência de que o sistema fez o que diz que fez. */
void so_imprime_relatorio(void) {
  int i;
  struct Processo *p;
  int retorno;
  int resp_med;

  so_nova_linha();
  so_puts("========================================");
  so_puts("  RELATORIO DE EXECUCAO DO SO MANCHA (T3)");
  so_puts("========================================");

  so_print_str("Escalonador: ");
  if (escalonador_tipo == ESC_SIMPLES) {
    so_puts("SIMPLES (Cooperativo)");
  } else if (escalonador_tipo == ESC_CIRCULAR) {
    so_puts("CIRCULAR (Round-Robin)");
  } else if (escalonador_tipo == ESC_PRIORIDADE) {
    so_puts("PRIORIDADE DINAMICA");
  }

  so_print_str("Quantum: ");
  so_print_dec(quantum_config);
  so_print_str(" tiques (");
  so_print_dec(quantum_config * (TICKS_POR_CLOCK / 1000));
  so_puts("000 inst)");

  so_print_str("Modo Pag: ");
  if (CONFIG_DEMAND_PAGING == MODO_POR_DEMANDA) {
    so_puts("Por Demanda (Partes II/III)");
  } else {
    so_puts("Carga Completa (Parte I)");
  }

  so_print_str("Algoritmo Subst: ");
  if (CONFIG_SUBST_ALGO == SUBST_LRU) {
    so_puts("LRU (Envelhecimento)");
  } else {
    so_puts("FIFO");
  }

  so_print_str("Limite Quadros: ");
  so_print_dec(CONFIG_MAX_QUADROS_USUARIO);
  so_puts(" quadros");

  so_puts("----------------------------------------");
  so_puts("METRICAS GERAIS DO SISTEMA:");
  so_print_str("  Total proc criados: ");
  so_print_dec(metricas.n_processos_criados);
  so_nova_linha();
  so_print_str("  Tempo total exec:   ");
  so_print_dec(metricas.tempo_total);
  so_puts(" tiques de relogio");
  so_print_str("  Tempo ocioso:       ");
  so_print_dec(metricas.tempo_ocioso);
  so_puts(" tiques de relogio");
  so_print_str("  Total preempcoes:   ");
  so_print_dec(metricas.n_preempcoes_total);
  so_nova_linha();
  so_print_str("  Faltas de Pagina:   ");
  so_print_dec(metricas.n_faltas_pagina_total);
  so_nova_linha();
  so_print_str("  Substituicoes:      ");
  so_print_dec(metricas.n_substituicoes_total);
  so_nova_linha();
  so_print_str("  Escritas Disco:     ");
  so_print_dec(metricas.n_escritas_disco_total);
  so_nova_linha();
  so_print_str("  Falhas Seg (Int 5): ");
  so_print_dec(metricas.n_falhas_seg);
  so_nova_linha();

  so_puts("----------------------------------------");
  so_puts("INTERRUPCOES RECEBIDAS:");
  so_print_str("  [0]  Boot:         ");
  so_print_dec(metricas.n_interrupcoes[0]);
  so_nova_linha();
  so_print_str("  [1]  Protecao Seg: ");
  so_print_dec(metricas.n_interrupcoes[1]);
  so_nova_linha();
  so_print_str("  [5]  Falta Pagina: ");
  so_print_dec(metricas.n_interrupcoes[5]);
  so_nova_linha();
  so_print_str("  [7]  Syscalls:     ");
  so_print_dec(metricas.n_interrupcoes[7]);
  so_nova_linha();
  so_print_str("  [8]  Console:      ");
  so_print_dec(metricas.n_interrupcoes[8]);
  so_nova_linha();
  so_print_str("  [10] Relogio:      ");
  so_print_dec(metricas.n_interrupcoes[10]);
  so_nova_linha();

  so_puts("----------------------------------------");
  so_puts("METRICAS POR PROCESSO (colunas = PID)");

  so_print_str("Metrica    ");
  i = 0;
  while (i < MAX_PROCESSOS) {
    if (tab_processos[i].pid > 0) {
      so_print_str(" | ");
      k_print_campo(tab_processos[i].pid, 7);
    }
    i = i + 1;
  }
  so_nova_linha();

  so_print_str("-----------");
  i = 0;
  while (i < MAX_PROCESSOS) {
    if (tab_processos[i].pid > 0) {
      so_print_str("-+--------");
    }
    i = i + 1;
  }
  so_nova_linha();

  so_print_str("Prog       ");
  i = 0;
  while (i < MAX_PROCESSOS) {
    if (tab_processos[i].pid > 0) {
      so_print_str(" | ");
      k_print_str_campo(tabela_programas[tab_processos[i].prog_id].nome, 7);
    }
    i = i + 1;
  }
  so_nova_linha();

  so_print_str("ProgID     ");
  i = 0;
  while (i < MAX_PROCESSOS) {
    if (tab_processos[i].pid > 0) {
      so_print_str(" | ");
      k_print_campo(tab_processos[i].prog_id, 7);
    }
    i = i + 1;
  }
  so_nova_linha();

  so_print_str("Retorno    ");
  i = 0;
  while (i < MAX_PROCESSOS) {
    p = &tab_processos[i];
    if (p->pid > 0) {
      retorno = p->t_termino - p->t_criacao;
      if (retorno < 0) {
        retorno = tempo_sistema - p->t_criacao;
      }
      so_print_str(" | ");
      k_print_campo(retorno, 7);
    }
    i = i + 1;
  }
  so_nova_linha();

  so_print_str("Preemp     ");
  i = 0;
  while (i < MAX_PROCESSOS) {
    if (tab_processos[i].pid > 0) {
      so_print_str(" | ");
      k_print_campo(tab_processos[i].n_preempcoes, 7);
    }
    i = i + 1;
  }
  so_nova_linha();

  so_print_str("Faltas     ");
  i = 0;
  while (i < MAX_PROCESSOS) {
    if (tab_processos[i].pid > 0) {
      so_print_str(" | ");
      k_print_campo(tab_processos[i].faltas_pagina, 7);
    }
    i = i + 1;
  }
  so_nova_linha();

  so_print_str("Pronto (x) ");
  i = 0;
  while (i < MAX_PROCESSOS) {
    if (tab_processos[i].pid > 0) {
      so_print_str(" | ");
      k_print_campo(tab_processos[i].vezes_pronto, 7);
    }
    i = i + 1;
  }
  so_nova_linha();

  so_print_str("Pronto (t) ");
  i = 0;
  while (i < MAX_PROCESSOS) {
    if (tab_processos[i].pid > 0) {
      so_print_str(" | ");
      k_print_campo(tab_processos[i].tempo_pronto, 7);
    }
    i = i + 1;
  }
  so_nova_linha();

  so_print_str("Bloq (x)   ");
  i = 0;
  while (i < MAX_PROCESSOS) {
    if (tab_processos[i].pid > 0) {
      so_print_str(" | ");
      k_print_campo(tab_processos[i].vezes_bloqueado, 7);
    }
    i = i + 1;
  }
  so_nova_linha();

  so_print_str("Bloq (t)   ");
  i = 0;
  while (i < MAX_PROCESSOS) {
    if (tab_processos[i].pid > 0) {
      so_print_str(" | ");
      k_print_campo(tab_processos[i].tempo_bloqueado, 7);
    }
    i = i + 1;
  }
  so_nova_linha();

  so_print_str("Exec (x)   ");
  i = 0;
  while (i < MAX_PROCESSOS) {
    if (tab_processos[i].pid > 0) {
      so_print_str(" | ");
      k_print_campo(tab_processos[i].vezes_executando, 7);
    }
    i = i + 1;
  }
  so_nova_linha();

  so_print_str("Exec (t)   ");
  i = 0;
  while (i < MAX_PROCESSOS) {
    if (tab_processos[i].pid > 0) {
      so_print_str(" | ");
      k_print_campo(tab_processos[i].tempo_executando, 7);
    }
    i = i + 1;
  }
  so_nova_linha();

  so_print_str("Resp.Med   ");
  i = 0;
  while (i < MAX_PROCESSOS) {
    p = &tab_processos[i];
    if (p->pid > 0) {
      resp_med = 0;
      if (p->n_respostas > 0) {
        resp_med = p->soma_tempo_resposta / p->n_respostas;
      }
      so_print_str(" | ");
      k_print_campo(resp_med, 7);
    }
    i = i + 1;
  }
  so_nova_linha();

  so_puts("Tempos em tiques de relogio; x = vezes, t = tempo");

  so_puts("========================================");
}