# Repo structure (modular profile)

## Purpose

Canonical layout for BME repos under the **modular** profile — **monorepo stays modular** (features/domains + shared atomic UI). Whether deployable surfaces are **separate apps**, **MFEs**, or a **single app** is defined **in the product repo**, not by the harness.

## Tooling (recommended monorepo)

| Tool | Role |
|------|------|
| **pnpm** workspaces | `workspace:*` deps, deterministic installs |
| **Turborepo** (optional) | Task graph: build, lint, typecheck, dev |
| **TypeScript** strict | Shared `typescript-config` package when multi-package |

## Web — monorepo layout (modular always)

```txt
apps/                      # Separate apps OR MFE hosts/remotes — project decides
packages/
  ui/                      # Atomic components (Button, Input, …) + project styling
  shared/                  # Zod contracts, enums, DTOs (optional name)
  <domain>/                # Domain packages when shared across surfaces
  db/, auth/, integrations/# As needed
features/                  # Optional: domains living inside an app/remote
docs/
docs/bme-harness.md        # Pointer to local ../bme-harness (no docs mirror)
AGENTS.md
```

### Surface packaging (project decision)

| Option | Typical shape | Notes |
|--------|---------------|--------|
| **Separate apps** (default) | `apps/web`, `apps/admin`, … | Shared code via `packages/*` at build time. Not MFE. |
| **MFE** | host + remotes (tooling chosen by product) | Still modular inside each remote; shared UI via package or federated design system. |
| **Single app** | one `app/` + `features/` | Same modular rules; no multi-surface packaging. |

Document the choice in the product `AGENTS.md` / architecture docs.

### Dependency direction (web)

```txt
apps/* (or remotes)  →  features/* / packages/<domain>  →  packages/ui + packages/shared
apps/*  must NOT import another app's internals (unless product MFE contract says otherwise)
packages/ui  must NOT import features, apps, or privileged data clients
packages/*  must NOT import from apps/*
```

### Shared UI module

| Rule | Detail |
|------|--------|
| Contents | Atoms and small primitives reused across the whole project |
| Styling | Whatever framework the **project** chose (e.g. Tailwind) — configured once and imported here |
| Consumers | Features/domains import from `@product/ui` (or `modules/ui`) |
| Forbidden | Domain screens, business rules, data fetching, provider SDKs |

### Features / domains

| Rule | Detail |
|------|--------|
| Unit | One folder/package per feature or domain |
| Owns | Screens/sections for that domain, domain hooks, public API |
| Imports | Shared UI atoms + contracts + server modules — not sibling feature internals |

## Web — single-app layout

```txt
app/                       # Routes (App Router)
features/<domain>/         # Feature / domain modules
modules/ui/                # Atomic shared components + styling entry
lib/                       # Thin helpers only (avoid god-folders)
docs/
docs/bme-harness.md
AGENTS.md
```

Prefer growing `features/<domain>/` over a flat `components/` dumping ground. Keep atoms in `modules/ui/`.

## Mobile — same modular rules

Same as web: **features/domains** + **shared atomic UI** + project-chosen styling kit.

```txt
app/ or src/                 # navigation, providers — orchestration
features/<domain>/           # screens + domain composition for that feature
packages/ui/ or src/ui/      # atoms (Button, Input, …) + styling entry
packages/shared/             # contracts / DTOs when needed
docs/
docs/bme-harness.md
AGENTS.md
```

### Dependency direction (mobile)

```txt
app shell  →  features/<domain>  →  ui + shared
ui  must NOT import features or app shell
features  must NOT re-implement atoms; import from ui
```

| Piece | Owns | Does not own |
|-------|------|--------------|
| **Feature / domain** | Screens, domain hooks, public API | Forked styled primitives |
| **Shared UI** | Atoms + project styling integration | Domain screens, networking secrets |
| **App shell** | Navigation, providers, wiring | Domain rules |

## Ownership rules

1. One feature/domain owns its writes and invariants.
2. Cross-cutting UI atoms live only in the shared UI module.
3. When two features need the same primitive, add it to shared UI in the same PR — do not fork styled copies.

## Related

- `docs/profiles/modular-architecture.md`
- `./frontend-architecture.md`
- `./coding-standards.md`
