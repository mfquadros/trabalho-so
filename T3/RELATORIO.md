# Relatório de Avaliação do SO Mancha — Trabalho 3 (T3)
## Paginação, Processos de Usuário Isolados e Substituição de Páginas

> **Disciplina**: Sistemas Operacionais  
> **Simulador**: Mancha Completo (Arquitetura Harvard / Von Neumann Mista de 16/20 bits)  
> **Data da Execução**: Dezembro de 2026  

---

## 1. Visão Geral e Objetivos do Trabalho

O objetivo do Trabalho 3 foi estender o mini-sistema operacional desenvolvido no T2 para suportar:
1. **Parte I — Carga Completa com Isolamento Real por Páginas**: Eliminar endereços físicos de carga fixos; compilar processos a partir do endereço virtual 0 e utilizar a MMU em hardware com tabela de páginas de dois níveis (entradas 0–127 para código, 128–255 para dados);
2. **Parte II — Carregamento de Código por Demanda (Lazy Demand Paging)**: Inicializar processos apenas com o quadro de dados/pilha alocado, tratando a Interrupção 5 (ausência de quadro) para buscar páginas de código sob demanda a partir do disco simulado;
3. **Parte III — Algoritmos de Substituição de Páginas e Métricas**: Implementar e comparar os algoritmos **FIFO** e **LRU por Envelhecimento (15 bits)**, investigando o comportamento sob escassez artificial de quadros físicos, determinando o limite mínimo viável de memória e comparando os escalonadores sob paginação.

---

## 2. Resumo Comparativo dos Cenários de Memória

A tabela abaixo resume os resultados obtidos com os 7 processos de teste executando concorrentemente (`Init`, `Comp_A` instâncias 1 e 2, `Comp_B`, `IO`, `Multipage` e `Proteção`):

| Cenário / Algoritmo | Quadros Usuário | Status | Faltas de Página | Substituições | Preempções | Tempo Total (tiques) | Instruções Simuladas |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| Demanda - LRU - 4 Quadros | 4 | **Concluiu** | 161 | 153 | 10 | 49 | 635,193 |
| Demanda - LRU - 5 Quadros | 5 | *Falhou (Sem Quadros)* | 51 | 50 | 7 | 30 | 413,966 |
| Demanda - LRU - 6 Quadros | 6 | **Concluiu** | 45 | 35 | 8 | 45 | 586,545 |
| Demanda - LRU - 7 Quadros | 7 | **Concluiu** | 29 | 19 | 7 | 43 | 567,101 |
| Demanda - LRU - 8 Quadros | 8 | **Concluiu** | 21 | 12 | 8 | 42 | 563,310 |
| Demanda - FIFO - 8 Quadros | 8 | **Concluiu** | 21 | 12 | 7 | 38 | 511,235 |
| Demanda - LRU - 10 Quadros | 10 | **Concluiu** | 18 | 9 | 8 | 44 | 574,263 |
| Demanda - FIFO - 10 Quadros | 10 | **Concluiu** | 19 | 10 | 7 | 38 | 512,157 |
| Demanda - LRU - 12 Quadros | 12 | **Concluiu** | 14 | 5 | 8 | 43 | 575,180 |
| Demanda - FIFO - 12 Quadros | 12 | **Concluiu** | 11 | 2 | 7 | 37 | 500,770 |
| Demanda - LRU - 16 Quadros | 16 | **Concluiu** | 10 | 0 | 8 | 44 | 578,702 |
| Demanda - FIFO - 16 Quadros | 16 | **Concluiu** | 10 | 0 | 6 | 36 | 498,033 |
| Demanda - LRU - 24 Quadros (Sem Escassez) | 24 | **Concluiu** | 10 | 0 | 8 | 44 | 597,932 |
| Demanda - FIFO - 24 Quadros (Sem Escassez) | 24 | **Concluiu** | 10 | 0 | 7 | 37 | 502,138 |
| Carga Completa (Parte I) - 24 Quadros | 24 | **Concluiu** | 0 | 0 | 8 | 45 | 607,704 |

