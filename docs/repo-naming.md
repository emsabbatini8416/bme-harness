# Repository naming (BME)

Canonical names for new repos. Product `AGENTS.md` may explain the slug; the **repo name** follows this scheme.

## Patterns

| Pattern | Use | Examples |
|---------|-----|----------|
| **`bme-svc-<name>`** | Services / APIs / backends | `bme-svc-billing`, `bme-svc-notifications` |
| **`bme-consumer-<name>`** | Consumer | `bme-consumer-payments` |
| **`bme-producer-<name>`** | Producer | `bme-producer-webhooks` |
| **`bme-worker-<name>`** | Worker | `bme-worker-jobs` |
| **`bme-harness`** | This orchestrator | — |
| Product / multi-app platforms | Agreed product name | `vendemas-platform`, `bme-web` |

When a project uses an **EDA profile**, repos still use these names (`svc` / `consumer` / `producer` / `worker`) — **do not** invent prefixes like `bme-eda-…`.

## Rules

1. **Lowercase**, kebab-case, ASCII.
2. **One role per repo name** — don’t stack (e.g. no `bme-svc-consumer-…`); pick the primary identity.
3. Prefer **`bme-svc-…`** for domain services that expose APIs / own a bounded context.
4. Prefer **`bme-consumer-…` / `bme-producer-…` / `bme-worker-…`** when that runtime role is the main job.
5. Document the chosen name + role in product `AGENTS.md` and, if applicable, `docs/bme-harness.md` (`architecture_profile`).

## Scaffold

`scaffold-repo` should ask for the slug and validate it against this doc (warn if it doesn’t match the patterns above, unless the user explicitly wants a product-platform name).

## Related

- `docs/getting-started.md`
- `./repo-structure.md`
- `docs/profiles/README.md`
