#!/usr/bin/env bash
# Hook SessionStart: se o vault estiver configurado, injeta no contexto da sessão o estado do projeto.
# O que este script imprime no stdout entra no contexto do agente. Sem vault, não imprime nada.
set -uo pipefail

ROOT="${CLAUDE_PROJECT_DIR:-$(pwd)}"
CFG="$ROOT/.claude/vault.local"
[ -f "$CFG" ] || exit 0

VAULT="$(grep '^VAULT=' "$CFG" | head -1 | cut -d= -f2-)"
PROJ="$(grep '^PROJECT=' "$CFG" | head -1 | cut -d= -f2-)"
P="$VAULT/projetos/$PROJ"

if [ ! -d "$P" ]; then
  echo "[vault] Configurado em $VAULT, mas a pasta do projeto '$PROJ' não existe. Rode ./scripts/vault-init.sh \"$VAULT\" $PROJ"
  exit 0
fi

echo "## Memória do vault — projeto '$PROJ'"
echo "Vault: $VAULT"
echo
if [ -f "$P/status.md" ]; then
  echo "### status.md"
  head -n 60 "$P/status.md"
  echo
fi

if [ -d "$P/decisoes" ] && [ -n "$(ls -A "$P/decisoes" 2>/dev/null)" ]; then
  echo "### Decisões mais recentes (leia a nota inteira se for relevante)"
  ls -1t "$P/decisoes" | head -n 8 | sed "s|^|- $P/decisoes/|"
  echo
fi

if [ -d "$P/sessoes" ] && [ -n "$(ls -A "$P/sessoes" 2>/dev/null)" ]; then
  LAST="$(ls -1t "$P/sessoes" | head -n 1)"
  echo "### Última sessão: $LAST"
  head -n 25 "$P/sessoes/$LAST"
  echo
fi

echo "Lembrete: registre decisões no vault NA HORA em que forem tomadas (modelo em $VAULT/_modelos/decisao.md) e use /salvar ao fim da sessão."
exit 0
