# Segurança

Régua do `security-reviewer` e regras para quem implementa. Cada item deve ser verificável. Item novo entra aqui quando um problema real aparecer.

## Entradas e saídas
- Toda entrada externa (HTTP, CLI, arquivos, filas, variáveis de ambiente) é validada no limite do sistema: tipo, tamanho, formato e faixa.
- Consultas ao banco são sempre parametrizadas. Nunca concatene entrada em SQL, comandos de shell, caminhos de arquivo ou templates.
- Saídas para HTML/JSON são escapadas ou serializadas por biblioteca. Nada de montar à mão.
- Upload de arquivo: limite de tamanho, tipo verificado pelo conteúdo e nome gerado pelo servidor.

## Autenticação e autorização
- Todo endpoint ou ação nova declara explicitamente quem pode usá-la. O padrão é negar.
- A autorização é verificada no servidor, em cada requisição, no nível do recurso (o usuário é dono deste registro?). Esconder botão na interface não conta.
- Senhas: apenas hash com algoritmo próprio para isso (argon2, bcrypt ou scrypt). Nunca armazene nem logue senha em texto.
- Tokens e sessões têm expiração e podem ser revogados.

## Segredos e dados sensíveis
- Nenhum segredo no código, em testes, em exemplos ou em commits. Use variáveis de ambiente e mantenha `.env.example` sem valores reais.
- Logs não contêm senhas, tokens, documentos pessoais, dados de pagamento nem corpo completo de requisições.
- Mensagens de erro para o cliente não vazam stack trace, SQL, caminhos ou versões.

## Dependências
- Adicione dependências apenas quando necessário, prefira bibliotecas mantidas e populares e registre o motivo no PR.
- Versões fixadas por lockfile. Nada de `latest`.
- Dependência nova ou atualizada passa por auditoria (`npm audit`, `pip-audit` ou equivalente) no CI.

## Infraestrutura e configuração
- HTTPS em tudo que sai de localhost. CORS restrito às origens necessárias.
- Rate limiting em login, cadastro, recuperação de senha e endpoints caros.
- Cabeçalhos de segurança habilitados em aplicações web.
- Princípio do menor privilégio para chaves de API, usuários de banco e permissões de CI.

## Específico deste projeto
PREENCHER: ameaças relevantes, dados sensíveis tratados, requisitos legais (LGPD etc.).

## Classificação de achados (para revisores)
- **Crítico**: explorável agora, expõe dados ou permite acesso indevido. Bloqueia o merge.
- **Alto**: falha séria com condição plausível de exploração. Bloqueia o merge.
- **Médio**: enfraquece a defesa. Corrigir no mesmo PR ou abrir tarefa.
- **Baixo**: boa prática ausente. Registrar.
