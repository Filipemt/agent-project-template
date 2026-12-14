---
name: security-review
description: Revisão de segurança sob demanda do diff atual (branch ou PR) contra docs/security.md. Use antes de abrir um PR ou quando o usuário pedir.
---
# Revisão de segurança

1. Determine o diff a revisar: argumento (número de PR ou branch) ou, se vazio, `git diff main...HEAD`.
2. Delegue ao subagente **security-reviewer** passando o diff e o contexto da tarefa.
3. Apresente os achados agrupados por severidade, do mais grave ao menos grave.
4. Se pedido, aplique correções apenas dos achados crítico e alto, com um commit separado `fix(security): ...`, e rode `./scripts/ci.sh`.
5. Registre achados não corrigidos como tarefas em `docs/specs/` ou em `progress.md`.
