# Definição de pronto

## Por tarefa (condição para o merge na branch da funcionalidade)
- [ ] Todos os critérios de aceite da tarefa têm teste, e os testes passam
- [ ] Os testes foram escritos antes da implementação e não foram alterados para passar
- [ ] `./scripts/ci.sh` passa localmente e o CI do PR está verde
- [ ] Sem alterações fora do escopo da tarefa
- [ ] Revisão do `code-reviewer` e do `security-reviewer` sem achados bloqueantes
- [ ] Documentação atualizada, se a tarefa mudou comportamento, comandos ou arquitetura
- [ ] Nenhum segredo, log de depuração ou TODO sem tarefa no diff
- [ ] `progress.md` atualizado e a tarefa marcada como `done`

## Por funcionalidade (condição para o merge na `main`, feito pelo humano)
- [ ] Todas as tarefas estão `done` e nenhuma `blocked` sem decisão
- [ ] Todos os critérios de aceite da spec foram verificados, no código e rodando de verdade
- [ ] Revisão humana da funcionalidade inteira feita
- [ ] Testes manuais dos fluxos principais feitos, quando houver interface
- [ ] README e docs do projeto refletem o que mudou
- [ ] Migrações (se houver) testadas para frente e para trás
