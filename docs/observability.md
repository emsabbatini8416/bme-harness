# Observability baseline

Vendor-neutral practices so production is debuggable without shipping secrets or drowning in noise. Product repos own domain-specific events (payments, agent turns, drains, etc.).

## Goals

Enough signal to debug production without leaking credentials or PII.

## Practices

1. **Correlation ids** — request ids and durable domain ids on logs for critical paths.
2. **Structured events** for long-running or multi-step work when those domains exist (`start` + terminal `end` / `error`).
3. **No secrets in logs** — redact tokens; avoid dumping raw webhook bodies with PII when possible.
4. **Health endpoints** — liveness without leaking config.
5. **Alerts** — prefer failure rates on critical ingress and processors over vanity metrics.

## Related

- `./security.md`
- `./backend-architecture.md`
