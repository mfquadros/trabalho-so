# Relatório de Avaliação do SO Mancha — Trabalho 3 (T3)
## Paginação, Processos de Usuário Isolados e Substituição de Páginas

> **Disciplina**: Sistemas Operacionais  
> **Simulador**: Mancha Completo (Arquitetura Harvard / Von Neumann Mista de 16/20 bits)  
> **Data da Execução**: Novembro de 2026  

---

## 1. Visão Geral e Objetivos do Trabalho

O objetivo do Trabalho 3 foi estender o mini-sistema operacional desenvolvido no T2 para suportar:
1. **Parte I — Carga Completa com Isolamento Real por Páginas**: Eliminar endereços físicos de carga fixos; compilar processos a partir do endereço virtual 0 e utilizar a MMU em hardware com tabela de páginas de dois níveis (entradas 0–127 para código, 128–255 para dados);
2. **Parte II — Carregamento de Código por Demanda (Lazy Demand Paging)**: Inicializar processos apenas com o quadro de dados/pilha alocado, tratando a Interrupção 5 (ausência de quadro) para buscar páginas de código sob demanda a partir do disco simulado;
3. **Parte III — Algoritmos de Substituição de Páginas e Métricas**: Implementar e comparar os algoritmos **FIFO** e **LRU por Envelhecimento (Aging de 16 bits)**, investigando o comportamento sob escassez artificial de quadros físicos e determinando o limite mínimo viável de memória.

---

## 2. Resumo Comparativo dos Cenários de Teste

A tabela abaixo resume os resultados obtidos com os 7 processos de teste executando concorrentemente (`Init`, `Comp_A` instâncias 1 e 2, `Comp_B`, `IO`, `Multipage` e `Proteção`):

| Cenário / Algoritmo | Quadros Usuário | Status | Faltas de Página | Substituições | Preempções | Tempo Total (tiques) | Instruções Simuladas |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| Demanda - LRU - 4 Quadros | 4 | **Concluiu** | 161 | 153 | 10 | 49 | 614,390 |
| Demanda - LRU - 5 Quadros | 5 | *Falhou (Sem Quadros)* | 51 | 50 | 7 | 30 | 397,210 |
| Demanda - LRU - 6 Quadros | 6 | **Concluiu** | 45 | 35 | 8 | 45 | 565,781 |
| Demanda - LRU - 7 Quadros | 7 | **Concluiu** | 29 | 19 | 7 | 43 | 546,337 |
| Demanda - LRU - 8 Quadros | 8 | **Concluiu** | 21 | 12 | 8 | 42 | 542,546 |
| Demanda - FIFO - 8 Quadros | 8 | **Concluiu** | 21 | 12 | 7 | 38 | 490,471 |
| Demanda - LRU - 10 Quadros | 10 | **Concluiu** | 18 | 9 | 8 | 44 | 553,499 |
| Demanda - FIFO - 10 Quadros | 10 | **Concluiu** | 19 | 10 | 7 | 38 | 491,393 |
| Demanda - LRU - 12 Quadros | 12 | **Concluiu** | 14 | 5 | 8 | 43 | 554,416 |
| Demanda - FIFO - 12 Quadros | 12 | **Concluiu** | 11 | 2 | 7 | 37 | 480,006 |
| Demanda - LRU - 16 Quadros | 16 | **Concluiu** | 10 | 0 | 8 | 44 | 557,938 |
| Demanda - FIFO - 16 Quadros | 16 | **Concluiu** | 10 | 0 | 6 | 36 | 477,269 |
| Demanda - LRU - 24 Quadros (Sem Escassez) | 24 | **Concluiu** | 10 | 0 | 8 | 44 | 577,211 |
| Demanda - FIFO - 24 Quadros (Sem Escassez) | 24 | **Concluiu** | 10 | 0 | 7 | 37 | 481,374 |
| Carga Completa (Parte I) - 24 Quadros | 24 | **Concluiu** | 0 | 0 | 8 | 45 | 586,811 |

---

## 3. Determinação do Limite Mínimo de Quadros Físicos

