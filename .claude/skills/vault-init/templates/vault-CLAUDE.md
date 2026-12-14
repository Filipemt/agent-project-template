# Instruções para agentes neste vault

Este vault é a memória de longo prazo dos meus projetos. Leia `_index.md` primeiro.

## Estrutura
- `_index.md`: mapa do vault e lista de projetos
- `preferencias.md`: como eu gosto de trabalhar (vale para todos os projetos)
- `licoes/`: erros recorrentes e a regra que os evita
- `stacks/`: notas por tecnologia (armadilhas, padrões)
- `ideias/`: funcionalidades e ideias ainda não refinadas
- `projetos/<nome>/`: `_index.md`, `status.md`, `decisoes/`, `sessoes/`
- `_modelos/`: modelos de nota (decisão, lição, sessão). Copie e preencha, não edite os modelos.

## Regras de escrita
- Notas curtas: uma decisão por nota, uma lição por nota. Se passar de ~40 linhas, divida.
- Sempre com frontmatter (veja os modelos). Nomes de arquivo: `AAAA-MM-DD-titulo-em-kebab-case.md`.
- Ligue notas com `[[links]]`. Toda nota nova deve ser alcançável a partir de um `_index.md`.
- Nunca grave segredos, tokens, senhas ou dados pessoais.
- Não duplique: antes de criar uma nota, procure se já existe uma sobre o assunto e atualize-a.
- Nota errada ou obsoleta: marque `status: substituída` e aponte para a nova, em vez de apagar.
- Não altere notas que eu escrevi à mão sem eu pedir; acrescente apenas.
