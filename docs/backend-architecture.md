# Backend architecture (modular profile)

## Purpose

How BME backends are structured: **modular by domain**, **TypeScript always**, thin HTTP, integrations behind ports.

Hosting, data stores, and runtime split (BFF vs verified ingress vs workers) are **product choices**. The harness locks **shape + language**, not vendors.

## Non-negotiables

| Rule | Detail |
|------|--------|
| **TypeScript always** | All backend code is TypeScript (apps BFF, domain packages, workers). Prefer TS for edge/runtime workers when supported. No new plain `.js` backend modules. |
| **Modular by domain** | Use-cases and persistence ports live in domain modules — not giant `routes.ts` / god services. |
| **Thin ingress** | HTTP handlers: validate (Zod) → call domain → DTO. No inline SQL or business forks in the handler. |
| **SOLID / DI** | Domain depends on ports; adapters (db, providers) at the edges. |

## Layout (reference)

```txt
apps/*/app/api/…          # thin handlers only (orchestration)
packages/<domain>/        # or server/<domain>/ — use-cases, ports
packages/db/              # repositories implementing ports (optional split)
packages/integrations/    # provider adapters
packages/shared/          # Zod contracts / DTOs
```

Same idea inside a single app: `features/<domain>/server` + shared contracts — still TypeScript + modular.

## Layering

```txt
HTTP ingress (BFF, worker, verified ingress)
  → verify auth / signature
  → resolve actor / tenant (when applicable)
  → validate input (Zod, contracts module)
  → domain module (use-case)
  → adapters (db, providers)
```

**AI path (when present):** ingress → tools → orchestrator — model never queries DB directly. Side effects go through allowlisted tools with schemas.

## Related

- `docs/profiles/modular-architecture.md`
- `./api-conventions.md`
- `./coding-standards.md`
- `./solid-principles.md`
- `./security.md`