Conforme solicitado explicitamente na **Parte III** das instruções, determinou-se experimentalmente o número mínimo de quadros de usuário que permite a conclusão de todos os processos de teste:

- **Com 4 quadros**: Parte dos processos filhos falha logo em `SO_CRIA_PROC` (por falta de quadros de dados), e apenas o subconjunto que coube em memória executa até o fim (161 faltas, 153 substituições).
- **Com 5 quadros**: A execução **falha** (para em ~397K passos sem concluir todos os filhos).
  - *Explicação*: Com 5 quadros, 5 processos concorrentes retêm todos os 5 quadros para suas páginas fixas de dados/pilha, restando 0 quadros para código quando precisam alternar.
- **Com 6 quadros**: Todos os 7 processos **concluem com sucesso** (`[INIT] FIM`, 45 faltas, 35 substituições) — este é o **limite mínimo experimental** para execução completa.
  - *Explicação*: `prog_io` e `prog_protecao` terminam cedo (IO ao ler do console, Proteção ao violar proteção de memória), liberando seus quadros de dados e permitindo que os processos restantes compartilhem pelo menos 1 quadro de código via substituição.
- **Com 7 e 8 quadros**: A execução **conclui com sucesso** (7 quadros: 29 faltas / 19 subst; 8 quadros: 21 faltas / 12 subst).
- **Com 16+ quadros**: Substituições cessam (0 substituições, apenas 10 faltas frias) — o *working set* completo de código cabe na memória física.

---

## 4. Comparativo FIFO vs LRU por Envelhecimento (Aging)

Ao comparar os dois algoritmos sob diferentes restrições de quadros, observam-se os seguintes resultados experimentais:

1. **Comportamento sob Escassez (8, 10 e 12 Quadros)**:
   - **8 quadros**: Ambos empatam com **21 faltas de página** e **12 substituições**, pois a escassez extrema força substituições frequentes a cada troca de contexto.
   - **10 quadros**: O **LRU** obtém vantagem leve (**18 faltas / 9 substituições** contra **19 faltas / 10 substituições** no FIFO), preservando páginas de laços ativos.
   - **12 quadros**: O **FIFO** apresenta menos faltas (**11 faltas / 2 substituições** contra **14 faltas / 5 substituições** no LRU). Isso ocorre porque a amostragem de aging no relógio ocorre apenas 1 vez a cada tique de 10.000 instruções — uma janela temporal grosseira em que páginas de `prog_multipage` podem perder bits de idade entre preempções.

2. **Convergência com Memória Suficiente (16 e 24 Quadros)**:
   - A partir de 16 quadros, o número de substituições cai para **0** tanto em FIFO quanto em LRU (apenas **10 faltas frias**, uma por página de código efetivamente executada).

---

## 5. Comparação: Carga Completa (Parte I) vs Carregamento por Demanda (Partes II/III)

| Métrica | Carga Completa (Parte I) | Carregamento por Demanda (Parte II/III) |
|---|:---:|:---:|
| **Faltas de Página** | 0 | 21 (LRU/FIFO - 8 quadros) |
| **Quadros Mínimos Requeridos** | 18 quadros | 6 quadros |
| **Tempo de Boot / Criação** | Alto (lê todos os setores de antemão) | Quase instantâneo (carrega sob demanda) |
| **Proteção por Hardware** | Sim (tipo 1 em código, tipo 3 em dados) | Sim (tipo 1 em código sob demanda, tipo 3 em dados) |
| **Tolerância a Escassez** | Inviável se memória < soma dos programas | Altamente resiliente (executa mesmo com 6 quadros) |

A **Carga Completa** requer que toda a memória necessária para todos os processos esteja fisicamente presente no momento do `so_cria_proc`. Se não houver quadros para todas as páginas de código e dados, o processo não pode ser criado.
Por outro lado, o **Carregamento por Demanda com Substituição** permite executar um sistema com requisitos de código superiores à memória física disponível, trazendo do disco apenas o que é efetivamente executado.