---

## 3. Determinação do Limite Mínimo de Quadros Físicos

Conforme solicitado explicitamente na **Parte III** das instruções, determinou-se experimentalmente o número mínimo de quadros de usuário que permite a conclusão de todos os processos de teste:

- **Com 4 quadros**: Parte dos processos filhos falha logo em `SO_CRIA_PROC` (por falta de quadros de dados), e apenas o subconjunto que coube em memória executa até o fim (161 faltas, 153 substituições).
- **Com 5 quadros**: A execução **falha** (para em ~414K passos sem concluir todos os filhos).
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

| Métrica | Carga Completa (Parte I) | Carregamento por Demanda (Partes II/III) |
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

## 6. Comparativo de Escalonadores no T3 (Simples vs Circular vs Prioridade)

Mantendo a configuração padrão de memória do T3 (**Por Demanda, LRU, 8 quadros**), executaram-se os mesmos 7 processos sob os 3 escalonadores do sistema (no mesmo modelo do T2):

| Escalonador | Quantum | Tempo Total (tiques) | Ocioso | Preempções | Faltas | Subst. | Syscalls | Retorno por Processo (PID 1..7) |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|---|
| Escalonador Simples (Cooperativo, Q=4) | 4 | 51 | 0 | 0 | 67 | 58 | 287 | `51, 26, 36, 41, 42, 43, 43` |
| Round-Robin Circular (Quantum = 2) | 2 | 50 | 0 | 23 | 43 | 34 | 287 | `50, 48, 42, 23, 7, 25, 8` |
| Round-Robin Circular (Quantum = 4 - Padrão) | 4 | 42 | 0 | 8 | 21 | 12 | 287 | `42, 40, 38, 27, 13, 14, 14` |
| Round-Robin Circular (Quantum = 8) | 8 | 42 | 0 | 3 | 21 | 12 | 287 | `42, 38, 40, 27, 27, 28, 27` |
| Prioridade Dinâmica (Quantum = 2) | 2 | 48 | 0 | 23 | 25 | 16 | 287 | `48, 46, 39, 27, 3, 4, 2` |
| Prioridade Dinâmica (Quantum = 4) | 4 | 45 | 0 | 9 | 37 | 28 | 287 | `45, 44, 42, 31, 13, 18, 5` |
| Prioridade Dinâmica (Quantum = 8) | 8 | 42 | 0 | 3 | 21 | 12 | 287 | `42, 38, 40, 27, 27, 28, 27` |

**Conclusão sobre o Escalonador Circular vs Simples e Prioridade no T3**:
- Em comparação ao **Simples (Cooperativo)** (`51` tiques, `67` faltas, `58` substituições), o **Circular (Q=4 e Q=8)** vence em tempo total (`42` tiques) e em faltas/substituições (`21` faltas / `12` substituições), pois reparte a CPU permitindo que processos curtos (`proc_io`, `prot`) liberem seus quadros de dados mais cedo, reduzindo a pressão sobre o pool de 8 quadros. Já com quantum muito pequeno (`Q=2`), o Circular sofre mais alternâncias (`23` preempções, `43` faltas, `50` tiques), perdendo localidade.
- Em comparação à **Prioridade Dinâmica**, o **Circular (Q=4)** apresenta menos faltas de página (`21` vs `37` em Q=4) e menos substituições (`12` vs `28`), pois mantém ordem previsível na fila de prontos; por outro lado, a Prioridade Dinâmica reduz o tempo de retorno de tarefas curtas/recém-desbloqueadas (ex.: `prot` encerra em `5` tiques na Prioridade Q=4 contra `14` no Circular Q=4) e empata com o Circular em `Q=8` (`42` tiques, `21` faltas).

---

