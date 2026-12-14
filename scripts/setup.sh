#!/usr/bin/env bash
# Configura o repositório recém-criado a partir do template.
# Requisitos: gh CLI autenticado (gh auth login) e permissão de admin no repositório.
# Uso: ./scripts/setup.sh [branch-principal]
set -euo pipefail

BRANCH="${1:-}"   # vazio = usa a branch padrão do repositório (main, master...)

command -v gh >/dev/null || { echo "Instale o gh CLI: https://cli.github.com" >&2; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "Rode 'gh auth login' primeiro." >&2; exit 1; }

REPO="$(gh repo view --json nameWithOwner -q .nameWithOwner)"
VISIBILITY="$(gh repo view --json visibility -q .visibility)"
[ -n "$BRANCH" ] || BRANCH="$(gh repo view --json defaultBranchRef -q .defaultBranchRef.name)"
echo "Repositório: $REPO ($VISIBILITY)"

echo "==> Merge: squash, auto-merge e apagar branch após o merge"
gh api -X PATCH "repos/$REPO" \
  -F allow_auto_merge=true \
  -F delete_branch_on_merge=true \
  -F allow_squash_merge=true \
  -F allow_merge_commit=false \
  -F allow_rebase_merge=false >/dev/null

echo "==> Secret ANTHROPIC_API_KEY (necessário para os workflows do Claude)"
if gh secret list | grep -q '^ANTHROPIC_API_KEY'; then
  echo "    já existe, mantendo."
else
  read -r -s -p "    Cole a chave (entrada oculta, Enter para pular): " KEY; echo
  if [ -n "${KEY:-}" ]; then
    printf '%s' "$KEY" | gh secret set ANTHROPIC_API_KEY
    echo "    salva."
  else
    echo "    pulado. Os workflows de revisão não funcionarão até configurar."
  fi
fi

echo "==> Labels"
for l in "feature:0E8A16" "blocked:B60205" "agent:5319E7" "size-override:FBCA04"; do
  name="${l%%:*}"; color="${l##*:}"
  gh label create "$name" --color "$color" --force >/dev/null 2>&1 || true
done

echo "==> Proteção da branch $BRANCH (CI obrigatório, sem force push)"
if gh api -X PUT "repos/$REPO/branches/$BRANCH/protection" --input - >/dev/null 2>&1 <<EOF
{
  "required_status_checks": { "strict": true, "contexts": ["ci", "pr-size"] },
  "enforce_admins": false,
  "required_pull_request_reviews": null,
  "restrictions": null,
  "allow_force_pushes": false,
  "allow_deletions": false
}
EOF
then
  echo "    ok."
else
  echo "    NÃO foi possível ativar. Em repositório privado no plano gratuito o GitHub não oferece"
  echo "    branch protection. Opções: tornar o repositório público, assinar o plano Pro, ou"
  echo "    aceitar que o auto-merge NÃO espera o CI e manter o merge na main como ato humano."
fi

echo
echo "Pronto. Próximos passos:"
echo "  1. Abra o Claude Code aqui e rode /kickoff"
echo "  2. Rode /refine para a primeira funcionalidade"
