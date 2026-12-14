---
name: kickoff
description: Primeira sessão de um projeto novo criado a partir do template. Entrevista o usuário e preenche CLAUDE.md, docs/product.md, architecture.md, conventions.md, security.md (seção específica), glossary.md e scripts/ci.sh.
---
# Kickoff do projeto

Objetivo: transformar o esqueleto em um projeto real, preenchendo tudo que está marcado como `PREENCHER`.

## Procedimento

1. Rode `grep -rn "PREENCHER" --include="*.md" --include="*.sh" --include="*.yml" .` para ver o que falta.
2. Entreviste o usuário **em blocos**, no máximo 3 a 4 perguntas por vez, começando por:
   - O que é o projeto, para quem e qual problema resolve? O que fica fora do escopo?
   - Qual stack? (Se o usuário não souber, proponha 2 opções com prós e contras e deixe-o decidir.)
   - Há dados sensíveis, usuários, pagamentos ou integrações externas?
   - Onde vai rodar (local, nuvem, mobile) e qual o prazo ou a restrição principal?
3. Com as respostas, preencha na ordem: `docs/product.md` → `CLAUDE.md` → `docs/architecture.md` (rascunho inicial) → `docs/conventions.md` → seção "Específico deste projeto" de `docs/security.md` e de `docs/testing-guidelines.md` → `docs/glossary.md`.
4. Registre as escolhas técnicas importantes como ADRs em `docs/decisions/` (copie `0000-template.md`).
5. Ajuste `scripts/ci.sh` com os comandos reais de instalação, lint, typecheck e teste. Se o projeto ainda não tem código, deixe o script falhando de forma explícita com instruções, e não passando em silêncio.
6. Ajuste `.github/workflows/ci.yml` se a stack exigir setup (Node, Python, Java etc.).
7. Crie a estrutura mínima do projeto (uma pasta de código e uma de testes com um teste de fumaça) para o CI poder rodar de verdade.
8. Mostre ao usuário um resumo do que foi preenchido e o que ainda ficou como `PREENCHER` por falta de informação. Não invente respostas.

## Regras
- Nunca preencha com suposições disfarçadas de fatos. Se não souber, pergunte ou deixe `PREENCHER`.
- Mantenha os documentos curtos: cada linha consome contexto de todas as sessões futuras.
- Ao final, sugira o próximo passo: rodar `./scripts/setup.sh` (se ainda não rodou) e depois `/refine` para a primeira funcionalidade.