## 7. Proteção de Memória, Pilha, Falha de Segmentação (Segfault) e `prog_id` vs `PID`

### 7.1. Proteção Global e Pilha por Processo
- **Proteção vale para TODOS os processos**: Na criação (`so_cria_proc_interno`) e na falta sob demanda (`so_trata_pagina_ausente`), todas as entradas de código `0..n-1` recebem `ENTRADA_CODIGO` (`tipo 1`, somente leitura) e a entrada `128` de dados recebe `ENTRADA_DADOS` (`tipo 3`). O handler `so_trata_violacao_protecao` não testa `prog_id` — encerra qualquer processo que tente escrever em código. O `prog_protecao` é apenas o teste que dispara a Int 1 propositalmente.
- **Pilha**: Cada processo recebe exatamente **1 quadro físico** fixo para dados/pilha (`q_dados`), com `sp` inicial no topo da página virtual de dados (`512` no caso geral; `1024` no `prog_protecao`, onde as entradas 128 e 129 mapeiam o mesmo quadro físico para que a escrita no endereço virtual `0` atinja a área de código mapeada na entrada 128).

### 7.2. Mapeamento `prog_id` vs `PID` vs `Syscall`
Para evitar ambiguidade entre identificadores numéricos distintos:

| `prog_id` (catálogo) | Programa | Setor inicial (`disco.img`) | PID no `make batch` padrão |
|:---:|---|:---:|:---:|
| `0` (`PROG_INIT`) | `init` | 0–2 | `1` |
| `1` (`PROG_COMP_A`) | `proc_a` (instância 1) | 3 | `2` |
| `1` (`PROG_COMP_A`) | `proc_a` (instância 2) | 3 | `3` |
| `2` (`PROG_COMP_B`) | `proc_b` | 4 | `4` |
| `3` (`PROG_IO`) | `proc_io` | 5 | `5` |
| `4` (`PROG_MULTIPAGE`) | `multi` | 6–8 | `6` |
| `5` (`PROG_PROTECAO`) | `prot` | 9 | `7` |
| `6` (`PROG_SEGFAULT`) | `segf` (cenário isolado) | 42 | *(apenas em `CONFIG_TESTE_SEGFAULT=1`)* |

> **Atenção aos namespaces do número 5**: `PID 5` é o processo `proc_io`; `PROG_PROTECAO = 5` é o `prog_id` no catálogo do disco (cujo processo recebe `PID 7`); `SO_ESPERA_PROC = 5` é o número da chamada de sistema — são três namespaces independentes.

### 7.3. Verificação de Violação de Proteção (Int 1) e Segmentation Fault (Int 5)
1. **Violação de Proteção (Int 1 — `prog_protecao`)**: Escrita no endereço virtual `0` (código `tipo 1`) dispara Int 1 e encerra o processo faltoso sem afetar os demais.
2. **Segmentation Fault (Int 5 — `prog_segfault`, cenário separado)**: Leitura em endereço virtual inválido (`0x0400`, página de dados 2 não mapeada, `tipo 0`) dispara a Int 5 e é interceptada por `so_trata_pagina_ausente`, encerrando apenas o processo faltoso (`Falhas Seg (Int 5): 1`, `Concluiu: SIM`).

### 7.4. Leitura da tabela de métricas por processo
Na tabela transposta da seção 8, as colunas são os PIDs (1 a 7 na carga padrão; 1 a 8 no cenário de segfault) e as linhas são as métricas. Os tempos por estado aparecem em duas linhas separadas: `(x)` é o número de vezes que o processo entrou naquele estado e `(t)` é o tempo total nele, em tiques de relógio.
A linha `Resp.Med` é o tempo médio de resposta em tiques: o tempo entre o desbloqueio de um processo e seu próximo despacho (`t_desbloqueou`, acumulado em `so_muda_estado`). Na carga padrão é `0` para todos os processos, mas não é sempre zero: em 9 dos 23 cenários o `init` (PID 1) registra de 1 a 4 tiques, porque ele bloqueia em `SO_ESPERA_PROC` esperando os filhos morrerem e nem sempre é despachado no mesmo tique em que é acordado. Os demais processos registram `0` em todos os cenários.


