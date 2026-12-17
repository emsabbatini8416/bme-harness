---
name: scaffold-repo
description: >-
  Scaffold a new BME product repo from modular templates (features + shared UI).
  Use when creating a repository, "arma un app", bootstrap from harness, monorepo
  or single-app under the modular profile. Runs a closed product interview, then
  applies modular how without negotiating folder conventions.
---

# Scaffold repo

**Profile today: `modular` only.** Structure the repo and components for that profile. Do not scaffold unused future profiles.

Follow `{harness_path}/docs/agent-contract.md`.

## Intent

When the user asks to create an app/repo:

1. Apply modular shape **without** asking for folder conventions (features vs shared UI).
2. Run a **closed interview** for product *what* — ask only missing items → `AGENTS.md`.
3. Link the repo to the local harness via **sync-standards**.

## Closed interview (ask only what’s missing)

| # | Ask | Persist |
|---|-----|---------|
| 1 | **Target path** | filesystem |
| 2 | **Variant** — `monorepo` or `app` | template choice |
| 3 | **Product name** (+ **repo slug** if naming applies — `docs/repo-naming.md`) | `AGENTS.md` |
| 4 | **Stack** — framework, styling, data/auth as relevant | `AGENTS.md` |
| 5 | **Surfaces** — separate apps / single app / MFE | `AGENTS.md` |

**Do not ask:** features vs shared UI, SOLID, or whether to use modular — those are harness defaults.

If the human explicitly wants a **non-modular layout**, stop normal scaffold assumptions: confirm once, then after scaffold add a layout-exception ADR from `templates/product/docs/layout-exception.md.template` and link it from `AGENTS.md`. Prefer modular unless they insist.

Profile defaults to **`modular`**. Only use another profile if the user explicitly adopts one that already has templates.

## Structure to create

| Path | Role |
|------|------|
| `apps/*` or `app/` | Orchestration / routes |
| `features/<domain>/` or `apps/<app>/features/<domain>/` | Feature compositions |
| `packages/ui` or `components/ui` / `modules/ui` | Atomic shared components only |
| `docs/`, `AGENTS.md` | Product context |
| After sync: `docs/bme-harness.md` | Pointer to local harness checkout |

## Steps

1. Complete the closed interview (skip answers the user already gave).
2. Copy `templates/repo/modular/<variant>/`.
3. Replace `{{PRODUCT_NAME}}`, `{{PRODUCT_SLUG}}`.
4. Write `AGENTS.md` with stack + surfaces + pointer to modular layout (and exception ADR link if any).
5. Ensure features + shared UI paths exist.
6. Run **sync-standards** (`architecture_profile: modular`).
7. Point `docs/context-loading.md` at modular defaults + `agent-contract.md` / `ai-fluency.md`.
8. No first commit unless the user asks.

## Components rule (bake into AGENTS / layout)

- New **UI compositions / screens / sections** → feature folder.
- New **atoms** (Button, Input, …) → shared UI only; wire project styling there.
- Do not put domain screens inside shared UI.
