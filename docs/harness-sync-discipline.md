# Harness ↔ product docs discipline

**bme-harness** is internal BME tooling. Product repos **do not** copy its docs tree. Engineers keep a local checkout (typically sibling `../bme-harness`) and agents **read from that path**.

## Authority split

| Layer | Where | May say |
|-------|--------|---------|
| **Harness** | Local checkout e.g. `../bme-harness/docs/` | How to structure (modular, SOLID, FE/BE baselines) |
| **Product** | Repo `AGENTS.md` + `docs/*` | Stack, domain, brand, runtime splits, exceptions |
| **Pointer** | Product `docs/bme-harness.md` | `harness_path`, `architecture_profile` |

**Stack docs live in the product; the harness stays modular.** Do not put vendor matrices (e.g. specific BFF vs Edge hosts), data-product RLS recipes, or AI outbox/channel runtimes in harness as defaults.

## Hard rules

1. **Never** maintain a full `docs/harness/` mirror of the tooling repo inside the product.
2. **Never** duplicate harness standards as a second full product doc that can drift.
3. Product exceptions → explicit note in product docs / `AGENTS.md`. Layout deviations → ADR from `templates/product/docs/layout-exception.md.template`.
4. Cross-cutting **modular** changes → edit **bme-harness**; product PRs only update pointers/`AGENTS` if needed.
5. Agents load modular standards from **`harness_path`** in `docs/bme-harness.md` (default `../bme-harness`); load stack/domain from product `docs/`.
6. Follow `./agent-contract.md`: closed product interview at scaffold; no day-to-day structure renegotiation.

## Related

- Skill: `.cursor/skills/sync-standards` (link / verify pointer — not bulk copy)
- `./context-contract.md`
- `./agent-contract.md`
