#!/usr/bin/env bash
# Run this skill's eval suite with Claude Code's own `claude plugin eval`.
# The eval tool loads a plugin root, so this builds one in a temp dir: .claude-plugin/plugin.json,
# skills/purple-team (this repo without evals/ and .git) and evals/.
# Without the manifest the skill never loads and every Skill grader fails.
# Usage: scripts/run_evals.sh [extra claude plugin eval args, e.g. --runs 1 --case hsts-over-http-conflict]
set -euo pipefail
name=purple-team
here="$(cd "$(dirname "$0")/.." && pwd)"
root="$(mktemp -d "${TMPDIR:-/tmp}/$name-eval.XXXXXX")"
mkdir -p "$root/.claude-plugin" "$root/skills/$name"
cat > "$root/.claude-plugin/plugin.json" <<JSON
{ "name": "$name", "version": "0.1.0", "description": "Security review skill (eval wrapper)", "author": { "name": "Wayne Chiu" } }
JSON
(cd "$here" && tar cf - --exclude ./evals --exclude ./.git --exclude __pycache__ .) | (cd "$root/skills/$name" && tar xf -)
cp -R "$here/evals" "$root/evals"
rm -rf "$root/evals/results"
cd "$root"
claude plugin validate . --strict
claude plugin eval . --trust-plugin --scaffold --no-publish --allow-tools Write Edit Bash --json "$root/result.json" "$@"
echo "plugin root: $root"
