# API conventions

## Scope

HTTP handlers and any ingress that exposes APIs or receives webhooks. Product repos document which runtime owns which surface (BFF vs Edge vs worker).

## Ownership (generic)

- **One clear owner per surface** — do not expose the same write path from two public entrypoints without a shared domain module.
- **Thin handlers** — validate → call domain → return DTO (`./backend-architecture.md`).
- Document authn for each surface in product docs.

## Naming and structure

- REST-ish JSON for internal APIs: plural nouns; `/api/v1/...` when versioned externally.
- Provider webhooks use a dedicated verified ingress (not an unauthenticated public app route) — see product boundary docs.

## Request / response

- Validate all input with **Zod** at the boundary; return structured errors `{ code, message, details? }`.
- Use **ISO 8601** strings for timestamps in JSON.

## Idempotency

- Mutating endpoints that can be retried accept `Idempotency-Key` where applicable (especially payment-related creates).
- Webhook handlers remain idempotent by natural keys (provider event / payment ids, etc.).

## Authentication

- Browser APIs: session or signed cookies; never accept privileged server credentials from clients.
- Webhooks: provider-specific signatures (`./security.md`).

## Pagination

- Cursor-based preferred for large lists; offset acceptable for small tables in early phases.

## Versioning

- Introduce `/v1` when external partners depend on the API; internal-only handlers may stay unversioned until then.

## Related

- `./backend-architecture.md`
- `./security.md`
