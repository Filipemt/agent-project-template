---
name: retomar
description: Retoma o trabalho a partir do vault do Obsidian numa sessão nova. Lê status, decisões recentes e a última sessão e diz por onde continuar. Use no início de uma sessão ou depois de trocar de contexto.
---
# Retomar a partir do vault

Pré-requisito: `.claude/vault.local` existe (`VAULT` e `PROJECT`). Se não existir, peça o caminho do vault e rode `/vault-init`.

## Procedimento

1. Leia `<VAULT>/projetos/<PROJECT>/status.md` e a nota de sessão mais recente em `sessoes/`.
2. Leia as notas de `decisoes/` mais recentes (e as que o status ou a sessão citarem).
3. Confira o repositório: `git status`, `git log --oneline -10`, branch atual, e o estado das tarefas em `docs/specs/*.tasks.md` e `progress.md`.
4. **Compare**: se o repositório contradiz o status do vault (ex.: tarefa marcada como pendente já foi mergeada), diga qual está desatualizado. Em caso de conflito, o **repositório é a fonte da verdade**.
5. Responda em poucas linhas:
   - Onde estamos
   - O que mudou desde a última sessão (se algo)
   - Decisões que importam agora
   - Sugestão do primeiro passo, e pergunte se o usuário quer seguir por aí

## Regras
- Não comece a executar nada antes de o usuário confirmar o rumo.
- Não leia o vault inteiro; vá só nas notas relevantes ao que está em andamento.
