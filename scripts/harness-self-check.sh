#!/usr/bin/env bash
# Fail-closed structural checks for bme-harness excellence (≥ 0.5.2).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
FAIL=0

ok() { echo "OK  $*"; }
bad() { echo "FAIL $*" >&2; FAIL=1; }

need_file() {
  if [[ -f "$1" ]]; then ok "file $1"; else bad "missing file $1"; fi
}

need_dir() {
  if [[ -d "$1" ]]; then ok "dir  $1"; else bad "missing dir $1"; fi
}

echo "== bme-harness self-check =="
echo "ROOT=$ROOT"

# Version
need_file "VERSION"
VERSION="$(tr -d '[:space:]' < VERSION)"
if [[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  ok "VERSION=$VERSION"
else
  bad "VERSION not semver: '$VERSION'"
fi

# Canonical docs
for f in \
  docs/agent-contract.md \
  docs/working-style.md \
  docs/scaffold-stack-materialization.md \
  docs/harness-excellence-checklist.md \
  docs/getting-started.md \
  docs/ai-fluency.md \
  docs/context-contract.md \
  docs/profiles/modular-architecture.md \
  docs/repo-structure.md \
  docs/evals/scaffold-smoke.md \
  docs/evals/scaffold-behavior.md
do
  need_file "$f"
done

need_file ".cursor/rules/working-style-memory.mdc"
need_file "templates/repo/modular/app/.cursor/rules/working-style-memory.mdc"
need_file "templates/repo/modular/monorepo/.cursor/rules/working-style-memory.mdc"

# Skills
for s in scaffold-repo sync-standards implement-code test-code review-code debug-issue; do
  need_file ".cursor/skills/$s/SKILL.md"
  if grep -q "Done when" ".cursor/skills/$s/SKILL.md"; then
    ok "Done when in $s"
  else
    bad "Done when missing in $s"
  fi
done

if grep -q "agent-contract" .cursor/skills/scaffold-repo/SKILL.md; then
  ok "scaffold-repo references agent-contract"
else
  bad "scaffold-repo missing agent-contract reference"
fi

if grep -q "scaffold-stack-materialization" .cursor/skills/scaffold-repo/SKILL.md; then
  ok "scaffold-repo references materialization"
else
  bad "scaffold-repo missing materialization reference"
fi

# Monorepo skeleton
need_dir "templates/repo/modular/monorepo/apps"
need_dir "templates/repo/modular/monorepo/features"
need_dir "templates/repo/modular/monorepo/packages/ui"
need_dir "templates/repo/modular/monorepo/packages/shared"
need_file "templates/repo/modular/monorepo/AGENTS.md.template"
need_file "templates/repo/modular/monorepo/packages/ui/src/index.ts"
need_file "templates/repo/modular/monorepo/.cursor/rules/day-to-day-modular.mdc"

# App skeleton
need_dir "templates/repo/modular/app/src"
need_dir "templates/repo/modular/app/features/_example"
need_dir "templates/repo/modular/app/modules/ui"
need_file "templates/repo/modular/app/AGENTS.md.template"
need_file "templates/repo/modular/app/modules/ui/src/index.ts"
need_file "templates/repo/modular/app/.cursor/rules/day-to-day-modular.mdc"

need_file "templates/product/docs/layout-exception.md.template"

# Placeholders
for t in \
  templates/repo/modular/monorepo/AGENTS.md.template \
  templates/repo/modular/app/AGENTS.md.template
do
  if grep -q "{{PRODUCT_NAME}}" "$t" && grep -q "{{STACK_APP_RUNTIME}}" "$t" && grep -q "{{WS_GIT_POLICY}}" "$t"; then
    ok "placeholders in $t"
  else
    bad "missing PRODUCT_NAME, STACK_APP_RUNTIME, or WS_GIT_POLICY in $t"
  fi
done

if grep -q "HARD STOP" .cursor/skills/scaffold-repo/SKILL.md; then
  ok "scaffold-repo has HARD STOP"
else
  bad "scaffold-repo missing HARD STOP"
fi

if grep -q "scaffold-behavior" .cursor/skills/scaffold-repo/SKILL.md; then
  ok "scaffold-repo requires behavior eval"
else
  bad "scaffold-repo missing scaffold-behavior eval"
fi

if grep -q "chat-only" docs/working-style.md && grep -q "same turn" docs/working-style.md; then
  ok "working-style memory discipline present"
else
  bad "working-style missing fail-closed memory discipline"
fi

# Denylist product bleed / default-stack claims in published docs (not skill consumer examples)
DENY_HITS="$(grep -RIn --include='*.md' -E 'Vendemás|Vendemas|BME uses Next|default stack is Next' docs AGENTS.md README.md agents 2>/dev/null || true)"
DENY_HITS="$(echo "$DENY_HITS" | grep -v 'never say' | grep -v 'Inventing stack' | grep -v 'no harness default' | grep -v 'Not a harness default' | grep -v 'harness docs never say' | grep -v 'does not default' || true)"
if [[ -n "$(echo "$DENY_HITS" | tr -d '[:space:]')" ]]; then
  echo "$DENY_HITS" >&2
  bad "denylist hit in harness docs (product brand or default-stack claim)"
else
  ok "denylist clean (no product brand / default-stack claim)"
fi

if [[ "$FAIL" -ne 0 ]]; then
  echo "== RESULT: FAIL ==" >&2
  exit 1
fi

echo "== RESULT: PASS =="
exit 0
