#!/usr/bin/env bash
# Único ponto de verdade do "está verde". Rodado pelo CI, pelo agente e por você.
# PREENCHER no /kickoff: troque cada bloco pelo comando real da stack.
set -euo pipefail
cd "$(dirname "$0")/.."

if [ ! -f .ci-configured ]; then
  echo "scripts/ci.sh ainda não foi configurado para este projeto." >&2
  echo "Edite este arquivo com os comandos reais e crie o arquivo .ci-configured." >&2
  exit 1
fi

echo "==> Instalar dependências"
# Exemplos: npm ci | pip install -r requirements.txt | ./mvnw -q dependency:resolve

echo "==> Lint e formatação"
# Exemplos: npm run lint | ruff check . | ./mvnw -q checkstyle:check

echo "==> Checagem de tipos"
# Exemplos: npm run typecheck | mypy . | (não se aplica)

echo "==> Testes"
# Exemplos: npm test | pytest -q | ./mvnw -q test

echo "==> Auditoria de dependências"
# Exemplos: npm audit --audit-level=high | pip-audit

echo "OK"
