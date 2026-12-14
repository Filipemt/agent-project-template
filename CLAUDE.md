# PREENCHER: nome do projeto

PREENCHER: uma ou duas frases sobre o que o projeto faz e para quem. Detalhes em `docs/product.md`.

## Stack

- Linguagem / framework: PREENCHER
- Banco de dados: PREENCHER
- Testes: PREENCHER

## Comandos

Todos passam por `scripts/ci.sh`, o mesmo que o CI executa.

- Tudo (instalar, lint, typecheck, testes): `./scripts/ci.sh`
- Somente testes: PREENCHER
- Rodar localmente: PREENCHER

## Estrutura de pastas

PREENCHER: mapa curto das pastas principais.

## Regras que valem sempre

1. Leia `docs/workflow.md` antes de executar qualquer tarefa de uma funcionalidade.
2. Siga `docs/conventions.md`, `docs/security.md` e `docs/testing-guidelines.md`.
3. Uma tarefa por vez. Não faça mudanças fora do escopo da tarefa.
4. Nunca altere testes para fazê-los passar. Se um teste parece errado, registre em `progress.md` e marque a tarefa como `blocked`.
5. Nunca faça push direto na branch principal (`main` ou `master`), nem `--force`, nem apague branches que não sejam suas.
6. Nunca coloque segredos no código, nos logs ou nos commits.
7. Dúvida sobre requisito: pare e registre em `progress.md`. Não invente.
8. Commits atômicos: uma mudança lógica por commit. PR com no máximo 400 linhas alteradas (sem lockfiles e código gerado); se passar, divida antes de abrir. O CI (`pr-size`) bloqueia acima disso.
9. Commits e PRs sem Co-Authored-By e sem rodapé "Generated with Claude Code". Tudo sai no nome do dono da máquina; nunca altere `user.name` nem `user.email` do git.

## Memória no vault do Obsidian

Se existir `.claude/vault.local` (traz `VAULT` e `PROJECT`; não vai para o git), o projeto está ligado a um vault. Um hook já injeta o `status.md` e as decisões recentes no início da sessão.

- Registre cada **decisão relevante na hora em que for tomada**, e não só no fim: `<VAULT>/projetos/<PROJECT>/decisoes/AAAA-MM-DD-titulo.md`, usando `<VAULT>/_modelos/decisao.md`. Uma decisão por nota.
- Decisão que afeta a arquitetura do código também vira ADR em `docs/decisions/` (o repositório é a fonte da verdade do código); a nota do vault aponta para o ADR.
- Ao encerrar um marco ou a sessão, use `/salvar`. Para continuar de onde parou, `/retomar`.
- Se o repositório e o vault divergirem, vale o repositório. Corrija o vault.
- Nunca grave segredos nem dados pessoais no vault. Não edite notas escritas à mão pelo dono; só acrescente.
- Sem `.claude/vault.local`, ignore esta seção. Para ligar um vault: `/vault-init <caminho>`.

## Onde está cada coisa

- Regras de revisão: `docs/review-criteria.md`
- O que é "pronto": `docs/definition-of-done.md`
- Decisões de arquitetura já tomadas: `docs/decisions/`
- Estado atual do trabalho: `progress.md`
