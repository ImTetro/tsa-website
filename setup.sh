#!/usr/bin/env bash
# TSA web toolkit: installs every website design/animation plugin into Claude Code.
# Usage:  ./setup.sh      (safe to run again; it updates)
set -u
DIR="$(cd "$(dirname "$0")" && pwd)"
command -v claude >/dev/null || { echo "Claude Code not found. Install it first: https://claude.com/claude-code"; exit 1; }

echo "==> Updating toolkit"
git -C "$DIR" pull --ff-only 2>/dev/null || true

echo "==> Adding marketplaces"
claude plugin marketplace add "$DIR"                              || true
claude plugin marketplace add anthropics/claude-plugins-official  || true
claude plugin marketplace add anthropics/knowledge-work-plugins   || true
claude plugin marketplace add greensock/gsap-skills               || true
claude plugin marketplace update                                  || true

echo "==> Installing plugins"
grep -vE '^\s*(#|$)' "$DIR/plugins.txt" | while read -r p; do
  echo "  - $p"; claude plugin install "$p" -s user -y >/dev/null 2>&1 && echo "    ok" || echo "    FAILED (try: claude plugin install $p)"
done

echo
echo "Done. Restart Claude Code and run /plugin to check."
echo "claude.ai (chat app) needs a few manual steps: see README.md"