---

## 8. Registros Detalhados das Execuções (Logs dos Relatórios do SO)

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
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 161
  [7]  Syscalls:     262
  [8]  Console:      0
  [10] Relogio:      49
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      49 |      16 |      25 |      15 |       5 |      15 |       5
Preemp      |       4 |       1 |       2 |       1 |       0 |       2 |       0
Faltas      |      85 |       2 |       3 |       2 |       1 |      67 |       1
Pronto (x)  |       6 |       2 |       3 |       2 |       1 |       3 |       1
Pronto (t)  |      24 |      12 |      17 |       9 |       3 |       4 |       5
Bloq (x)    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       7 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       6 |       2 |       3 |       2 |       1 |       3 |       1
Exec (t)    |      18 |       4 |       8 |       6 |       2 |      11 |       0
Resp.Med    |       0 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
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
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 0
  [5]  Falta Pagina: 51
  [7]  Syscalls:     153
  [8]  Console:      0
  [10] Relogio:      30
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5
------------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io
ProgID      |       0 |       1 |       1 |       2 |       3
Retorno     |      30 |       0 |      29 |      18 |       1
Preemp      |       2 |       2 |       2 |       1 |       0
Faltas      |      46 |       2 |       2 |       1 |       0
Pronto (x)  |       3 |       3 |       3 |       2 |       1
Pronto (t)  |      20 |      12 |      15 |      12 |       0
Bloq (x)    |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       0 |       0 |       0 |       0 |       0
Exec (x)    |       3 |       2 |       2 |       1 |       0
Exec (t)    |      10 |       8 |       8 |       4 |       0
Resp.Med    |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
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
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 45
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      45
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      45 |      36 |      37 |      27 |      12 |       9 |       2
Preemp      |       3 |       2 |       2 |       1 |       0 |       0 |       0
Faltas      |      33 |       3 |       3 |       2 |       1 |       3 |       0
Pronto (x)  |       5 |       3 |       3 |       2 |       1 |       1 |       1
Pronto (t)  |      29 |      26 |      27 |      22 |      11 |       6 |       2
Bloq (x)    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       0 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       5 |       3 |       3 |       2 |       1 |       1 |       1
Exec (t)    |      16 |      10 |      10 |       5 |       1 |       3 |       0
Resp.Med    |       0 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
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
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 29
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      43
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      43 |      38 |      40 |      27 |      13 |      14 |       9
Preemp      |       2 |       2 |       2 |       1 |       0 |       0 |       0
Faltas      |      16 |       3 |       3 |       2 |       1 |       3 |       1
Pronto (x)  |       4 |       3 |       3 |       2 |       1 |       1 |       1
Pronto (t)  |      28 |      27 |      29 |      22 |      13 |      11 |       8
Bloq (x)    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       3 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       4 |       3 |       3 |       2 |       1 |       1 |       1
Exec (t)    |      12 |      11 |      11 |       5 |       0 |       3 |       1
Resp.Med    |       4 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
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
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 21
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      42
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      42 |      40 |      38 |      27 |      13 |      14 |      14
Preemp      |       2 |       3 |       2 |       1 |       0 |       0 |       0
Faltas      |       8 |       3 |       3 |       2 |       1 |       3 |       1
Pronto (x)  |       4 |       4 |       3 |       2 |       1 |       1 |       1
Pronto (t)  |      25 |      27 |      29 |      22 |      13 |      11 |      13
Bloq (x)    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       6 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       4 |       4 |       3 |       2 |       1 |       1 |       1
Exec (t)    |      11 |      13 |       9 |       5 |       0 |       3 |       1
Resp.Med    |       0 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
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
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 21
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      38
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      38 |      35 |      35 |      26 |      13 |      14 |      13
Preemp      |       2 |       2 |       2 |       1 |       0 |       0 |       0
Faltas      |       8 |       3 |       3 |       2 |       1 |       3 |       1
Pronto (x)  |       4 |       3 |       3 |       2 |       1 |       1 |       1
Pronto (t)  |      25 |      25 |      26 |      22 |      13 |      11 |      12
Bloq (x)    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       2 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       4 |       3 |       3 |       2 |       1 |       1 |       1
Exec (t)    |      11 |      10 |       9 |       4 |       0 |       3 |       1
Resp.Med    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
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
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 18
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      44
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      44 |      42 |      40 |      27 |      13 |      14 |      15
Preemp      |       2 |       3 |       2 |       1 |       0 |       0 |       0
Faltas      |       7 |       2 |       2 |       2 |       1 |       3 |       1
Pronto (x)  |       4 |       4 |       3 |       2 |       1 |       1 |       1
Pronto (t)  |      26 |      29 |      30 |      22 |      13 |      11 |      13
Bloq (x)    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       7 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       4 |       4 |       3 |       2 |       1 |       1 |       1
Exec (t)    |      11 |      13 |      10 |       5 |       0 |       3 |       2
Resp.Med    |       0 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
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
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 19
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      38
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      38 |      35 |      35 |      26 |      13 |      14 |      13
Preemp      |       2 |       2 |       2 |       1 |       0 |       0 |       0
Faltas      |       8 |       2 |       2 |       2 |       1 |       3 |       1
Pronto (x)  |       4 |       3 |       3 |       2 |       1 |       1 |       1
Pronto (t)  |      25 |      25 |      26 |      22 |      13 |      11 |      12
Bloq (x)    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       2 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       4 |       3 |       3 |       2 |       1 |       1 |       1
Exec (t)    |      11 |      10 |       9 |       4 |       0 |       3 |       1
Resp.Med    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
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
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 14
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      43
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      43 |      41 |      39 |      27 |      13 |      15 |      14
Preemp      |       2 |       3 |       2 |       1 |       0 |       0 |       0
Faltas      |       4 |       2 |       2 |       2 |       1 |       3 |       0
Pronto (x)  |       4 |       4 |       3 |       2 |       1 |       1 |       1
Pronto (t)  |      25 |      28 |      29 |      22 |      13 |      12 |      13
Bloq (x)    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       7 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       4 |       4 |       3 |       2 |       1 |       1 |       1
Exec (t)    |      11 |      13 |      10 |       5 |       0 |       3 |       1
Resp.Med    |       0 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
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
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 11
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      37
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      37 |      34 |      34 |      26 |      13 |      14 |      14
Preemp      |       2 |       2 |       2 |       1 |       0 |       0 |       0
Faltas      |       4 |       1 |       1 |       1 |       1 |       3 |       0
Pronto (x)  |       4 |       3 |       3 |       2 |       1 |       1 |       1
Pronto (t)  |      25 |      25 |      25 |      22 |      13 |      11 |      13
Bloq (x)    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       4 |       3 |       3 |       2 |       1 |       1 |       1
Exec (t)    |      11 |       9 |       9 |       4 |       0 |       3 |       1
Resp.Med    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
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
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 10
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      44
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      44 |      43 |      40 |      27 |      13 |      15 |      15
Preemp      |       2 |       3 |       2 |       1 |       0 |       0 |       0
Faltas      |       3 |       1 |       1 |       1 |       1 |       3 |       0
Pronto (x)  |       4 |       4 |       3 |       2 |       1 |       1 |       1
Pronto (t)  |      26 |      29 |      30 |      22 |      13 |      12 |      13
Bloq (x)    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       8 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       4 |       4 |       3 |       2 |       1 |       1 |       1
Exec (t)    |      10 |      14 |      10 |       5 |       0 |       3 |       2
Resp.Med    |       0 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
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
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 10
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      36
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      36 |      33 |      34 |      25 |      13 |      13 |      13
Preemp      |       1 |       2 |       2 |       1 |       0 |       0 |       0
Faltas      |       3 |       1 |       1 |       1 |       1 |       3 |       0
Pronto (x)  |       3 |       3 |       3 |       2 |       1 |       1 |       1
Pronto (t)  |      14 |      23 |      24 |      21 |      13 |      10 |      12
Bloq (x)    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |      14 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       3 |       3 |       3 |       2 |       1 |       1 |       1
Exec (t)    |       8 |      10 |      10 |       4 |       0 |       3 |       1
Resp.Med    |       2 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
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
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 10
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      44
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      44 |      39 |      42 |      27 |      14 |      16 |      16
Preemp      |       2 |       2 |       3 |       1 |       0 |       0 |       0
Faltas      |       3 |       1 |       1 |       1 |       1 |       3 |       0
Pronto (x)  |       5 |       3 |       4 |       2 |       1 |       1 |       1
Pronto (t)  |      31 |      28 |      30 |      22 |      13 |      13 |      14
Bloq (x)    |       2 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       3 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       5 |       3 |       4 |       2 |       1 |       1 |       1
Exec (t)    |      10 |      11 |      12 |       5 |       1 |       3 |       2
Resp.Med    |       2 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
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
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 10
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      37
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      37 |      34 |      34 |      26 |      13 |      14 |      14
Preemp      |       2 |       2 |       2 |       1 |       0 |       0 |       0
Faltas      |       3 |       1 |       1 |       1 |       1 |       3 |       0
Pronto (x)  |       4 |       3 |       3 |       2 |       1 |       1 |       1
Pronto (t)  |      25 |      25 |      25 |      22 |      13 |      11 |      13
Bloq (x)    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       4 |       3 |       3 |       2 |       1 |       1 |       1
Exec (t)    |      11 |       9 |       9 |       4 |       0 |       3 |       1
Resp.Med    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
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
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 0
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      45
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      45 |      39 |      42 |      27 |      14 |      16 |      16
Preemp      |       2 |       2 |       3 |       1 |       0 |       0 |       0
Faltas      |       0 |       0 |       0 |       0 |       0 |       0 |       0
Pronto (x)  |       5 |       3 |       4 |       2 |       1 |       1 |       1
Pronto (t)  |      30 |      28 |      30 |      22 |      13 |      13 |      15
Bloq (x)    |       2 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       3 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       5 |       3 |       4 |       2 |       1 |       1 |       1
Exec (t)    |      12 |      11 |      12 |       5 |       1 |       3 |       1
Resp.Med    |       2 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
========================================
```

### Escalonador Simples (Cooperativo, Q=4)

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: SIMPLES (Cooperativo)
Quantum: 4 tiques (40000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: LRU (Envelhecimento)
Limite Quadros: 8 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   51 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   0
  Faltas de Pagina:   67
  Substituicoes:      58
  Escritas Disco:     0
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 67
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      51
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      51 |      26 |      36 |      41 |      42 |      43 |      43
Preemp      |       0 |       0 |       0 |       0 |       0 |       0 |       0
Faltas      |      59 |       1 |       1 |       1 |       1 |       3 |       1
Pronto (x)  |       7 |       1 |       1 |       1 |       1 |       1 |       1
Pronto (t)  |       0 |      16 |      26 |      36 |      42 |      41 |      42
Bloq (x)    |       6 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |      28 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       7 |       1 |       1 |       1 |       1 |       1 |       1
Exec (t)    |      23 |      10 |      10 |       5 |       0 |       2 |       1
Resp.Med    |       0 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
========================================
```

