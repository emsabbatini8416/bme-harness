# UI rules

Implementation standards for pages, layouts, and components. Mandatory for BME frontends unless a product `AGENTS.md` documents a justified exception.

Related: `./frontend-architecture.md` · `./frontend-quality.md`

## Core principle

SEO, performance, accessibility, and responsiveness come first. Visual polish is required, but never at the expense of crawlability, speed, or inclusive UX.

## Page structure

### Semantic HTML

| Element | Use |
|---------|-----|
| `<header>` | Site / app chrome header |
| `<main>` | Primary content — exactly one per page |
| `<footer>` | Site footer |
| `<section>` | Logical blocks with headings |
| `<nav>` | Navigation; `aria-label` when multiple |
| `<article>` | Self-contained content |
| `<aside>` | Supplementary content |

Do not build pages from unlabeled motion/div trees without semantic wrappers.

### Heading hierarchy

- One `<h1>` per page.
- Sections: `<h2>`, subsections: `<h3>`. Never skip levels.

## Server vs client

### Default: server-rendered when the stack supports it

- No client-only marker.
- Safe for SEO-critical content.

### When to use a client island

Only if the component needs hooks/browser APIs, non-form event handlers, animation libraries, or leaf interactive primitives without a server wrapper.

### Client boundary rules

1. Smallest file possible for the client marker.
2. Do not mark entire pages client-only unless unavoidable.
3. Serializable props only server → client.
4. Never fetch the same data on server and client.

### Framework preferences (when using a meta-framework such as Next.js)

| Prefer | Avoid |
|--------|-------|
| Server Components / SSR by default | Unnecessary client-only pages |
| Route-level metadata APIs | Client-only `document.title` for indexable pages |
| Framework image + font helpers | Unsized raw images / blocking external font CSS |
| Route-level server fetching | `useEffect` fetch on mount for primary data |
| Dynamic import for heavy widgets | Heavy libs in shared layouts |

## Images

- Every content image has non-empty `alt`.
- Decorative: `alt=""` (+ `aria-hidden` if needed).
- Use `sizes` and reserve space to protect CLS.

## Links

- Framework `Link` for internal routes (locale-aware when i18n).
- External `target="_blank"` → `rel="noopener noreferrer"`.
- Descriptive link text — avoid "click here".

## Performance notes

- Lazy-load below-fold media.
- Split server wrapper + small client child for animations.
- Prefer CSS utilities over heavy effect libraries for one-offs.

## Product overrides

Brand tokens, dark/light defaults, and marketing skeletons live in the **product** repo (`visual-guidelines`, section maps). This file stays generic.
