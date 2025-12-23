#!/usr/bin/env bash
set -euo pipefail

fail() {
  echo "❌ $1" >&2
  exit 1
}

has() {
  command -v "$1" >/dev/null 2>&1
}

echo "🔎 agentkit preflight checks"

has node || fail "Node.js is not installed. Install Node.js (LTS recommended) and re-run."
echo "✅ node: $(node -v)"

if has pnpm; then
  echo "✅ pnpm: $(pnpm -v)"
elif has yarn; then
  echo "✅ yarn: $(yarn -v)"
elif has npm; then
  echo "✅ npm: $(npm -v)"
else
  fail "No package manager found (pnpm, yarn, or npm). Install one and re-run."
fi

echo "🎉 Preflight complete."
