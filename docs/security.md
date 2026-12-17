# Security baseline

Vendor-neutral principles for BME repos. Product repos document concrete auth stacks (RLS, identity providers, Edge secrets vaults, etc.).

## Principles

1. **Least privilege** — clients get only what they need for their role; privileged credentials stay on the server after explicit checks.
2. **Never trust the client** for actor / tenant / org identity as authority — resolve server-side.
3. **Secrets** — never in public env prefixes, never in client bundles, never committed.
4. **Webhooks** — verify signatures (or shared secrets) at the first hop; bind identity to verified channel keys, not body fields alone.
5. **Defense in depth** — application checks plus data-layer authorization when the product is multi-tenant; either alone is insufficient.

## Threat model (baseline)

| Threat | Mitigation |
|--------|------------|
| Stolen public/anon credential | Data-layer authorization; no privileged RPCs for untrusted clients |
| IDOR / cross-tenant | Server-resolved identity; never treat client-supplied tenant ids as authority |
| Webhook spoofing | Signature verification; shared secrets for internal forwards |
| Secret leak | Env examples without live values; rotate on exposure |

## Checklist for new surfaces

- [ ] Authn method documented
- [ ] Authz / tenancy documented (when applicable)
- [ ] Input validated (Zod or equivalent)
- [ ] No privileged credentials in the client
- [ ] Idempotency for money / irreversible side-effect writes
- [ ] Logs without secrets or unnecessary PII dumps

## Related

- `./api-conventions.md`
- `./observability.md`
- `./backend-architecture.md`