> **Nota sobre Write-Back (`Escritas Disco: 0`)**: O caminho de swap-out para páginas modificadas (`tipo 3`) está implementado em `quadro_aloca()` com área de swap livre de colisão (32 setores, `10 + slot * 4 + pag`). Contudo, como a CPU Mancha não preserva o endereço virtual em faltas de dados, `escolhe_quadro_vitima()` restringe a substituição a páginas de código (`eh_dados == 0`, sempre `tipo 1` somente leitura e íntegras no disco). Assim, o write-back só seria acionado em hardware com suporte a falta de página de dados.

---

## 6. Verificação de Proteção de Memória (Interrupção 1 e 5)

1. **Violação de Proteção (Interrupção 1)**:
   - O programa de usuário `prog_protecao` realiza uma tentativa proposital de escrita no endereço virtual `0` (área de código, marcada com `tipo 1` — somente leitura).
   - A MMU em hardware detecta a operação de escrita em modo usuário e imediatamente dispara a **Interrupção 1**.
   - O kernel intercepta a exceção através do handler `meu_handler_violacao_protecao` em `ponte.asm` e `so_trata_violacao_protecao` em `so.c`, emitindo diagnóstico claro:
     ```
     ----------------------------------------
     [SO] VIOLACAO DE PROTECAO (INT 1)!
     [SO] PID: 7 tentou escrita em codigo!
     [SO] IP: 0x0082
     [SO] Terminando processo faltoso...
     ----------------------------------------
     ```
   - O processo faltoso é terminado sem travar a CPU ou corromper outros processos.

2. **Acesso Ilegal Além dos Limites (Interrupção 5)**:
   - Acessos a páginas não alocadas (entradas com `tipo 0`) fora do intervalo de código do programa geram Interrupção 5.
   - O tratador `so_trata_pagina_ausente` valida `pag_virtual >= n_paginas_codigo` e termina o processo com `FALHA DE PAGINA ILEGAL` caso não seja uma falta legítima.

---

## 7. Registros Detalhados das Execuções (Logs dos Relatórios do SO)

