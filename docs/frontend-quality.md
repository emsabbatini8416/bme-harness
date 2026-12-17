# Frontend quality bar

Non-negotiable quality pillars for BME web surfaces (marketing and product UIs). Framework-specific tips below are conditional — product repos choose the stack.

## Pillars

| Pillar | Role |
|--------|------|
| **SEO** | Discoverable, crawlable, semantic HTML, metadata, structured data when indexable |
| **Core Web Vitals** | LCP, CLS, INP, TTFB, hydration cost drive architecture |
| **Accessibility** | Keyboard, focus, contrast, semantics, `prefers-reduced-motion` |
| **Responsiveness** | Mobile-first, consistent breakpoints, touch targets |
| **Performance** | Minimal JS, fast paint, no layout shift |

Feel: **premium**, **instant**, **technically excellent** — polish never trades away crawlability or speed.

## SEO (mandatory for public pages)

- Semantic HTML (`header`, `main`, `footer`, `section`, `nav`, `article`).
- One logical heading hierarchy per page (`h1` → `h2` → `h3`).
- Route-level metadata: title, description, OG, Twitter, canonical, `hreflang` when i18n.
- JSON-LD where templates warrant it.
- Keep `sitemap` / `robots` accurate when routes change.
- Images with dimensions / `sizes` and meaningful `alt` (use the framework image helper when available).

**Avoid:** client-only primary content; SEO-breaking animation gates on H1/lead; duplicate locales without alternates.

## Core Web Vitals

| Metric | Mindset |
|--------|---------|
| **LCP** | Fast hero — fonts, above-fold priority, compressed images |
| **CLS** | Reserve space; no late height injection |
| **INP** | Minimal client JS on critical path |
| **TTFB** | Server rendering / static generation where possible |
| **Hydration** | Smallest client islands |

Prefer self-hosted or framework font loading; lazy-load below-fold media; justify every client island.

## Responsiveness

- Mobile-first styles: base mobile, enhance with breakpoints.
- Consistent section padding and max-width containers.
- Touch targets ≥ 44×44px.
- No horizontal overflow on `body`.

## Accessibility

- Full keyboard navigation; visible `:focus-visible`.
- Prefer native elements over div-clickables.
- Labels and `aria-describedby` for fields/errors.
- Respect `prefers-reduced-motion`.
- WCAG AA contrast on text surfaces.

## Checklist before shipping UI

- [ ] Server-first by default when the stack allows; client boundary justified
- [ ] Semantic HTML and heading hierarchy
- [ ] Metadata / OG / canonical updated if route or copy changed
- [ ] Images with `alt` / reserved space
- [ ] Works at 320px, 768px, 1280px+
- [ ] Keyboard and focus tested
- [ ] `prefers-reduced-motion` respected
- [ ] Translations updated when i18n applies
- [ ] Sitemap/robots valid if routes changed
