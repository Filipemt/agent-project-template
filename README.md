# Template de projeto com agentes

Esqueleto para projetos desenvolvidos com agentes de código (Claude Code). Traz documentação, critérios de revisão, subagentes, skills, CI e scripts do loop. Não traz código de aplicação nem stack definida.

## Antes de começar (uma vez por máquina)

- **Claude Code** instalado e com login feito.
- **GitHub CLI (`gh`)** instalado e autenticado: `gh auth login`. O `setup.sh` e o loop usam.
- **Chave da API da Anthropic** (`ANTHROPIC_API_KEY`), se for usar os workflows de revisão automática e de `@claude` no GitHub. O `setup.sh` pergunta e grava como secret. Para o seu caso, confira na documentação da `claude-code-action` se é preciso instalar também o GitHub App do Claude.
- **Plano do GitHub**: proteção de branch em repositório **privado** exige GitHub Pro ou superior; no plano gratuito só funciona em repositório público.
- `jq`, `python3` ou `node` (os scripts usam um deles para editar JSON; normalmente já existem).
- Opcional: **Obsidian** com um vault, para a memória entre sessões (veja abaixo).

## Como usar em um projeto novo

1. Crie o repositório **a partir do template**: botão **Use this template** ou `gh repo create meu-projeto --template SEU_USUARIO/agent-project-template --private --clone`. Criar um repositório comum não traz nada disso.
2. Rode `./scripts/setup.sh`. Ele ativa squash merge e auto-merge, grava o secret `ANTHROPIC_API_KEY`, cria os labels (`feature`, `blocked`, `agent`, `size-override`) e protege a branch padrão exigindo os checks `ci` e `pr-size`. O GitHub não copia essas configurações do template, por isso o passo é necessário em todo projeto.
3. Abra o Claude Code na pasta e rode **`/kickoff`**. O agente entrevista você e preenche tudo que está marcado com `PREENCHER` (produto, stack, convenções, segurança específica).
4. Deixe o `scripts/ci.sh` com os comandos reais (instalar, lint, typecheck, teste) e **crie o arquivo `.ci-configured`**; sem ele o script falha de propósito, para o CI nunca ficar verde sem testar nada. Se a stack precisar de setup, ajuste também `.github/workflows/ci.yml`. O `/kickoff` ajuda nesses dois passos.
5. Opcional: **`/vault-init <caminho-do-vault>`** para ligar o projeto ao Obsidian.
6. Para cada funcionalidade: **`/refine`** (você conversa e aprova a spec e as tarefas) e depois **`/run-feature <nome>`** (o agente executa).

## Fluxo de uma funcionalidade

`/refine` gera `docs/specs/<nome>.md` (critérios de aceite) e `<nome>.tasks.md` (tarefas pequenas com dependências). O `/run-feature` pega as tarefas prontas, escreve os testes primeiro, implementa, abre um PR por tarefa para a branch `feature/<nome>`, passa pelos revisores (código e segurança) e faz o merge quando o CI está verde. Quando todas terminam, abre um PR final de `feature/<nome>` para a branch padrão, **que fica para você revisar e aprovar**. O contrato completo está em `docs/workflow.md`.

## O que o CI e os hooks garantem

| Proteção | Onde | O que faz |
|---|---|---|
| `ci` | `.github/workflows/ci.yml` + `scripts/ci.sh` | Lint, tipos e testes; nada entra sem passar |
| `pr-size` | `.github/workflows/pr-size.yml` | Falha PR acima de 400 linhas alteradas (sem lockfiles e código gerado). Exceção: label `size-override`. PRs `feature/*` ficam de fora |
| Hook de comandos | `scripts/hooks/block-dangerous.sh` | Bloqueia push forçado, push direto na branch principal, `--no-verify` e similares |
| Permissões | `.claude/settings.json` | Allowlist e denylist de comandos; o agente não edita workflows, hooks nem o `workflow.md` |

## Memória entre sessões (Obsidian, opcional)

No Claude Code, rode **`/vault-init <caminho-do-vault>`**. Ele cria a estrutura no vault (preferências, lições, stacks, ideias e uma pasta para o projeto com `status.md`, `decisoes/` e `sessoes/`), liga este repositório ao vault e libera o acesso. A partir daí:

- um hook injeta o status e as decisões recentes no início de **toda sessão**;
- o agente registra decisões no vault quando elas acontecem;
- **`/salvar`** faz o checkpoint de fim de sessão e **`/retomar`** continua de onde parou.

O caminho do vault fica em `.claude/vault.local` e `.claude/settings.local.json`, fora do git, porque muda de máquina para máquina. O repositório continua sendo a fonte da verdade do código e do loop (specs, `progress.md`, ADRs); o vault guarda o contexto que atravessa sessões e projetos. O loop em nuvem (GitHub Actions) não enxerga o vault.

## O que cada parte faz

| Caminho | Função |
|---|---|
| `CLAUDE.md` | Contexto principal do projeto, lido em toda sessão |
| `docs/security.md`, `review-criteria.md`, `testing-guidelines.md`, `definition-of-done.md`, `workflow.md` | Regras universais. Quase não mudam entre projetos |
| `docs/product.md`, `architecture.md`, `conventions.md`, `glossary.md`, `decisions/` | Documentos do projeto. Preencher no `/kickoff` |
| `docs/specs/` | Uma spec e um arquivo de tarefas por funcionalidade, criados pelo `/refine` |
| `progress.md` | Memória entre as sessões do loop |
| `.claude/agents/` | Subagentes: tester, implementer, security-reviewer, code-reviewer |
| `.claude/skills/` | `/kickoff`, `/refine`, `/run-feature`, `/security-review`, `/vault-init`, `/salvar`, `/retomar` |
| `.claude/settings.json` | Permissões e hooks (bloqueio de comandos e carga da memória do vault) |
| `.github/workflows/` | `ci`, `pr-size`, revisão automática de PR e resposta a `@claude` |
| `scripts/` | `ci.sh`, `setup.sh`, `loop.sh`, `vault-init.sh` e hooks |

## Observações importantes

- O que é regra de verdade fica em CI, hooks e proteção de branch. Os documentos orientam o agente, mas ele pode errar ao segui-los.
- Sem proteção de branch (repositório privado no plano gratuito), o auto-merge **não espera o CI**. Confira antes de confiar.
- O CI do **próprio repositório do template** fica vermelho por desenho (o `ci.sh` não está configurado). Isso não afeta os projetos criados a partir dele.
- Rode o loop autônomo (`scripts/loop.sh`) em ambiente isolado (container ou VM), nunca na máquina com acesso a tudo.
- Quando o agente errar por falta de uma regra, escreva a regra no documento certo **deste template**, para os próximos projetos já nascerem melhores. Projetos já criados não recebem as mudanças do template depois.
