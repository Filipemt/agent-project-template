# Tarefas: NOME DA FUNCIONALIDADE

Spec: `docs/specs/<slug>.md`

Regras:
- Cada tarefa cabe em um PR pequeno e entrega algo testável.
- `depende_de` lista ids que precisam estar `done`.
- `status`: todo | ready | in_progress | in_review | done | blocked
- `criterios` referencia os CA da spec que a tarefa cobre.
- `arquivos` indica a área afetada. Tarefas que mexem nos mesmos arquivos não rodam em paralelo.

```yaml
- id: T1
  titulo: Exemplo, esquema de dados do recurso
  depende_de: []
  status: ready
  criterios: [CA1]
  arquivos: [src/models/]
  notas: ""

- id: T2
  titulo: Exemplo, endpoint de criação
  depende_de: [T1]
  status: todo
  criterios: [CA1, CA2]
  arquivos: [src/routes/]
  notas: ""
```