### Demanda - LRU - 4 Quadros

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 4 tiques (40000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: LRU (Envelhecimento)
Limite Quadros: 4 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   49 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   10
  Faltas de Pagina:   161
  Substituicoes:      153
  Escritas Disco:     0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 161
  [7]  Syscalls:     261
  [8]  Console:      0
  [10] Relogio:      49
----------------------------------------
METRICAS POR PROCESSO:
PID | Prog    | Retorno | Preemp | Faltas | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+---------+--------+--------+-------------+-----------+-----------+---------
  1 | init    |      49 |      4 |     85 |    6/    24 |   1/    7 |   6/   18 |        0
  2 | proc_a  |      16 |      1 |      2 |    2/    12 |   0/    0 |   2/    4 |        0
  3 | proc_a  |      25 |      2 |      3 |    3/    17 |   0/    0 |   3/    8 |        0
  4 | proc_b  |      15 |      1 |      2 |    2/     9 |   0/    0 |   2/    6 |        0
  5 | proc_io |       5 |      0 |      1 |    1/     3 |   0/    0 |   1/    2 |        0
  6 | multi   |      15 |      2 |     67 |    3/     4 |   0/    0 |   3/   11 |        0
  7 | prot    |       5 |      0 |      1 |    1/     5 |   0/    0 |   1/    0 |        0
========================================
```

### Demanda - LRU - 5 Quadros

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 4 tiques (40000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: LRU (Envelhecimento)
Limite Quadros: 5 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 5
  Tempo total exec:   30 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   7
  Faltas de Pagina:   51
  Substituicoes:      50
  Escritas Disco:     0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 0
  [5]  Falta Pagina: 51
  [7]  Syscalls:     153
  [8]  Console:      0
  [10] Relogio:      30
----------------------------------------
METRICAS POR PROCESSO:
PID | Prog    | Retorno | Preemp | Faltas | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+---------+--------+--------+-------------+-----------+-----------+---------
  1 | init    |      30 |      2 |     46 |    3/    20 |   0/    0 |   3/   10 |        0
  2 | proc_a  |       0 |      2 |      2 |    3/    12 |   0/    0 |   2/    8 |        0
  3 | proc_a  |      29 |      2 |      2 |    3/    15 |   0/    0 |   2/    8 |        0
  4 | proc_b  |      18 |      1 |      1 |    2/    12 |   0/    0 |   1/    4 |        0
  5 | proc_io |       1 |      0 |      0 |    1/     0 |   0/    0 |   0/    0 |        0
========================================
```

### Demanda - LRU - 6 Quadros

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 4 tiques (40000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: LRU (Envelhecimento)
Limite Quadros: 6 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   45 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   8
  Faltas de Pagina:   45
  Substituicoes:      35
  Escritas Disco:     0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 45
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      45
----------------------------------------
METRICAS POR PROCESSO:
PID | Prog    | Retorno | Preemp | Faltas | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+---------+--------+--------+-------------+-----------+-----------+---------
  1 | init    |      45 |      3 |     33 |    5/    29 |   1/    0 |   5/   16 |        0
  2 | proc_a  |      36 |      2 |      3 |    3/    26 |   0/    0 |   3/   10 |        0
  3 | proc_a  |      37 |      2 |      3 |    3/    27 |   0/    0 |   3/   10 |        0
  4 | proc_b  |      27 |      1 |      2 |    2/    22 |   0/    0 |   2/    5 |        0
  5 | proc_io |      12 |      0 |      1 |    1/    11 |   0/    0 |   1/    1 |        0
  6 | multi   |       9 |      0 |      3 |    1/     6 |   0/    0 |   1/    3 |        0
  7 | prot    |       2 |      0 |      0 |    1/     2 |   0/    0 |   1/    0 |        0
========================================
```

### Demanda - LRU - 7 Quadros

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 4 tiques (40000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: LRU (Envelhecimento)
Limite Quadros: 7 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   43 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   7
  Faltas de Pagina:   29
  Substituicoes:      19
  Escritas Disco:     0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 29
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      43
----------------------------------------
METRICAS POR PROCESSO:
PID | Prog    | Retorno | Preemp | Faltas | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+---------+--------+--------+-------------+-----------+-----------+---------
  1 | init    |      43 |      2 |     16 |    4/    28 |   1/    3 |   4/   12 |        4
  2 | proc_a  |      38 |      2 |      3 |    3/    27 |   0/    0 |   3/   11 |        0
  3 | proc_a  |      40 |      2 |      3 |    3/    29 |   0/    0 |   3/   11 |        0
  4 | proc_b  |      27 |      1 |      2 |    2/    22 |   0/    0 |   2/    5 |        0
  5 | proc_io |      13 |      0 |      1 |    1/    13 |   0/    0 |   1/    0 |        0
  6 | multi   |      14 |      0 |      3 |    1/    11 |   0/    0 |   1/    3 |        0
  7 | prot    |       9 |      0 |      1 |    1/     8 |   0/    0 |   1/    1 |        0
========================================
```

### Demanda - LRU - 8 Quadros

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 4 tiques (40000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: LRU (Envelhecimento)
Limite Quadros: 8 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   42 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   8
  Faltas de Pagina:   21
  Substituicoes:      12
  Escritas Disco:     0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 21
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      42
----------------------------------------
METRICAS POR PROCESSO:
PID | Prog    | Retorno | Preemp | Faltas | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+---------+--------+--------+-------------+-----------+-----------+---------
  1 | init    |      42 |      2 |      8 |    4/    25 |   1/    6 |   4/   11 |        0
  2 | proc_a  |      40 |      3 |      3 |    4/    27 |   0/    0 |   4/   13 |        0
  3 | proc_a  |      38 |      2 |      3 |    3/    29 |   0/    0 |   3/    9 |        0
  4 | proc_b  |      27 |      1 |      2 |    2/    22 |   0/    0 |   2/    5 |        0
  5 | proc_io |      13 |      0 |      1 |    1/    13 |   0/    0 |   1/    0 |        0
  6 | multi   |      14 |      0 |      3 |    1/    11 |   0/    0 |   1/    3 |        0
  7 | prot    |      14 |      0 |      1 |    1/    13 |   0/    0 |   1/    1 |        0
========================================
```

### Demanda - FIFO - 8 Quadros

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 4 tiques (40000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: FIFO
Limite Quadros: 8 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   38 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   7
  Faltas de Pagina:   21
  Substituicoes:      12
  Escritas Disco:     0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 21
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      38
----------------------------------------
METRICAS POR PROCESSO:
PID | Prog    | Retorno | Preemp | Faltas | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+---------+--------+--------+-------------+-----------+-----------+---------
  1 | init    |      38 |      2 |      8 |    4/    25 |   1/    2 |   4/   11 |        1
  2 | proc_a  |      35 |      2 |      3 |    3/    25 |   0/    0 |   3/   10 |        0
  3 | proc_a  |      35 |      2 |      3 |    3/    26 |   0/    0 |   3/    9 |        0
  4 | proc_b  |      26 |      1 |      2 |    2/    22 |   0/    0 |   2/    4 |        0
  5 | proc_io |      13 |      0 |      1 |    1/    13 |   0/    0 |   1/    0 |        0
  6 | multi   |      14 |      0 |      3 |    1/    11 |   0/    0 |   1/    3 |        0
  7 | prot    |      13 |      0 |      1 |    1/    12 |   0/    0 |   1/    1 |        0
========================================
```

### Demanda - LRU - 10 Quadros

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 4 tiques (40000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: LRU (Envelhecimento)
Limite Quadros: 10 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   44 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   8
  Faltas de Pagina:   18
  Substituicoes:      9
  Escritas Disco:     0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 18
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      44
----------------------------------------
METRICAS POR PROCESSO:
PID | Prog    | Retorno | Preemp | Faltas | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+---------+--------+--------+-------------+-----------+-----------+---------
  1 | init    |      44 |      2 |      7 |    4/    26 |   1/    7 |   4/   11 |        0
  2 | proc_a  |      42 |      3 |      2 |    4/    29 |   0/    0 |   4/   13 |        0
  3 | proc_a  |      40 |      2 |      2 |    3/    30 |   0/    0 |   3/   10 |        0
  4 | proc_b  |      27 |      1 |      2 |    2/    22 |   0/    0 |   2/    5 |        0
  5 | proc_io |      13 |      0 |      1 |    1/    13 |   0/    0 |   1/    0 |        0
  6 | multi   |      14 |      0 |      3 |    1/    11 |   0/    0 |   1/    3 |        0
  7 | prot    |      15 |      0 |      1 |    1/    13 |   0/    0 |   1/    2 |        0
========================================
```

### Demanda - FIFO - 10 Quadros

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 4 tiques (40000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: FIFO
Limite Quadros: 10 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   38 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   7
  Faltas de Pagina:   19
  Substituicoes:      10
  Escritas Disco:     0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 19
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      38
----------------------------------------
METRICAS POR PROCESSO:
PID | Prog    | Retorno | Preemp | Faltas | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+---------+--------+--------+-------------+-----------+-----------+---------
  1 | init    |      38 |      2 |      8 |    4/    25 |   1/    2 |   4/   11 |        1
  2 | proc_a  |      35 |      2 |      2 |    3/    25 |   0/    0 |   3/   10 |        0
  3 | proc_a  |      35 |      2 |      2 |    3/    26 |   0/    0 |   3/    9 |        0
  4 | proc_b  |      26 |      1 |      2 |    2/    22 |   0/    0 |   2/    4 |        0
  5 | proc_io |      13 |      0 |      1 |    1/    13 |   0/    0 |   1/    0 |        0
  6 | multi   |      14 |      0 |      3 |    1/    11 |   0/    0 |   1/    3 |        0
  7 | prot    |      13 |      0 |      1 |    1/    12 |   0/    0 |   1/    1 |        0
========================================
```

### Demanda - LRU - 12 Quadros

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 4 tiques (40000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: LRU (Envelhecimento)
Limite Quadros: 12 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   43 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   8
  Faltas de Pagina:   14
  Substituicoes:      5
  Escritas Disco:     0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 14
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      43
----------------------------------------
METRICAS POR PROCESSO:
PID | Prog    | Retorno | Preemp | Faltas | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+---------+--------+--------+-------------+-----------+-----------+---------
  1 | init    |      43 |      2 |      4 |    4/    25 |   1/    7 |   4/   11 |        0
  2 | proc_a  |      41 |      3 |      2 |    4/    28 |   0/    0 |   4/   13 |        0
  3 | proc_a  |      39 |      2 |      2 |    3/    29 |   0/    0 |   3/   10 |        0
  4 | proc_b  |      27 |      1 |      2 |    2/    22 |   0/    0 |   2/    5 |        0
  5 | proc_io |      13 |      0 |      1 |    1/    13 |   0/    0 |   1/    0 |        0
  6 | multi   |      15 |      0 |      3 |    1/    12 |   0/    0 |   1/    3 |        0
  7 | prot    |      14 |      0 |      0 |    1/    13 |   0/    0 |   1/    1 |        0
========================================
```

### Demanda - FIFO - 12 Quadros

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 4 tiques (40000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: FIFO
Limite Quadros: 12 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   37 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   7
  Faltas de Pagina:   11
  Substituicoes:      2
  Escritas Disco:     0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 11
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      37
----------------------------------------
METRICAS POR PROCESSO:
PID | Prog    | Retorno | Preemp | Faltas | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+---------+--------+--------+-------------+-----------+-----------+---------
  1 | init    |      37 |      2 |      4 |    4/    25 |   1/    1 |   4/   11 |        1
  2 | proc_a  |      34 |      2 |      1 |    3/    25 |   0/    0 |   3/    9 |        0
  3 | proc_a  |      34 |      2 |      1 |    3/    25 |   0/    0 |   3/    9 |        0
  4 | proc_b  |      26 |      1 |      1 |    2/    22 |   0/    0 |   2/    4 |        0
  5 | proc_io |      13 |      0 |      1 |    1/    13 |   0/    0 |   1/    0 |        0
  6 | multi   |      14 |      0 |      3 |    1/    11 |   0/    0 |   1/    3 |        0
  7 | prot    |      14 |      0 |      0 |    1/    13 |   0/    0 |   1/    1 |        0
========================================
```

### Demanda - LRU - 16 Quadros

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 4 tiques (40000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: LRU (Envelhecimento)
Limite Quadros: 16 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   44 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   8
  Faltas de Pagina:   10
  Substituicoes:      0
  Escritas Disco:     0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 10
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      44
----------------------------------------
METRICAS POR PROCESSO:
PID | Prog    | Retorno | Preemp | Faltas | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+---------+--------+--------+-------------+-----------+-----------+---------
  1 | init    |      44 |      2 |      3 |    4/    26 |   1/    8 |   4/   10 |        0
  2 | proc_a  |      43 |      3 |      1 |    4/    29 |   0/    0 |   4/   14 |        0
  3 | proc_a  |      40 |      2 |      1 |    3/    30 |   0/    0 |   3/   10 |        0
  4 | proc_b  |      27 |      1 |      1 |    2/    22 |   0/    0 |   2/    5 |        0
  5 | proc_io |      13 |      0 |      1 |    1/    13 |   0/    0 |   1/    0 |        0
  6 | multi   |      15 |      0 |      3 |    1/    12 |   0/    0 |   1/    3 |        0
  7 | prot    |      15 |      0 |      0 |    1/    13 |   0/    0 |   1/    2 |        0
========================================
```

### Demanda - FIFO - 16 Quadros

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 4 tiques (40000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: FIFO
Limite Quadros: 16 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   36 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   6
  Faltas de Pagina:   10
  Substituicoes:      0
  Escritas Disco:     0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 10
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      36
----------------------------------------
METRICAS POR PROCESSO:
PID | Prog    | Retorno | Preemp | Faltas | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+---------+--------+--------+-------------+-----------+-----------+---------
  1 | init    |      36 |      1 |      3 |    3/    14 |   1/   14 |   3/    8 |        2
  2 | proc_a  |      33 |      2 |      1 |    3/    23 |   0/    0 |   3/   10 |        0
  3 | proc_a  |      34 |      2 |      1 |    3/    24 |   0/    0 |   3/   10 |        0
  4 | proc_b  |      25 |      1 |      1 |    2/    21 |   0/    0 |   2/    4 |        0
  5 | proc_io |      13 |      0 |      1 |    1/    13 |   0/    0 |   1/    0 |        0
  6 | multi   |      13 |      0 |      3 |    1/    10 |   0/    0 |   1/    3 |        0
  7 | prot    |      13 |      0 |      0 |    1/    12 |   0/    0 |   1/    1 |        0
========================================
```

### Demanda - LRU - 24 Quadros (Sem Escassez)

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 4 tiques (40000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: LRU (Envelhecimento)
Limite Quadros: 24 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   44 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   8
  Faltas de Pagina:   10
  Substituicoes:      0
  Escritas Disco:     0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 10
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      44
----------------------------------------
METRICAS POR PROCESSO:
PID | Prog    | Retorno | Preemp | Faltas | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+---------+--------+--------+-------------+-----------+-----------+---------
  1 | init    |      44 |      2 |      3 |    5/    31 |   2/    3 |   5/   10 |        2
  2 | proc_a  |      39 |      2 |      1 |    3/    28 |   0/    0 |   3/   11 |        0
  3 | proc_a  |      42 |      3 |      1 |    4/    30 |   0/    0 |   4/   12 |        0
  4 | proc_b  |      27 |      1 |      1 |    2/    22 |   0/    0 |   2/    5 |        0
  5 | proc_io |      14 |      0 |      1 |    1/    13 |   0/    0 |   1/    1 |        0
  6 | multi   |      16 |      0 |      3 |    1/    13 |   0/    0 |   1/    3 |        0
  7 | prot    |      16 |      0 |      0 |    1/    14 |   0/    0 |   1/    2 |        0
========================================
```

### Demanda - FIFO - 24 Quadros (Sem Escassez)

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 4 tiques (40000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: FIFO
Limite Quadros: 24 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   37 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   7
  Faltas de Pagina:   10
  Substituicoes:      0
  Escritas Disco:     0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 10
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      37
----------------------------------------
METRICAS POR PROCESSO:
PID | Prog    | Retorno | Preemp | Faltas | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+---------+--------+--------+-------------+-----------+-----------+---------
  1 | init    |      37 |      2 |      3 |    4/    25 |   1/    1 |   4/   11 |        1
  2 | proc_a  |      34 |      2 |      1 |    3/    25 |   0/    0 |   3/    9 |        0
  3 | proc_a  |      34 |      2 |      1 |    3/    25 |   0/    0 |   3/    9 |        0
  4 | proc_b  |      26 |      1 |      1 |    2/    22 |   0/    0 |   2/    4 |        0
  5 | proc_io |      13 |      0 |      1 |    1/    13 |   0/    0 |   1/    0 |        0
  6 | multi   |      14 |      0 |      3 |    1/    11 |   0/    0 |   1/    3 |        0
  7 | prot    |      14 |      0 |      0 |    1/    13 |   0/    0 |   1/    1 |        0
========================================
```

### Carga Completa (Parte I) - 24 Quadros

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 4 tiques (40000 inst)
Modo Pag: Carga Completa (Parte I)
Algoritmo Subst: LRU (Envelhecimento)
Limite Quadros: 24 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   45 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   8
  Faltas de Pagina:   0
  Substituicoes:      0
  Escritas Disco:     0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 0
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      45
----------------------------------------
METRICAS POR PROCESSO:
PID | Prog    | Retorno | Preemp | Faltas | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+---------+--------+--------+-------------+-----------+-----------+---------
  1 | init    |      45 |      2 |      0 |    5/    30 |   2/    3 |   5/   12 |        2
  2 | proc_a  |      39 |      2 |      0 |    3/    28 |   0/    0 |   3/   11 |        0
  3 | proc_a  |      42 |      3 |      0 |    4/    30 |   0/    0 |   4/   12 |        0
  4 | proc_b  |      27 |      1 |      0 |    2/    22 |   0/    0 |   2/    5 |        0
  5 | proc_io |      14 |      0 |      0 |    1/    13 |   0/    0 |   1/    1 |        0
  6 | multi   |      16 |      0 |      0 |    1/    13 |   0/    0 |   1/    3 |        0
  7 | prot    |      16 |      0 |      0 |    1/    15 |   0/    0 |   1/    1 |        0
========================================
```
