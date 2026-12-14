---
name: salvar
description: Checkpoint de fim de sessão no vault do Obsidian. Atualiza o status do projeto, registra decisões ainda não salvas, cria o resumo da sessão e propõe lições. Use ao encerrar o trabalho ou antes de trocar de sessão.
---
# Salvar a sessão no vault

Pré-requisito: `.claude/vault.local` existe (traz `VAULT` e `PROJECT`). Se não existir, peça o caminho do vault e rode `/vault-init`.

Pasta do projeto: `<VAULT>/projetos/<PROJECT>/`.

## Procedimento

1. **Reconstrua o que aconteceu** nesta sessão a partir da conversa, de `git log` e `git status`, e de `progress.md`. Não invente: só registre o que de fato ocorreu.
2. **Decisões**: liste as decisões tomadas na sessão (técnicas, de produto, de prioridade). Para cada uma que ainda não tem nota em `decisoes/`, crie uma a partir de `<VAULT>/_modelos/decisao.md` (uma decisão por nota, nome `AAAA-MM-DD-titulo.md`). Se afeta a arquitetura do código, garanta também o ADR em `docs/decisions/` no repositório e aponte um para o outro.
3. **Status**: reescreva `status.md` (máx. ~40 linhas): onde estamos, em andamento, próximos passos (o primeiro deve ser o ponto exato por onde retomar), bloqueios e concluído recentemente. Atualize o campo `atualizado:`.
4. **Sessão**: crie `sessoes/AAAA-MM-DD.md` a partir de `<VAULT>/_modelos/sessao.md`. Se já existir uma do mesmo dia, acrescente uma seção com a hora em vez de sobrescrever.
5. **Lições**: se algo deu errado de forma repetível ou o usuário corrigiu o agente, **proponha** (não grave sozinho) lições no formato de `<VAULT>/_modelos/licao.md`. Pergunte quais salvar em `<VAULT>/licoes/`. Para as que valem para todos os projetos, sugira também levar a regra para o template do repositório.
6. Mostre um resumo curto: notas criadas e atualizadas, e a primeira ação do próximo passo.

## Regras
- Status curto e atual vale mais que um histórico longo; o histórico fica nas notas de sessão e decisão.
- Nunca grave segredos, tokens ou dados pessoais.
- Não duplique: procure notas existentes antes de criar.
- Não faça commit de nada por causa desta skill; o vault fica fora do repositório.
