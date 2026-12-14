#!/usr/bin/env bash
# Loop headless: roda o orquestrador em sessões novas até acabar ou bater o limite.
# Uso: ./scripts/loop.sh <slug-da-feature> [max-iteracoes]
# Rode em ambiente isolado (container/VM). Requer o Claude Code instalado e autenticado.
set -uo pipefail
cd "$(dirname "$0")/.."

SLUG="${1:?Uso: ./scripts/loop.sh <slug> [max-iteracoes]}"
MAX="${2:-20}"
TASKS="docs/specs/${SLUG}.tasks.md"
LOGDIR=".loop-logs"
mkdir -p "$LOGDIR"

[ -f "$TASKS" ] || { echo "Não encontrei $TASKS. Rode /refine antes." >&2; exit 1; }

pendentes() {
  grep -Ec 'status:[[:space:]]*(todo|ready|in_progress|in_review)' "$TASKS" || true
}

for i in $(seq 1 "$MAX"); do
  P="$(pendentes)"
  if [ "$P" -eq 0 ]; then
    echo "Sem tarefas pendentes. Fim."
    break
  fi
  echo "=== Iteração $i/$MAX ($P tarefas pendentes) $(date '+%F %T') ==="

  claude -p "Execute a skill run-feature para a funcionalidade '${SLUG}'. \
Leia docs/workflow.md e progress.md, retome de onde parou e conclua o máximo de tarefas \
que couber nesta sessão, seguindo todos os limites do workflow. Ao terminar, atualize progress.md." \
    --permission-mode acceptEdits \
    --max-turns 200 \
    2>&1 | tee "$LOGDIR/${SLUG}-iter-${i}.log"

  # Freio: se nada mudou nos estados, evita girar à toa
  if [ "$(pendentes)" -eq "$P" ] && [ "$i" -gt 1 ] && [ "$(git status --porcelain | wc -l)" -eq 0 ]; then
    echo "Nenhum progresso nesta iteração. Parando para evitar gasto inútil."
    break
  fi
done

echo
echo "Resumo: $(grep -Ec 'status:[[:space:]]*done' "$TASKS") done, $(grep -Ec 'status:[[:space:]]*blocked' "$TASKS") blocked, $(pendentes) pendentes."
echo "Veja progress.md e os logs em $LOGDIR/."
