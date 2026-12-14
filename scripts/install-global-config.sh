#!/usr/bin/env bash
# Instala suas preferências globais do Claude Code (valem para TODOS os projetos).
#  - ~/.claude/settings.json : attribution vazio (sem Co-Authored-By nem rodapé nos commits/PRs)
#  - ~/.claude/CLAUDE.md     : regras de git (commits atômicos, PR <= 400 linhas, tudo no seu nome)
# Seguro para rodar mais de uma vez: faz backup, faz merge e não duplica o bloco.
set -euo pipefail

CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
SETTINGS="$CLAUDE_DIR/settings.json"
MEMORY="$CLAUDE_DIR/CLAUDE.md"
MARK_START="<!-- global-git-rules:start -->"
MARK_END="<!-- global-git-rules:end -->"

mkdir -p "$CLAUDE_DIR"

# ---------- settings.json ----------
[ -f "$SETTINGS" ] && cp "$SETTINGS" "$SETTINGS.bak.$(date +%Y%m%d%H%M%S)"
[ -f "$SETTINGS" ] || echo '{}' > "$SETTINGS"

if command -v jq >/dev/null 2>&1; then
  tmp="$(mktemp)"
  jq '.attribution = ((.attribution // {}) + {"commit": "", "pr": ""}) | del(.includeCoAuthoredBy)' "$SETTINGS" > "$tmp"
  mv "$tmp" "$SETTINGS"
elif command -v python3 >/dev/null 2>&1; then
  python3 - "$SETTINGS" <<'PY'
import json, sys
p = sys.argv[1]
d = json.load(open(p))
a = d.get("attribution") if isinstance(d.get("attribution"), dict) else {}
a.update({"commit": "", "pr": ""})
d["attribution"] = a
d.pop("includeCoAuthoredBy", None)
json.dump(d, open(p, "w"), indent=2, ensure_ascii=False)
open(p, "a").write("\n")
PY
elif command -v node >/dev/null 2>&1; then
  node -e '
    const fs=require("fs"),p=process.argv[1];
    const d=JSON.parse(fs.readFileSync(p,"utf8"));
    d.attribution=Object.assign(typeof d.attribution==="object"&&d.attribution?d.attribution:{},{commit:"",pr:""});
    delete d.includeCoAuthoredBy;
    fs.writeFileSync(p,JSON.stringify(d,null,2)+"\n");
  ' "$SETTINGS"
else
  echo "Precisa de jq, python3 ou node para editar o settings.json." >&2
  exit 1
fi
echo "OK  $SETTINGS (attribution zerado)"

# ---------- CLAUDE.md global ----------
BLOCK="$MARK_START
# Regras globais (git)

- Commits atômicos: uma mudança lógica por commit, mensagem no imperativo (feat:, fix:, test:, docs:, refactor:, chore:).
- Cada PR tem no máximo 400 linhas alteradas (excluindo lockfiles e código gerado). Se passar disso, divida em mais de um PR antes de abrir.
- Nunca adicione Co-Authored-By nem rodapé \"Generated with Claude Code\" em commits ou PRs.
- Todos os commits e PRs saem no meu nome, com a identidade git já configurada na máquina. Nunca altere user.name nem user.email.
$MARK_END"

if [ -f "$MEMORY" ] && grep -qF "$MARK_START" "$MEMORY"; then
  echo "OK  $MEMORY (bloco já existia, mantido)"
else
  [ -f "$MEMORY" ] && printf '\n' >> "$MEMORY"
  printf '%s\n' "$BLOCK" >> "$MEMORY"
  echo "OK  $MEMORY (bloco adicionado)"
fi

# ---------- identidade do git ----------
name="$(git config --global user.name || true)"; email="$(git config --global user.email || true)"
if [ -z "$name" ] || [ -z "$email" ]; then
  echo
  echo "ATENÇÃO: sua identidade global do git não está completa. Configure para os commits saírem no seu nome:"
  echo '  git config --global user.name  "Seu Nome"'
  echo '  git config --global user.email "seu@email.com"'
else
  echo "OK  commits sairão como: $name <$email>"
fi

echo
echo "Pronto. Abra uma nova sessão do Claude Code para valer."
