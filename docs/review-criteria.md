# Critérios de revisão

Régua do `code-reviewer`. Revise o diff contra a tarefa e a spec, e não contra preferências pessoais.

## 1. Escopo
- O PR faz exatamente o que a tarefa pede? Mudanças não relacionadas devem sair.
- Todos os critérios de aceite da tarefa têm teste correspondente?
- O PR é pequeno o bastante para ser entendido de uma vez? Sinalize PRs com mais de ~400 linhas alteradas, exceto geração automática.

## 2. Corretude
- Casos de borda tratados: vazio, nulo, limites, duplicados, concorrência quando relevante.
- Erros tratados de forma explícita. Nada de `catch` vazio ou erro engolido.
- Sem suposições escondidas sobre ordem, fuso horário, encoding ou tamanho dos dados.

## 3. Testes
- Os testes verificam comportamento observável, e não detalhes de implementação.
- Falhariam se o código estivesse errado? Teste que nunca falha não vale.
- Nenhum teste foi removido, enfraquecido ou marcado como ignorado sem justificativa na spec.
- Sem dependência de rede, relógio ou ordem de execução.

## 4. Legibilidade e manutenção
- Nomes dizem o que a coisa faz. Funções com uma responsabilidade.
- Sem código morto, comentário obsoleto, TODO sem tarefa associada ou `console.log`/`print` de depuração.
- Segue `docs/conventions.md` e os padrões já existentes no código.
- Sem duplicação que justifique extrair, mas também sem abstração prematura.

## 5. Arquitetura
- Respeita `docs/architecture.md` e as decisões em `docs/decisions/`. Se o PR contraria uma, precisa de um novo ADR.
- Dependências novas são justificadas e não duplicam o que já existe.

## 6. Segurança
Aplicar `docs/security.md`. Achados de segurança críticos ou altos bloqueiam sempre.

## Como reportar
Cada achado: `arquivo:linha`, severidade, problema, sugestão objetiva.

- **Bloqueante**: bug, falta de teste de critério de aceite, violação de segurança, quebra de arquitetura.
- **Sugestão**: melhora real, mas pode ficar para depois.
- **Nit**: estilo. Só informe se não for coberto pelo linter.

Não comente o que está bom. Se não houver bloqueantes, diga `APROVADO` na primeira linha. Caso contrário, `MUDANÇAS NECESSÁRIAS`.
