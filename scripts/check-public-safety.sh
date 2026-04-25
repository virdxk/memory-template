#!/usr/bin/env bash
set -euo pipefail

fail() {
  printf 'public-safety: %s\n' "$1" >&2
  exit 1
}

if ! command -v rg >/dev/null 2>&1; then
  fail "ripgrep (rg) is required"
fi

root="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
cd "$root"

if git ls-files | rg -q '(^|/)(\.obsidian/plugins|\.claude|\.claudian|\.codex)(/|$)'; then
  fail "tracked agent, plugin, or local workspace state found"
fi

if git ls-files | rg -q '(^|/)\.obsidian/(workspace|workspace-mobile|graph)\.json$'; then
  fail "tracked Obsidian workspace or graph state found"
fi

if rg -n --hidden --glob '!.git/**' --glob '!scripts/check-public-safety.sh' \
  '(/Users/[^[:space:]]+|C:\\Users\\|/home/[^[:space:]]+)' .; then
  fail "local machine path found"
fi

if rg -n --hidden --glob '!.git/**' --glob '!scripts/check-public-safety.sh' \
  '(AKIA[0-9A-Z]{16}|-----BEGIN (RSA |OPENSSH |EC |DSA )?PRIVATE KEY-----|xox[baprs]-[A-Za-z0-9-]+|ghp_[A-Za-z0-9_]{20,}|github_pat_[A-Za-z0-9_]+)' .; then
  fail "secret-like token or private key found"
fi

if rg -n --hidden --glob '!.git/**' --glob '!scripts/check-public-safety.sh' \
  '(password|passwd|client_secret|api[_-]?key|access[_-]?token|bearer[[:space:]]+[A-Za-z0-9._-]+)' .; then
  fail "credential-like text found"
fi

if [[ -f .public-safety-denylist ]]; then
  while IFS= read -r pattern || [[ -n "$pattern" ]]; do
    [[ -z "$pattern" || "$pattern" == \#* ]] && continue
    if rg -n --hidden --glob '!.git/**' --fixed-strings "$pattern" .; then
      fail "private denylist term found"
    fi
  done < .public-safety-denylist
fi

printf 'public-safety: ok\n'
