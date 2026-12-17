# Frontend architecture (modular profile)

## Purpose

How BME frontends are structured (web and mobile): modular by **features/domains**, shared **atomic UI**, project-chosen styling framework.

## Web structure (canonical)

Monorepo frontends are **always modular**. Packaging of surfaces is a **product decision**:

- **Separate apps** under `apps/*` (default), or
- **MFE** host/remotes if the project adopts them, or
- **Single app** with internal features

```txt
features/<domain>/     # domain UI + composition (or packages/<domain>) — always
packages/ui | modules/ui
  atoms/               # Button, Input, … — no business logic
  styles entry         # project's styling framework imported once
app(s)/ or host+remotes/  # product chooses; orchestrate features only
```

| Piece | Owns | Does not own |
|-------|------|--------------|
| **Feature / domain** | Screens, domain composition, feature hooks | Re-implementing atoms; business authority in leaf UI |
| **Shared UI** | Atoms/primitives + styling integration | Domain screens, fetching, secrets |
| **App / host / routes** | Routing, layouts, wiring features | Domain rules |

**Styling:** chosen per project (e.g. Tailwind). The shared UI module consumes it; features consume shared UI — not a second ad-hoc design system per feature.

## Stack (product-owned)

The harness does **not** lock a meta-framework, styling library, or design kit. Document the real stack in the product `AGENTS.md`.

| Layer | Harness rule | Product decides |
|-------|--------------|-----------------|
| Framework | Feature-friendly SPA/meta-framework OK | Exact framework + version |
| UI | React + TypeScript common | Exact libs |
| Styling | Wire **once** into shared UI | Tailwind / CSS Modules / … |
| Atoms | Live in shared UI module | Primitive set / design kit |
| Validation | Shape at boundaries (e.g. Zod) | Schema lib |
| i18n | Optional | Library + locales |

## Principles

1. **UI must not contain business logic** — render, capture input, delegate to server/domain modules.
2. **Server-first when the stack supports it** — mark client islands only for hooks, browser APIs, or leaf interactivity.
3. **Features by domain** — not a flat mega-`components/` of unrelated domains.
4. **Atoms only in shared UI** — no privileged data clients or secrets there.
5. **Actor / tenant / auth** (when applicable) — resolved on the server; never trust client-supplied tenant ids as authority.

## Client boundary

```txt
Server (default, when applicable)
  → small Client islands (motion, forms, widgets)
```

- Smallest file possible for client-only markers.
- Serializable props server → client.
- Do not duplicate the same fetch on server and client.

## Mobile (same modular pattern)

| Piece | Role |
|-------|------|
| **features/\<domain\>** | Screens and domain composition |
| **Shared UI** | Atoms (`Button`, `Input`, …) |
| **Styling / UI kit** | Project choice — imported once in shared UI |
| **App shell** | Navigation + providers; orchestrates features |

Rules mirror web: atoms have no business authority; features import shared UI; no forked primitive skins per feature.

## Related

- `./frontend-quality.md`
- `./ui-rules.md`
- `./repo-structure.md`
- `docs/profiles/modular-architecture.md`
