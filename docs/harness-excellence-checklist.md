# Harness excellence checklist (Definition of Done)

This is the bar for **bme-harness ≥ 0.5.2**. Treat as fail-closed.

## Contract

- [ ] `docs/agent-contract.md` — ask product/tech + working style once; HARD STOP if blank; apply modular how; ADR escape hatch
- [ ] `docs/working-style.md` — memory discipline fail-closed (same-turn `AGENTS.md` patch; chat-only = FAIL)
- [ ] `.cursor/rules/working-style-memory.mdc` alwaysApply (harness + templates)
- [ ] No harness default framework (never prescribe a product runtime)
- [ ] `docs/scaffold-stack-materialization.md` — recipes as playbooks only; never before open runtime answer
- [ ] `scaffold-repo` skill has explicit HARD STOP + requires `evals/scaffold-behavior.md`

## Skeletons

- [ ] `templates/repo/modular/monorepo/` has `apps/`, `features/`, `packages/ui`, `packages/shared`, rules, AGENTS template with Stack placeholders
- [ ] `templates/repo/modular/app/` has `src/`, `features/_example/`, `modules/ui`, rules, AGENTS template with Stack placeholders
- [ ] Layout-exception template exists under `templates/product/docs/`

## Skills

- [ ] All six skills reference agent-contract behavior where relevant
- [ ] All six skills have fail-closed **Done when**
- [ ] `scaffold-repo` requires tech interview + materialize + sync

## Tooling

- [ ] `scripts/harness-self-check.sh` exits 0
- [ ] `VERSION` is semver and matches product pointers after sync
- [ ] Canonical index lists agent-contract, materialization, excellence checklist

## Validation

- [ ] Dry-run smoke scaffold (see `docs/evals/scaffold-smoke.md`) PASS
- [ ] Behavioral eval (see `docs/evals/scaffold-behavior.md`) all 5 PASS on that scaffold
- [ ] At least one product repo pointer aligned to this `VERSION`

## Related

- `./agent-contract.md`
- `./scaffold-stack-materialization.md`
- `./evals/scaffold-smoke.md`
