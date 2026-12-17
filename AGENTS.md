# AGENTS.md — bme-harness

Operational guide for humans and agents maintaining the **BME harness** (not a product).

## What this repo is

**Orchestrator**: playbooks so that “scaffold an app” / “add a module” does not require re-explaining structure every time.

Includes templates, skills, the modular profile (SOLID, features + shared UI, sync), and **AI Fluency** (4Ds) for human–agent collaboration.  
**Does not** choose a specific stack or domain — that is written **once** in the child repo.

Keep it **thin**: few canonical docs; reference on demand.

## Required on every task here

1. Read this `AGENTS.md`.
2. Read `docs/ai-fluency.md` (Delegation, Description, Discernment, Diligence).
3. Active profile: **modular** (`docs/profiles/`).
4. New profile (e.g. EDA): doc + template + option in `scaffold-repo` / `sync-standards`.
5. Docs without product branding.
6. **Documentation language** — all `.md` / `.mdc` files in the harness **must** be written in English.

## Separation

| Harness (how / orchestration) | Product (what / once) |
|-------------------------------|------------------------|
| scaffold, sync, modular profile | Vision, stack (Tailwind…), surfaces |
| Modular profile + SOLID | Brand, domain, runbooks, runtime matrices |
| AI Fluency + classic skills | Product AI runtime + product `agents/` governors |
| Templates | `AGENTS.md` + local docs |
| Locally referenced checkout | Product: `docs/bme-harness.md` (path), no docs mirror |

Stack / vendor / product-AI-runtime docs stay in the **product** — never as harness defaults.

## Skills (playbooks)

| Skill | Role |
|-------|------|
| `scaffold-repo` | Create a repo with BME shape |
| `sync-standards` | Pointer + thin Cursor rules to the child |
| `implement-code` | Feature / fix implementation |
| `test-code` | Add or harden tests |
| `review-code` | Review a diff / PR |
| `debug-issue` | Reproduce and fix a failure |

Harness agent template: `agents/harness-docs-reviewer.md` only. Domain governors belong in the product repo.

## Evolution

Standard changes → same PR updates affected docs + templates + `VERSION` (semver minor/patch). Then sync in child repos.
