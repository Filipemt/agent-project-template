#!/usr/bin/env bash
# Cria (ou completa) a estrutura do vault do Obsidian para este projeto e liga o repositório a ele.
# Uso: ./scripts/vault-init.sh <caminho-do-vault> [nome-do-projeto]
# Idempotente: nunca sobrescreve arquivos que já existem.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd -P)"
TPL="$REPO_ROOT/.claude/skills/vault-init/templates"

VAULT_IN="${1:?Uso: ./scripts/vault-init.sh <caminho-do-vault> [nome-do-projeto]}"
VAULT_IN="${VAULT_IN/#\~/$HOME}"

PROJ_RAW="${2:-$(basename "$REPO_ROOT")}"
PROJ="$(printf '%s' "$PROJ_RAW" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+|-+$//g')"
[ -n "$PROJ" ] || { echo "Nome de projeto inválido." >&2; exit 1; }

DATA="$(date +%F)"

[ -d "$TPL" ] || { echo "Templates não encontrados em $TPL" >&2; exit 1; }

if [ ! -d "$VAULT_IN" ]; then
  echo "A pasta $VAULT_IN não existe. Criando (o Obsidian a reconhece como vault quando você a abrir)."
  mkdir -p "$VAULT_IN"
fi
VAULT="$(cd "$VAULT_IN" && pwd -P)"

created=0
render() {  # render <template> <destino>  (substitui {{PROJETO}} e {{DATA}}; não sobrescreve)
  if [ -e "$2" ]; then return 0; fi
  mkdir -p "$(dirname "$2")"
  sed -e "s/{{PROJETO}}/$PROJ/g" -e "s/{{DATA}}/$DATA/g" "$1" > "$2"
  echo "  + ${2#$VAULT/}"
  created=$((created + 1))
}
copy_raw() {  # copy_raw <template> <destino>  (cópia literal; não sobrescreve)
  if [ -e "$2" ]; then return 0; fi
  mkdir -p "$(dirname "$2")"
  cp "$1" "$2"
  echo "  + ${2#$VAULT/}"
  created=$((created + 1))
}

echo "Vault:   $VAULT"
echo "Projeto: $PROJ"
echo "Criando o que falta:"

# --- Camada global (compartilhada entre projetos) ---
render   "$TPL/vault-CLAUDE.md"  "$VAULT/CLAUDE.md"
render   "$TPL/_index.md"        "$VAULT/_index.md"
render   "$TPL/preferencias.md"  "$VAULT/preferencias.md"
mkdir -p "$VAULT/licoes" "$VAULT/stacks" "$VAULT/ideias" "$VAULT/projetos"

# --- Modelos usados pelo agente (cópia literal, com os campos {{...}} para preencher) ---
for m in decisao licao sessao; do
  copy_raw "$TPL/$m.md" "$VAULT/_modelos/$m.md"
done

# --- Camada do projeto ---
P="$VAULT/projetos/$PROJ"
render "$TPL/projeto-index.md" "$P/_index.md"
render "$TPL/status.md"        "$P/status.md"
mkdir -p "$P/decisoes" "$P/sessoes"

# --- Registrar o projeto no índice global (uma vez) ---
LINK="- [[projetos/$PROJ/_index|$PROJ]]"
if ! grep -qF "[[projetos/$PROJ/_index" "$VAULT/_index.md"; then
  printf '%s\n' "$LINK" >> "$VAULT/_index.md"
  echo "  + link do projeto em _index.md"
fi

# --- Ligar este repositório ao vault (arquivo local, fora do git) ---
mkdir -p "$REPO_ROOT/.claude"
printf 'VAULT=%s\nPROJECT=%s\n' "$VAULT" "$PROJ" > "$REPO_ROOT/.claude/vault.local"
echo "  + .claude/vault.local (não vai para o git)"

# --- Permitir que o agente leia/escreva no vault (settings.local.json, não versionado) ---
LOCAL="$REPO_ROOT/.claude/settings.local.json"
[ -f "$LOCAL" ] || echo '{}' > "$LOCAL"
if command -v jq >/dev/null 2>&1; then
  tmp="$(mktemp)"
  jq --arg d "$VAULT" '.permissions.additionalDirectories = (((.permissions.additionalDirectories // []) + [$d]) | unique)' "$LOCAL" > "$tmp" && mv "$tmp" "$LOCAL"
elif command -v python3 >/dev/null 2>&1; then
  python3 - "$LOCAL" "$VAULT" <<'PY'
import json, sys
p, v = sys.argv[1], sys.argv[2]
d = json.load(open(p))
perm = d.setdefault("permissions", {})
dirs = perm.setdefault("additionalDirectories", [])
if v not in dirs:
    dirs.append(v)
json.dump(d, open(p, "w"), indent=2, ensure_ascii=False)
open(p, "a").write("\n")
PY
elif command -v node >/dev/null 2>&1; then
  node -e '
    const fs=require("fs"),[p,v]=process.argv.slice(1);
    const d=JSON.parse(fs.readFileSync(p,"utf8"));
    d.permissions=d.permissions||{}; d.permissions.additionalDirectories=d.permissions.additionalDirectories||[];
    if(!d.permissions.additionalDirectories.includes(v)) d.permissions.additionalDirectories.push(v);
    fs.writeFileSync(p,JSON.stringify(d,null,2)+"\n");
  ' "$LOCAL" "$VAULT"
else
  echo "AVISO: sem jq, python3 ou node. Rode '/add-dir $VAULT' no Claude Code para dar acesso ao vault." >&2
fi
echo "  + permissão de acesso ao vault em .claude/settings.local.json"

echo
echo "Pronto ($created arquivos novos). Abra o vault no Obsidian: $VAULT"
echo "Reinicie a sessão do Claude Code para o acesso ao vault valer."
