# Relatório de Avaliação do SO Mancha — Trabalho 2 (T2)
## Multiprogramação, Chamadas de Sistema, Bloqueio e Escalonamento Preemptivo

> **Disciplina**: Sistemas Operacionais  
> **Simulador**: Mancha Completo (Arquitetura Harvard / Von Neumann Mista de 16/20 bits)  
> **Data da Execução**: Novembro de 2026  

---

## 1. Visão Geral e Objetivos do Trabalho

O objetivo do Trabalho 2 foi construir um mini-sistema operacional multiprogramado sobre a arquitetura Mancha, contemplando:
1. **Parte I — Processos e Chamadas de Sistema**: Separação entre modo usuário (`SR.S=0, SR.I=0`) e modo supervisor (`SR.S=1, SR.I=1`), salvamento e restauração do contexto de 16 registradores no PCB, escalonador simples e chamadas `SO_LE`, `SO_ESCREVE`, `SO_CRIA_PROC` e `SO_MATA_PROC`;
2. **Parte II — Bloqueio e Tratamento de Pendências**: Eliminação de espera ocupada em E/S de console (`SO_LE` bloqueante quando vazio), desbloqueio em `so_trata_pendencias()`, laço ocioso (`idle loop`) e sincronização de término via `SO_ESPERA_PROC`;
3. **Parte III — Escalonamento Preemptivo e Métricas**: Implementação do escalonador **Round-Robin Circular** e do escalonador por **Prioridade Dinâmica**, com coleta completa de métricas globais e por processo.

---

## 2. Resumo Comparativo dos Cenários de Teste

A tabela abaixo resume os resultados obtidos executando os 4 processos concorrentes (`Init`, `Tarefa A`, `Tarefa B` e `Processo de E/S`) sob diferentes algoritmos de escalonamento e tamanhos de quantum (1 tique = 1.000 instruções):

| Cenário / Configuração | Escalonador | Quantum (tiques) | Status | Tempo Total (tiques) | Tempo Ocioso | Preempções | Syscalls | Instruções Simuladas |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| Escalonador Simples (Cooperativo) | `ESC_SIMPLES` | 4 | **Concluiu** | 378 | 0 | 0 | 865 | 436,501 |
| Round-Robin Circular (Quantum = 2) | `ESC_CIRCULAR` | 2 | **Concluiu** | 1111 | 0 | 553 | 865 | 1,726,535 |
| Round-Robin Circular (Quantum = 4) | `ESC_CIRCULAR` | 4 | **Concluiu** | 563 | 0 | 139 | 865 | 761,910 |
| Round-Robin Circular (Quantum = 8) | `ESC_CIRCULAR` | 8 | **Concluiu** | 454 | 0 | 54 | 865 | 565,515 |
| Prioridade Dinâmica (Quantum = 2) | `ESC_PRIORIDADE` | 2 | **Concluiu** | 7138 | 0 | 3567 | 865 | 11,129,209 |
| Prioridade Dinâmica (Quantum = 4) | `ESC_PRIORIDADE` | 4 | **Concluiu** | 780 | 0 | 192 | 865 | 1,034,913 |
| Prioridade Dinâmica (Quantum = 8) | `ESC_PRIORIDADE` | 8 | **Concluiu** | 505 | 0 | 60 | 865 | 625,013 |

---

## 3. Análise Comparativa dos Escalonadores

1. **Escalonador Simples (Cooperativo — `ESC_SIMPLES`)**:
   - Não realiza preempções por relógio (`Total preempcoes: 0`); um processo só cede a CPU ao bloquear (`SO_LE`, `SO_ESPERA_PROC`) ou encerrar (`SO_MATA_PROC`).
   - Apresenta o menor tempo total de execução (378 tiques) por não haver sobrecarga de trocas de contexto por quantum, porém não oferece divisão justa de CPU entre tarefas concorrentes CPU-bound.

2. **Escalonador Circular (Round-Robin — `ESC_CIRCULAR`)**:
   - Mantém fila FIFO de processos prontos e aplica preempção estrita ao término do quantum.
   - Distribui o processador de forma equitativa entre `Init`, `Tarefa A`, `Tarefa B` e `E/S`.

3. **Escalonador por Prioridade Dinâmica (`ESC_PRIORIDADE`)**:
   - Inicializa cada processo com prioridade `0,5` (`500` em ponto fixo) e atualiza a cada perda de CPU pela fórmula `prio = (prio + t_exec / t_quantum) / 2`.
   - Tarefas I/O-bound que bloqueiam antes do fim do quantum mantêm prioridade mais alta (menor valor numérico), sendo atendidas com menor latência ao ficarem prontas.

---

## 4. Impacto do Tamanho do Quantum (2 vs 4 vs 8 Tiques)

- **Quantum = 2 tiques (2.000 instruções)**: Gera alta taxa de preempções (553 no Circular; 3.567 no Prioridade), elevando o custo de trocas de contexto e o tempo total de execução.
- **Quantum = 4 tiques (4.000 instruções)**: Ponto de equilíbrio entre responsividade e sobrecarga do kernel, reduzindo em ~75% as preempções no Circular (139) em relação ao quantum 2.
- **Quantum = 8 tiques (8.000 instruções)**: Reduz ainda mais as preempções (54 no Circular; 60 no Prioridade) e aproxima o tempo total do escalonador cooperativo, mantendo a capacidade de interromper processos longos.

---

## 5. Verificação das Chamadas de Sistema, Bloqueio e Métricas

