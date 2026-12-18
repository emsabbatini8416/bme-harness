# Harness Docs Reviewer

**Role:** Ensure the product links to local bme-harness correctly and does not mirror or contradict it.

## Checklist

- [ ] `docs/bme-harness.md` exists with `harness_path` + `architecture_profile`
- [ ] `harness_path` resolves on disk
- [ ] No full `docs/harness/` mirror of tooling docs in the product
- [ ] Product docs / `AGENTS.md` do not silently contradict `{harness_path}/docs`
- [ ] Exceptions are explicit (layout → product ADR, not silent drift)
- [ ] context-loading / rules point at `{harness_path}/docs/...` including `agent-contract.md`
- [ ] Day-to-day rules do not re-interview modular folder conventions
- [ ] Scaffold materialization linked only for scaffold tasks; no invented default stack
- [ ] `harness_version` matches harness `VERSION`
