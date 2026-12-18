# bme-harness documentation

**Harness = how** (modular structure, SOLID, sync, AI fluency, agent contract, stack materialization playbooks). **Product repos = what** (stack, domain, runtime matrices).

## Canonical (start here — keep this set small)

| Doc | Topic |
|-----|-------|
| [getting-started.md](./getting-started.md) | From-scratch bootstrap |
| [agent-contract.md](./agent-contract.md) | Ask once / execute / escape hatch (HARD STOP on blank stack) |
| [working-style.md](./working-style.md) | Remember human prefs; accelerate later chats |
| [scaffold-stack-materialization.md](./scaffold-stack-materialization.md) | Wire interview-chosen stack into modular layout |
| [harness-excellence-checklist.md](./harness-excellence-checklist.md) | Definition of Done for harness ≥ 0.5.1 |
| [ai-fluency.md](./ai-fluency.md) | 4Ds — how humans and agents collaborate |
| [profiles/modular-architecture.md](./profiles/modular-architecture.md) | Modular profile (web + mobile) |
| [solid-principles.md](./solid-principles.md) | SOLID |
| [repo-structure.md](./repo-structure.md) | Layout + deps; apps vs MFE = product |
| [repo-naming.md](./repo-naming.md) | `bme-svc-…` / consumer / producer / worker |
| [coding-standards.md](./coding-standards.md) | TS / imports / surgical diffs |
| [context-contract.md](./context-contract.md) | What every child repo must have |
| [harness-sync-discipline.md](./harness-sync-discipline.md) | No drift; stack docs stay in product |

## Product-owned (not decided here)

Styling framework, exact stack versions, brand, domain rules, BFF vs Edge matrices, data-layer recipes (e.g. RLS), AI product runtimes, product governance agents → product `AGENTS.md` + product `docs/` / `agents/`.

Layout exceptions → product ADR from `templates/product/docs/layout-exception.md.template`.

## Reference (on-demand only)

Load when the task needs them — **not** required to bootstrap a repo.

| Doc | Topic |
|-----|-------|
| [frontend-architecture.md](./frontend-architecture.md) | FE modular patterns |
| [frontend-quality.md](./frontend-quality.md) | SEO / CWV / a11y bar (public web) |
| [ui-rules.md](./ui-rules.md) | Server/client, semantics |
| [backend-architecture.md](./backend-architecture.md) | Modular TS domains, thin ingress |
| [api-conventions.md](./api-conventions.md) | Zod, errors, idempotency, versioning |
| [security.md](./security.md) | Vendor-neutral security principles |
| [observability.md](./observability.md) | Correlation ids, health, no secrets in logs |
| [evals/scaffold-smoke.md](./evals/scaffold-smoke.md) | End-to-end scaffold smoke eval |
| [evals/scaffold-behavior.md](./evals/scaffold-behavior.md) | Post-scaffold behavioral 5-check (ask / stop / remember) |

## Skills

| Skill | Topic |
|-------|-------|
| `scaffold-repo` | New modular repo (closed tech interview + materialize) |
| `sync-standards` | Link product → harness |
| `implement-code` | Feature / fix implementation |
| `test-code` | Tests / regression coverage |
| `review-code` | Diff / PR review |
| `debug-issue` | Reproduce and fix |

## Profiles

| Id | Status |
|----|--------|
| `modular` | **only profile in use** |
| others | add later if needed; not used today |