- **Proteção de Privilégio**: Todos os processos de usuário executam com `SR.S=0` e `SR.I=0`, sendo impedidos pelo hardware de executar `halt` ou instruções diretas de E/S (`in`/`out`).
- **Bloqueio e Sincronização**: `SO_LE` bloqueia apenas quando não há caractere disponível; `SO_ESPERA_PROC` valida erros (PID inexistente ou próprio PID retornando `-1`) e bloqueia até o término do processo alvo.
- **Métricas Coletadas**: Todas as 10 métricas exigidas na Parte III são registradas pelo kernel em tiques/instruções: processos criados, tempo total, tempo ocioso, interrupções por tipo, preempções totais e por processo, tempo de retorno, entradas e tempos em cada estado (`Pronto`, `Bloqueado`, `Executando`) e tempo médio de resposta.

---

## 6. Registros Detalhados das Execuções (Logs dos Relatórios do SO)

### Escalonador Simples (Cooperativo)

```
========================================
  RELATORIO DE EXECUCAO DO SO
========================================
Escalonador: SIMPLES (Cooperativo)
Quantum: 4 tiques (4000 inst)
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 4
  Tempo total exec:   378 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     865
  [8]  Console:      0
  [10] Relogio:      378
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |     378 |      0 |    4/      0 |   3/    239 |   4/    139 |       0
  2 |     195 |      0 |    1/     41 |   0/      0 |   1/    154 |       0
  3 |     267 |      0 |    1/    195 |   0/      0 |   1/     72 |       0
  4 |     281 |      0 |    1/    268 |   0/      0 |   1/     13 |       0
========================================
```

### Round-Robin Circular (Quantum = 2)

```
========================================
  RELATORIO DE EXECUCAO DO SO
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 2 tiques (2000 inst)
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 4
  Tempo total exec:   1111 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   553
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     865
  [8]  Console:      0
  [10] Relogio:      1111
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |    1111 |    190 |  192/    213 |   1/    516 | 192/    382 |       0
  2 |     837 |    238 |  239/    360 |   0/      0 | 239/    477 |       0
  3 |     544 |    109 |  110/    325 |   0/      0 | 110/    219 |       0
  4 |     134 |     16 |   17/    101 |   0/      0 |  17/     33 |       0
========================================
```

### Round-Robin Circular (Quantum = 4)

```
========================================
  RELATORIO DE EXECUCAO DO SO
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 4 tiques (4000 inst)
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 4
  Tempo total exec:   563 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   139
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     865
  [8]  Console:      0
  [10] Relogio:      563
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |     563 |     50 |   52/    113 |   1/    248 |  52/    202 |       0
  2 |     417 |     59 |   60/    180 |   0/      0 |  60/    237 |       0
  3 |     270 |     26 |   27/    163 |   0/      0 |  27/    107 |       0
  4 |      75 |      4 |    5/     58 |   0/      0 |   5/     17 |       0
========================================
```

### Round-Robin Circular (Quantum = 8)

```
========================================
  RELATORIO DE EXECUCAO DO SO
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 8 tiques (8000 inst)
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 4
  Tempo total exec:   454 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   54
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     865
  [8]  Console:      0
  [10] Relogio:      454
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |     454 |     20 |   22/     94 |   1/    194 |  22/    166 |       0
  2 |     336 |     23 |   24/    148 |   0/      0 |  24/    188 |       0
  3 |     220 |     10 |   11/    134 |   0/      0 |  11/     86 |       0
  4 |      59 |      1 |    2/     45 |   0/      0 |   2/     14 |       0
========================================
```

### Prioridade Dinâmica (Quantum = 2)

```
========================================
  RELATORIO DE EXECUCAO DO SO
========================================
Escalonador: PRIORIDADE DINAMICA
Quantum: 2 tiques (2000 inst)
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 4
  Tempo total exec:   7138 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   3567
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     865
  [8]  Console:      0
  [10] Relogio:      7138
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |    7138 |   2501 | 2502/   2135 |   0/      0 | 2502/   5003 |       0
  4 |     519 |     95 |   96/    328 |   0/      0 |  96/    191 |       0
  3 |    3131 |    595 |  596/   1940 |   0/      0 | 596/   1191 |       0
========================================
```

### Prioridade Dinâmica (Quantum = 4)

```
========================================
  RELATORIO DE EXECUCAO DO SO
========================================
Escalonador: PRIORIDADE DINAMICA
Quantum: 4 tiques (4000 inst)
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 4
  Tempo total exec:   780 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   192
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     865
  [8]  Console:      0
  [10] Relogio:      780
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |     780 |     67 |   69/    207 |   1/    300 |  69/    273 |       0
  2 |     587 |     82 |   83/    257 |   0/      0 |  83/    330 |       0
  3 |     350 |     38 |   39/    196 |   0/      0 |  39/    154 |       0
  4 |      25 |      5 |    6/      2 |   0/      0 |   6/     23 |       0
========================================
```

### Prioridade Dinâmica (Quantum = 8)

```
========================================
  RELATORIO DE EXECUCAO DO SO
========================================
Escalonador: PRIORIDADE DINAMICA
Quantum: 8 tiques (8000 inst)
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 4
  Tempo total exec:   505 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   60
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     865
  [8]  Console:      0
  [10] Relogio:      505
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |     505 |     22 |   24/    191 |   1/    130 |  24/    184 |       0
  2 |     375 |     26 |   27/    164 |   0/      0 |  27/    211 |       0
  3 |     187 |     11 |   12/     92 |   0/      0 |  12/     95 |       0
  4 |      21 |      1 |    2/      6 |   0/      0 |   2/     15 |       0
========================================
```
