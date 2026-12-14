---
name: vault-init
description: Liga o projeto a um vault do Obsidian. Recebe o caminho do vault, cria a estrutura (global e do projeto) e passa a registrar decisões e estado. Use quando o usuário disser o caminho do vault.
---
# Ligar o projeto ao vault do Obsidian

Argumento: caminho do vault (ex.: `~/Documents/Obsidian/meu-vault`). Se o usuário não passou, pergunte. Opcionalmente, um nome para o projeto (padrão: nome da pasta do repositório).

## Procedimento

1. Rode: `./scripts/vault-init.sh "<caminho>" [nome-do-projeto]`
   O script é idempotente: cria só o que falta, nunca sobrescreve, grava `.claude/vault.local` e libera o acesso ao vault em `.claude/settings.local.json` (ambos fora do git).
2. Leia o que foi criado em `<vault>/projetos/<projeto>/`.
3. Preencha o que já for conhecido, sem inventar:
   - `_index.md` do projeto: resumo de 2 linhas e URL do repositório (use `git remote get-url origin`, se existir).
   - `status.md`: "Onde estamos" e "Próximos passos", com base em `docs/product.md`, `progress.md` e nos specs em `docs/specs/`. Se o projeto ainda está vazio, diga isso.
4. Se `docs/decisions/` já tiver ADRs, crie uma nota curta em `decisoes/` para cada uma, apontando para o ADR (sem copiar o texto).
5. Se `~/` ou o vault ainda tiver `preferencias.md` com `PREENCHER`, avise o usuário que vale preenchê-lo uma vez.
6. Diga ao usuário: o acesso ao vault só vale numa **nova sessão** do Claude Code (ou rode `/add-dir <vault>` para valer já).

## Daqui em diante (comportamento padrão da sessão)
- Registrar decisões no vault **no momento em que são tomadas**, usando `<vault>/_modelos/decisao.md`.
- Fechar a sessão com `/salvar`. Retomar com `/retomar`.

## Regras
- Nunca grave segredos nem dados pessoais no vault.
- Não edite notas escritas à mão pelo usuário, só acrescente.
- Se o caminho não for um diretório ou o script falhar, mostre o erro e pergunte; não tente contornar.
