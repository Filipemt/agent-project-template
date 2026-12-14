#!/usr/bin/env bash
# Hook PreToolUse (Bash): bloqueia comandos perigosos mesmo se a allowlist falhar.
# Recebe JSON no stdin. Saída com código 2 bloqueia a chamada e mostra a mensagem ao agente.
set -uo pipefail

input="$(cat)"

if command -v jq >/dev/null 2>&1; then
  cmd="$(printf '%s' "$input" | jq -r '.tool_input.command // empty')"
else
  cmd="$input"
fi

[ -z "$cmd" ] && exit 0

block() {
  echo "BLOQUEADO pelo hook de segurança: $1" >&2
  echo "Se isso for realmente necessário, marque a tarefa como blocked e peça ao humano." >&2
  exit 2
}

case "$cmd" in
  *"git push"*"--force"*|*"git push"*" -f"*) block "push forçado" ;;
  *"git push"*" main"*|*"git push"*":main"*|*"git push"*" master"*|*"git push"*":master"*) block "push direto na branch principal" ;;
  *"git reset --hard"*) block "git reset --hard" ;;
  *"git clean -fd"*) block "git clean -fd" ;;
  *"rm -rf /"*|*"rm -rf ~"*|*"rm -rf \$HOME"*) block "remoção recursiva ampla" ;;
  *"--no-verify"*) block "pular hooks do git (--no-verify)" ;;
  *"| sh"*|*"| bash"*|*"|sh"*|*"|bash"*) block "executar script baixado via pipe" ;;
  *"chmod 777"*) block "permissões amplas demais" ;;
  *"gh secret"*) block "manipular secrets do repositório" ;;
esac

exit 0
