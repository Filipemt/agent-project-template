---
name: run-feature
description: Orquestra a execução de uma funcionalidade já refinada, tarefa a tarefa, com subagentes (tester, implementer, revisores), PRs e merge na branch da funcionalidade. Argumento: slug da funcionalidade.
---
# Execução de uma funcionalidade

Você é o orquestrador. Leia `docs/workflow.md` por inteiro: ele é o contrato. Em caso de conflito entre esta skill e o workflow, vale o workflow.

Argumento: `<slug>` da funcionalidade. Arquivos: `docs/specs/<slug>.md` e `docs/specs/<slug>.tasks.md`.

## Preparação
1. Confirme que a spec está `refinada`. Se não estiver, pare e peça para rodar `/refine`.
2. Leia `progress.md`, a spec e as tarefas. Descubra o estado atual (retomar é normal).
3. Garanta que existe a branch `feature/<slug>` (crie a partir da `main`, se faltar) e que `./scripts/ci.sh` roda.

## Loop (uma iteração = uma ou mais tarefas independentes)
1. Liste tarefas `ready`. Escolha até o limite de paralelismo do workflow, apenas tarefas sem dependência entre si e sem `arquivos` em comum. Para paralelo, use um `git worktree` por tarefa em `.worktrees/`.
2. Para cada tarefa escolhida:
   a. Marque `in_progress`; crie `task/<slug>-<id>` a partir de `feature/<slug>`.
   b. Delegue ao subagente **tester**. Confirme que os testes falham pelo motivo certo.
   c. Delegue ao subagente **implementer**. Confirme `./scripts/ci.sh` verde.
   d. Abra o PR para `feature/<slug>` (`gh pr create --base feature/<slug>`), usando o modelo do repositório. Marque `in_review`.
   e. Rode **code-reviewer** e **security-reviewer** em paralelo sobre o PR.
   f. Se houver bloqueantes: devolva ao **implementer** com os achados. Repita (e)–(f) até 3 vezes. Na 4ª falha, marque `blocked`, registre o motivo e passe adiante.
   g. Com revisões `APROVADO` e CI do PR verde (`gh pr checks`), faça o merge (`gh pr merge --squash --delete-branch`). Marque `done`.
3. Atualize `progress.md` e o arquivo de tarefas (promova a `ready` quem teve as dependências concluídas). Faça commit dessas atualizações na `feature/<slug>`.
4. Repita enquanto houver tarefa `ready` ou `in_progress`.

## Encerramento
- Todas `done`: abra o PR `feature/<slug>` → `main` **sem fazer o merge**. A descrição traz o resumo, os critérios de aceite e como verificar cada um. Marque a spec como `concluída` somente depois do merge humano.
- Sobraram `blocked`: liste cada uma com o motivo e a decisão necessária.
- Escreva o resumo final em `progress.md`.

## Regras
- Subagentes de revisão só leem. Nunca deixe quem escreveu o código revisar a si mesmo.
- Não altere spec, critérios de aceite, workflows, hooks nem este fluxo. Se precisar, `blocked`.
- Não use `--force`, não faça push na `main`, não pule o CI nem os revisores.
- Se algo estiver estranho (testes que passam sem implementação, CI instável, conflito grande), pare e registre em vez de contornar.