### Round-Robin Circular (Quantum = 2)

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 2 tiques (20000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: LRU (Envelhecimento)
Limite Quadros: 8 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   50 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   23
  Faltas de Pagina:   43
  Substituicoes:      34
  Escritas Disco:     0
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 43
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      50
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      50 |      48 |      42 |      23 |       7 |      25 |       8
Preemp      |       6 |       7 |       5 |       2 |       0 |       3 |       0
Faltas      |      17 |       6 |       6 |       3 |       1 |       9 |       1
Pronto (x)  |       8 |       8 |       6 |       3 |       1 |       4 |       1
Pronto (t)  |      29 |      33 |      31 |      18 |       7 |      19 |       8
Bloq (x)    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       8 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       8 |       8 |       6 |       3 |       1 |       4 |       1
Exec (t)    |      13 |      15 |      11 |       5 |       0 |       6 |       0
Resp.Med    |       0 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
========================================
```

### Round-Robin Circular (Quantum = 4 - Padrão)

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
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 21
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      42
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      42 |      40 |      38 |      27 |      13 |      14 |      14
Preemp      |       2 |       3 |       2 |       1 |       0 |       0 |       0
Faltas      |       8 |       3 |       3 |       2 |       1 |       3 |       1
Pronto (x)  |       4 |       4 |       3 |       2 |       1 |       1 |       1
Pronto (t)  |      25 |      27 |      29 |      22 |      13 |      11 |      13
Bloq (x)    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       6 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       4 |       4 |       3 |       2 |       1 |       1 |       1
Exec (t)    |      11 |      13 |       9 |       5 |       0 |       3 |       1
Resp.Med    |       0 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
========================================
```

### Round-Robin Circular (Quantum = 8)

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 8 tiques (80000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: LRU (Envelhecimento)
Limite Quadros: 8 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   42 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   3
  Faltas de Pagina:   21
  Substituicoes:      12
  Escritas Disco:     0
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 21
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      42
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      42 |      38 |      40 |      27 |      27 |      28 |      27
Preemp      |       1 |       1 |       1 |       0 |       0 |       0 |       0
Faltas      |      11 |       2 |       2 |       1 |       1 |       3 |       1
Pronto (x)  |       3 |       2 |       2 |       1 |       1 |       1 |       1
Pronto (t)  |      29 |      27 |      29 |      22 |      26 |      25 |      26
Bloq (x)    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       3 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       3 |       2 |       2 |       1 |       1 |       1 |       1
Exec (t)    |      10 |      11 |      11 |       5 |       1 |       3 |       1
Resp.Med    |       3 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
========================================
```

### Prioridade Dinâmica (Quantum = 2)

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: PRIORIDADE DINAMICA
Quantum: 2 tiques (20000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: LRU (Envelhecimento)
Limite Quadros: 8 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   48 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   23
  Faltas de Pagina:   25
  Substituicoes:      16
  Escritas Disco:     0
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 25
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      48
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      48 |      46 |      39 |      27 |       3 |       4 |       2
Preemp      |       5 |       9 |       5 |       3 |       0 |       1 |       0
Faltas      |      11 |       4 |       4 |       2 |       1 |       3 |       0
Pronto (x)  |       7 |      10 |       6 |       4 |       1 |       2 |       1
Pronto (t)  |      25 |      28 |      29 |      20 |       3 |       2 |       2
Bloq (x)    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |      12 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       7 |      10 |       6 |       4 |       1 |       2 |       1
Exec (t)    |      11 |      18 |      10 |       7 |       0 |       2 |       0
Resp.Med    |       0 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
========================================
```

### Prioridade Dinâmica (Quantum = 4)

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: PRIORIDADE DINAMICA
Quantum: 4 tiques (40000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: LRU (Envelhecimento)
Limite Quadros: 8 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   45 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   9
  Faltas de Pagina:   37
  Substituicoes:      28
  Escritas Disco:     0
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 37
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      45
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      45 |      44 |      42 |      31 |      13 |      18 |       5
Preemp      |       2 |       3 |       2 |       1 |       0 |       1 |       0
Faltas      |       8 |       3 |       2 |       2 |       1 |      20 |       1
Pronto (x)  |       4 |       4 |       3 |       2 |       1 |       2 |       1
Pronto (t)  |      28 |      31 |      33 |      26 |      13 |      11 |       5
Bloq (x)    |       1 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       6 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       4 |       4 |       3 |       2 |       1 |       2 |       1
Exec (t)    |      11 |      13 |       9 |       5 |       0 |       7 |       0
Resp.Med    |       0 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
========================================
```

### Prioridade Dinâmica (Quantum = 8)

```
========================================
  RELATORIO DE EXECUCAO DO SO MANCHA (T3)
========================================
Escalonador: PRIORIDADE DINAMICA
Quantum: 8 tiques (80000 inst)
Modo Pag: Por Demanda (Partes II/III)
Algoritmo Subst: LRU (Envelhecimento)
Limite Quadros: 8 quadros
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   42 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   3
  Faltas de Pagina:   21
  Substituicoes:      12
  Escritas Disco:     0
  Falhas Seg (Int 5): 0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 21
  [7]  Syscalls:     287
  [8]  Console:      0
  [10] Relogio:      42
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7
------------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      42 |      38 |      40 |      27 |      27 |      28 |      27
Preemp      |       1 |       1 |       1 |       0 |       0 |       0 |       0
Faltas      |      11 |       2 |       2 |       1 |       1 |       3 |       1
Pronto (x)  |       4 |       2 |       2 |       1 |       1 |       1 |       1
Pronto (t)  |      26 |      28 |      31 |      22 |      26 |      25 |      26
Bloq (x)    |       2 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       3 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       4 |       2 |       2 |       1 |       1 |       1 |       1
Exec (t)    |      13 |      10 |       9 |       5 |       1 |       3 |       1
Resp.Med    |       0 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
========================================
```

### Teste de Falha de Segmentação (Int 5 - Segfault)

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
  Total proc criados: 8
  Tempo total exec:   43 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   8
  Faltas de Pagina:   22
  Substituicoes:      12
  Escritas Disco:     0
  Falhas Seg (Int 5): 1
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [1]  Protecao Seg: 1
  [5]  Falta Pagina: 23
  [7]  Syscalls:     294
  [8]  Console:      0
  [10] Relogio:      43
----------------------------------------
METRICAS POR PROCESSO (colunas = PID)
Metrica     |       1 |       2 |       3 |       4 |       5 |       6 |       7 |       8
------------+---------+---------+---------+---------+---------+---------+---------+--------
Prog        | init    | segf    | proc_a  | proc_a  | proc_b  | proc_io | multi   | prot   
ProgID      |       0 |       6 |       1 |       1 |       2 |       3 |       4 |       5
Retorno     |      43 |       4 |      41 |      38 |      27 |      13 |      14 |      14
Preemp      |       2 |       0 |       3 |       2 |       1 |       0 |       0 |       0
Faltas      |       8 |       1 |       3 |       3 |       2 |       1 |       3 |       1
Pronto (x)  |       4 |       1 |       4 |       3 |       2 |       1 |       1 |       1
Pronto (t)  |      25 |       4 |      27 |      29 |      22 |      13 |      11 |      13
Bloq (x)    |       1 |       0 |       0 |       0 |       0 |       0 |       0 |       0
Bloq (t)    |       7 |       0 |       0 |       0 |       0 |       0 |       0 |       0
Exec (x)    |       4 |       1 |       4 |       3 |       2 |       1 |       1 |       1
Exec (t)    |      11 |       0 |      14 |       9 |       5 |       0 |       3 |       1
Resp.Med    |       0 |       0 |       0 |       0 |       0 |       0 |       0 |       0
Tempos em tiques de relogio; x = vezes, t = tempo
========================================
```
