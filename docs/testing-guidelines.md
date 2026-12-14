# Guia de testes

Guia do `tester` e de quem implementa. O fluxo é test-first: os testes nascem dos **critérios de aceite** da spec, antes do código.

## Ciclo
1. O `tester` lê a tarefa e escreve testes que cobrem cada critério de aceite.
2. Rode os testes. Eles precisam **falhar pelo motivo certo** (funcionalidade ausente), e não por erro de sintaxe ou de configuração.
3. O `implementer` escreve o mínimo de código para passar, sem alterar esses testes.
4. Refatorar só com tudo verde.

## O que testar
- Comportamento observável: entradas, saídas, efeitos colaterais visíveis (estado salvo, mensagem enviada).
- Cada critério de aceite tem pelo menos um teste. Nomeie o teste com a frase do critério.
- Casos de borda e erros: entrada inválida, vazio, limites, falha de dependência, falta de permissão.
- Regressão: todo bug corrigido ganha um teste que o reproduz primeiro.

## O que NÃO fazer
- Testar detalhes internos (métodos privados, ordem de chamadas) que podem mudar sem alterar o comportamento.
- Fazer assert em algo sempre verdadeiro, ou copiar a lógica do código dentro do teste.
- Dependência de rede real, relógio real, aleatoriedade sem semente ou ordem entre testes.
- Ignorar, comentar ou enfraquecer um teste para passar.

## Pirâmide
- **Unitários**: regras de negócio e funções puras. A maioria.
- **Integração**: camada de dados, rotas/handlers com banco de teste real (ou contêiner), sem mocks do que se quer provar.
- **Ponta a ponta**: poucos, só para os fluxos críticos.

## Mocks
Use para o que é lento, instável ou externo (APIs de terceiros, e-mail, pagamento). Não use mock para a própria camada que você quer validar. Prefira um fake simples a um mock cheio de expectativas.

## Estrutura de um teste
Dado (estado inicial) → Quando (ação) → Então (resultado). Um comportamento por teste, nome legível: `retorna 422 quando o pedido não tem itens`.

## Cobertura
Cobertura é sinal, não meta. Mínimo sugerido: PREENCHER (ex.: 80% nas linhas novas). Código novo sem teste de critério de aceite não passa na revisão, independente do percentual.

## Específico deste projeto
PREENCHER: framework, local dos testes, como subir o banco de teste, utilitários e fixtures disponíveis.
