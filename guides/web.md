# Web & marketing pages: visual authority, real imagery, zero templates

Use this alongside `craft` for `1440px` desktop pages (`height: "auto"` or `900` for a hero study).

## 1. Frame & navigation
- Align sections to consistent rails (`1160–1220px` content width). Full-bleed visuals or tonal bands can bleed edge-to-edge.
- **Top nav**: `64–72px` tall, brand mark, 3–4 real site destinations (never spec names like `Frame` or `Lead time`), and an optional quiet action. Keep one consistent CTA label and style everywhere, and avoid two competing primary buttons above the fold. Keep `56–64px` clear above the nav brand (match the side rails) and `≥ 40px` above and below footer text.
- **No stretched columns**: Never pin content to the top and bottom of a tall column just to match an image height—if a gap over `160px` has no purpose, group the content or tighten/enlarge the visual.

## 2. Above-the-fold hero (`900px`)
- **One literal headline (≤ 8 words)**: `52–76px` (or full-width display lockup when type is the visual signature; if a product name breaks over two lines, the second line is at least 40% of the first). No slogans, no eyebrows, no badge pills. When a full-width headline is split into spans, equalize visible inter-word gaps and keep outer glyphs on the margins.
- **Minimal copy**: At most one short factual line (`≤ 12` words)—or none if the headline and visual already say it. Place price directly beside or above the order/buy CTA.
- **The visual IS the hero**: Give 55–65% of the viewport to one unmistakable visual (a real product photograph via `<img src="...">` with fixed dimensions, a cropped high-craft product frame, or a crisp diagram with ≥ 12px type). For type layered behind a subject, prepare a clean transparent PNG cutout locally (e.g. Python/PIL), verify its edges at 2x, and keep every letter readable. Balance hero top/bottom padding with side margins and keep the primary CTA above `y = 900`. Balance space above a product cutout and below its foot (within ~20%) so the headline and object do not stack tight.

## 3. Show, don't narrate
- Build **2–3 visually distinct sections**—never a repetitive "heading + 2-sentence paragraph + widget" template or uniform 3-card grids. Never repeat the same product photo in a new band just to fill length; if you don't have a distinct subject, cut the band.
- **Delete section paragraphs**: A literal heading (`3–6` words) plus a self-explanatory visual beats a paragraph every time. Match detail plates to one consistent backdrop and lighting (use true close-up shots rather than over-zooming one low-res source), showing each named part whole and centred with deliberate grid proportions.
- Vary rhythm across sections (full-bleed visual stage → tight typographic split → dark contrast specimen → 1-line footer), and state each fact once across nav, body, and footer.
- **True diagrams**: Draw dimensioned diagrams as flat elevations or sections, never traced from a perspective photo, and check every dimension against the drawing. Use heavier lines for the object than for its dimension lines, and keep labels clear of both. Include one only if it shows something a photo cannot, and don't repeat its figures in a spec list.
