# AGENTS.md — bme-harness

Operational guide for humans and agents maintaining the **BME harness** (not a product).

## What this repo is

**Orchestrator**: playbooks so that “scaffold an app” / “add a module” does not require re-explaining structure every time.

Includes templates, skills, the modular profile (SOLID, features + shared UI, sync), **AI Fluency** (4Ds), and the **agent contract** (ask product *what* once; apply *how* always).  
**Does not** choose a specific stack or domain — that is written **once** in the child repo.

Keep it **thin**: few canonical docs; reference on demand.

## Required on every task here

1. Read this `AGENTS.md`.
2. Read `docs/agent-contract.md` and `docs/ai-fluency.md`.
3. Active profile: **modular** (`docs/profiles/`).
4. New profile (e.g. EDA): only when a real second product needs it — doc + template + option in `scaffold-repo` / `sync-standards` together.
5. Docs without product branding.
6. **Documentation language** — all `.md` / `.mdc` files in the harness **must** be written in English.

## Separation

| Harness (how / orchestration) | Product (what / once) |
|-------------------------------|------------------------|
| scaffold interview + sync, modular profile | Vision, stack (Tailwind…), surfaces |
| Modular profile + SOLID | Brand, domain, runbooks, runtime matrices |
| Agent contract + AI Fluency + classic skills | Product AI runtime + product `agents/` governors |
| Templates + layout-exception ADR template | `AGENTS.md` + local docs (+ ADR if needed) |
| Locally referenced checkout | Product: `docs/bme-harness.md` (path), no docs mirror |

Stack / vendor / product-AI-runtime docs stay in the **product** — never as harness defaults.

## Skills (playbooks)

| Skill | Role |
|-------|------|
| `scaffold-repo` | Create a repo with BME shape (closed product interview) |
| `sync-standards` | Pointer + thin Cursor rules to the child |
| `implement-code` | Feature / fix implementation |
| `test-code` | Add or harden tests |
| `review-code` | Review a diff / PR |
| `debug-issue` | Reproduce and fix a failure |

Harness agent template: `agents/harness-docs-reviewer.md` only. Domain governors belong in the product repo.

## Evolution

Standard changes → same PR updates affected docs + templates + `VERSION` (semver minor/patch). Then sync in child repos.
