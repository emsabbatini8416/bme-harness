---
name: scaffold-repo
description: >-
  Scaffold a new BME product repo from modular templates (features + shared UI).
  Use when creating a repository, "arma un app", bootstrap from harness, monorepo
  or single-app under the modular profile.
---

# Scaffold repo

**Profile today: `modular` only.** Structure the repo and components for that profile. Do not scaffold unused future profiles.

## Intent

When the user asks to create an app/repo, apply modular shape without re-asking for folder conventions:

1. Features/domains + shared atomic UI + TypeScript backend modules
2. Product owns stack (Tailwind, etc.) — ask once → `AGENTS.md`
3. Surfaces (separate apps / single app / MFE) — ask once → `AGENTS.md`

## Inputs (ask only what’s missing)

1. **Target path**
2. **Variant** — `monorepo` or `app` (under `templates/repo/modular/`)
3. **Product name** + **repo slug** if naming applies (`docs/repo-naming.md`)
4. **Stack** → product `AGENTS.md`
5. **Surfaces** → product `AGENTS.md`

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

1. Copy `templates/repo/modular/<variant>/`.
2. Replace `{{PRODUCT_NAME}}`, `{{PRODUCT_SLUG}}`.
3. Write `AGENTS.md` with stack + surfaces + pointer to modular layout.
4. Ensure features + shared UI paths exist.
5. Run **sync-standards** (`architecture_profile: modular`).
6. Point `docs/context-loading.md` at modular defaults.
7. No first commit unless the user asks.

## Components rule (bake into AGENTS / layout)

- New **UI compositions / screens / sections** → feature folder.
- New **atoms** (Button, Input, …) → shared UI only; wire project styling there.
- Do not put domain screens inside shared UI.
