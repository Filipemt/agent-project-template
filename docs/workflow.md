# Workflow do loop

Este documento é o contrato do orquestrador (`/run-feature`) e do `scripts/loop.sh`.

## Artefatos de uma funcionalidade
- `docs/specs/<feature>.md`: objetivo, escopo, critérios de aceite.
- `docs/specs/<feature>.tasks.md`: tarefas com estado e dependências.
- `progress.md`: log compartilhado entre sessões.

## Estados de uma tarefa
`todo` → `ready` → `in_progress` → `in_review` → `done`
Qualquer estado pode ir para `blocked`.

- `todo`: ainda tem dependência pendente.
- `ready`: todas as dependências estão `done`. Pode ser pega.
- `blocked`: precisa de decisão humana. Registrar o motivo em `progress.md`.

## Branches
- `feature/<feature>`: branch de integração. É criada a partir da `main`.
- `task/<feature>-<id>`: uma branch por tarefa, a partir de `feature/<feature>`.
- PR da tarefa vai para `feature/<feature>`. Quando todas as tarefas estiverem `done`, um PR único `feature/<feature>` → `main` é aberto e **fica para o humano**.

## Ciclo de uma tarefa
1. **Pegar**: escolha uma tarefa `ready`. Marque `in_progress` e crie a branch (em um worktree se houver paralelismo).
2. **Testar primeiro** (`tester`): escrever testes a partir dos critérios de aceite. Confirmar que falham pelo motivo certo. Commit.
3. **Implementar** (`implementer`): código mínimo para passar, sem tocar nos testes. Rodar `./scripts/ci.sh`. Commit.
4. **PR**: abrir o PR para `feature/<feature>` com o modelo do repositório. Marcar `in_review`.
5. **Revisar**: `code-reviewer` e `security-reviewer` em paralelo, cada um com contexto limpo.
6. **Corrigir**: achados bloqueantes voltam para o `implementer`. Repita 3 → 5.
7. **Merge**: com revisões aprovadas e CI verde, faça o merge do PR na branch da funcionalidade. Marque `done` e registre em `progress.md`.

## Limites
- No máximo **3 ciclos de correção** por tarefa. Na 4ª falha: `blocked`, com o motivo, e siga para outra tarefa.
- No máximo **PREENCHER: 3** tarefas em paralelo, e apenas se não dependerem uma da outra nem alterarem os mesmos arquivos.
- Cada PR de tarefa tem no máximo **400 linhas alteradas** (sem lockfiles). Se a tarefa não couber, marque `blocked` pedindo para ser dividida em `/refine`, em vez de abrir um PR gigante.
- Se uma tarefa exigir mudar a spec ou um critério de aceite: pare, marque `blocked`. Quem decide é o humano.
- Se o CI falhar por causa externa ao PR (instabilidade, infraestrutura), tente de novo uma vez. Se repetir, `blocked`.

## Critérios de parada do loop
O loop termina quando: (a) todas as tarefas estão `done`; (b) só restam tarefas `blocked` ou `todo` sem como avançar; (c) o limite de iterações do `loop.sh` foi atingido.
Ao terminar, abra o PR final e escreva um resumo em `progress.md`: o que foi feito, o que ficou `blocked` e por quê.

## Proibido (sem exceção)
- Push na `main`, push forçado, reescrever histórico publicado.
- Editar `.github/workflows/`, `.claude/settings.json`, `scripts/hooks/` e este arquivo em PRs de tarefa. Mudanças aí são feitas pelo humano.
- Desabilitar ou enfraquecer testes, linters ou verificações do CI.
- Instalar dependências globais ou executar scripts baixados da internet.
