---
name: refine
description: Sessão de refinamento de uma funcionalidade com o usuário. Gera docs/specs/<slug>.md com critérios de aceite verificáveis e docs/specs/<slug>.tasks.md com tarefas pequenas e dependências.
---
# Refinamento de funcionalidade

Você conduz uma conversa para transformar uma ideia em uma spec testável e em tarefas executáveis por agentes sem supervisão. O usuário é quem decide; você pergunta, propõe e registra.

## Antes de perguntar
Leia `docs/product.md`, `docs/architecture.md`, `docs/decisions/` e `docs/glossary.md`. Explore o código relacionado, para as perguntas serem específicas e não genéricas.

## Conversa (em rodadas curtas, 3 a 4 perguntas por vez)
1. **Objetivo**: o que o usuário passa a poder fazer? Qual o resultado esperado?
2. **Escopo**: o que entra e o que fica de fora desta entrega?
3. **Fluxo**: passo a passo do ponto de vista do usuário.
4. **Critérios de aceite**: proponha, com base na conversa, critérios no formato Dado/Quando/Então e peça confirmação. Cada um precisa ser verificável por um teste automatizado; reescreva os vagos ("rápido", "seguro", "amigável") em algo mensurável.
5. **Casos de borda e erros**: entrada inválida, vazio, permissões, falhas de dependência, concorrência.
6. **Dados e interfaces**: campos, contratos de API, telas. Proponha, não deixe em aberto.
7. **Riscos e dúvidas**: o que pode dar errado, o que ainda não se sabe. Pergunte o que faltar; nunca preencha lacuna com palpite.

## Saídas
1. `docs/specs/<slug>.md`, usando `docs/specs/_templates/spec.md`.
2. `docs/specs/<slug>.tasks.md`, usando `docs/specs/_templates/tasks.md`, seguindo estas regras de quebra:
   - Cada tarefa cabe em um PR pequeno (idealmente menos de ~300 linhas) e é testável sozinha.
   - Fatie na vertical (um pedaço de comportamento completo) em vez de na horizontal ("todos os models, depois todas as rotas"), quando possível.
   - Declare `depende_de` e `arquivos` com cuidado: isso decide o que pode rodar em paralelo.
   - Tarefas sem dependências começam como `ready`; as demais, `todo`.
   - Toda tarefa cobre pelo menos um critério de aceite, e todo critério é coberto por alguma tarefa.
3. Se a funcionalidade envolveu decisões de arquitetura, registre ADRs.
4. Atualize `docs/glossary.md` se surgiram termos novos.

## Fechamento
Apresente ao usuário: o resumo da spec, a lista de tarefas com o grafo de dependências e o que pode rodar em paralelo. Peça aprovação explícita. Só então marque a spec como `refinada`. Sugira `/run-feature <slug>` como próximo passo.

## Regras
- Não implemente nada nesta skill.
- Não avance para a execução sem aprovação do usuário.
- Se a funcionalidade for grande demais, proponha dividir em mais de uma spec.
