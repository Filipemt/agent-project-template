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
5. Nunca faça push direto na `main`, nem `--force`, nem apague branches que não sejam suas.
6. Nunca coloque segredos no código, nos logs ou nos commits.
7. Dúvida sobre requisito: pare e registre em `progress.md`. Não invente.
8. Commits atômicos: uma mudança lógica por commit. PR com no máximo 400 linhas alteradas (sem lockfiles e código gerado); se passar, divida antes de abrir. O CI (`pr-size`) bloqueia acima disso.
9. Commits e PRs sem Co-Authored-By e sem rodapé "Generated with Claude Code". Tudo sai no nome do dono da máquina; nunca altere `user.name` nem `user.email` do git.

## Onde está cada coisa

- Regras de revisão: `docs/review-criteria.md`
- O que é "pronto": `docs/definition-of-done.md`
- Decisões de arquitetura já tomadas: `docs/decisions/`
- Estado atual do trabalho: `progress.md`
