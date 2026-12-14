# Template de projeto com agentes

Esqueleto para projetos desenvolvidos com agentes de código (Claude Code). Traz documentação, critérios de revisão, subagentes, skills, CI e scripts do loop. Não traz código de aplicação nem stack definida.

## Uma vez por máquina

Rode `./scripts/install-global-config.sh`. Ele configura suas preferências globais do Claude Code (`~/.claude/`): sem Co-Authored-By nos commits e PRs, commits atômicos, PRs de até 400 linhas e tudo no seu nome. É seguro rodar de novo: faz backup e não duplica nada.

## Como usar em um projeto novo

1. Clique em **Use this template** (ou `gh repo create meu-projeto --template SEU_USUARIO/agent-project-template --private --clone`).
2. Rode `./scripts/setup.sh` para configurar secrets, auto-merge e proteção da `main`.
3. Abra o Claude Code na pasta e rode **`/kickoff`**. O agente entrevista você sobre o projeto e preenche os arquivos marcados com `PREENCHER`.
4. Ajuste `scripts/ci.sh` com os comandos reais (instalar, lint, typecheck, teste).
5. Para cada funcionalidade: **`/refine`** (você conversa) e depois **`/run-feature <nome>`** (o agente executa).

## O que cada parte faz

| Caminho | Função |
|---|---|
| `CLAUDE.md` | Contexto principal do projeto, lido em toda sessão |
| `docs/security.md`, `review-criteria.md`, `testing-guidelines.md`, `definition-of-done.md`, `workflow.md` | Regras universais. Quase não mudam entre projetos |
| `docs/product.md`, `architecture.md`, `conventions.md`, `glossary.md`, `decisions/` | Documentos do projeto. Preencher no `/kickoff` |
| `docs/specs/` | Uma spec e um arquivo de tarefas por funcionalidade, criados pelo `/refine` |
| `progress.md` | Memória entre as sessões do loop |
| `.claude/agents/` | Subagentes: tester, implementer, security-reviewer, code-reviewer |
| `.claude/skills/` | `/kickoff`, `/refine`, `/run-feature`, `/security-review` |
| `.claude/settings.json` | Permissões e hooks de segurança |
| `.github/workflows/` | CI obrigatório, revisão automática de PR e resposta a `@claude` |
| `scripts/` | `ci.sh`, `setup.sh`, `loop.sh` e hooks |

## Observações importantes

- **Branch protection** em repositório privado exige plano GitHub Pro ou superior. No plano gratuito ela só funciona em repositórios públicos. Sem ela, o auto-merge não espera o CI, então confira antes de confiar.
- O que é regra de verdade fica em CI, hooks e branch protection. Os documentos orientam o agente, mas ele pode errar ao segui-los.
- Rode o loop autônomo em ambiente isolado (container ou VM), nunca na máquina com acesso a tudo.
- Quando o agente errar por falta de uma regra, escreva a regra no documento certo **deste template**, para os próximos projetos já nascerem melhores.
