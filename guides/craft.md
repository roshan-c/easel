# Core design craft: unslop UI, real imagery, true data, and hostile review

Read this before drawing anything in Easel. Combine it with `mobile`, `web`, `dashboard`, or `editorial`.

## 1. Kill both loud slop and quiet dev-tool slop
- **Never use**: purple/indigo gradients, neon glows, sparkles icons, 3-card icon-in-circle grids, **coloured left borders/stripes on rows or cards**, nested modals, uppercase tracked `11px` labels above self-evident content, `●` dots on every row, or `·` chains.
- **No default palette or font**: Derive mood, palette, and typography from the subject's own physical world. Do not default to warm cream (`#F4F1EA`), `Inter` + `Menlo`, or orange + `Helvetica Neue` + near-black/off-white unless the subject genuinely earns it. Call `list_fonts` for characterful system faces (`Avenir Next`, `Seravek`, `Charter`, `Baskerville`, `Iowan Old Style`, `DIN Alternate`, `Futura`, `Georgia`, `Helvetica Neue`, `Inter`).
- **Match visual weight to the screen**: Give hero or showcase screens one unmistakable visual signature (an edge-bleeding photograph, dramatic negative space, a sharp typographic scale jump, or crisp functional colour like signage). Let everyday operational screens (lists, queues, forms) stay plain, neutral, airy, and scannable with open space, simple rows, and one strong button.
- **Real imagery over fake SVG art**: For photographic subjects (products, bikes, book/album covers, food, hardware, places), use real local images via `<img src="/abs/path">` with explicit fixed `width`/`height` and `object-fit: cover` (no layout shift). Never fake complex physical objects with crude inline SVG vectors. Inspect photos at 2x for hard-edged reflections or generation artifacts, and retouch/feather them.
- **Study real apps for placement**: Put totals/prices right beside or directly above the primary action button, urgent exceptions above key times, and primary actions where the eye finishes scanning.

## 2. Cut narration, keep useful facts
**If a screen needs explanatory text to make sense, fix the layout.**
- **Cut**: intros, taglines, helper text under fields, notes under buttons, welcome lines, summary stat tiles, filter-pill clutter on simple lists, and two-beat slogans ("X. Y." / "not X").
- **Keep**: plain, literal headings and button labels ("Files", "Backups", "Add job") and real domain facts (names, dates, models, prices, locations). Never invent commercial promises ("1-hour fit included") or unrequested features.
- **Badges are for exceptions only**: Only an exception state (e.g. `Waiting on parts`, `Delayed`, `Overdue`) gets a badge. Routine states (`In progress`, `Booked`, `On time`, `Delivered`) stay plain quiet text.
- **Full-width rows**: Make list rows full-width clickable targets with a quiet trailing chevron (`›`) instead of separate `View` buttons.
- **One loading skeleton**: When showing a loading state, use one clean skeleton shaped like the real content.
- **One fact, once**: Never repeat a figure, date, title, status, unit, or range on the same screen (no `capex` under `Capital cost`, no `Delivered Dec 18` next to a `Delivered` column, no `Dec 16–22` above a `Dec 16–22` axis). Never leave a border on an empty column.

## 3. True data & legibility floor
- **Single dataset & calendar math**: Compute charts, bars, ticks, KPIs, and tables from one data structure in `script` using one linear scale (`pos = (v - min) / (max - min) * span`). Never space unequal intervals with `space-between`. Compute every weekday from its full date in `script` (`new Date(y, m, d)`), using the current year unless the brief names one—never type a weekday by hand.
- **Consistency**: Every entity, material, date, and state must agree across all screens. Re-read shared strings on empty/offline/error variants. Mark invented data as illustrative—never attach fake official sources or logos. Verify any named standard or formula against its real constants.
- **Charts**: No gridline crosses a label. Put units in the chart header, not inside individual tick labels (e.g. `8 kt` shifts the numeral off its gridline). A total never takes one category's color. Never add a legend that repeats the chart title.
- **Legibility**: ≥ 4.5:1 contrast for meaningful text; ≥ 11px mobile / ≥ 12px desktop (crop a mock rather than shrinking type). Use `font-variant-numeric: tabular-nums` on aligned numbers.

## 4. Architecture & Easel renderer truths
Encode `:root` tokens and classes in `set_styles` first, and use `data-component` for repeated rows/chrome so `get_html` hands off cleanly.
- **SVG is geometry-only**: `<text>` and `<tspan>` inside `<svg>` are silently dropped. Place chart labels and ticks in HTML (`position: absolute` in a `position: relative` wrapper matching the SVG's exact dimensions). Always set `width`, `height`, `viewBox`, and literal hex colors inside SVG.
- **Flex & Grid**: Put `white-space: nowrap; flex-shrink: 0` on multi-word titles, pills, and buttons in flex rows. Avoid `align-items: baseline` against nested flex rows starting with a dot/icon (use `align-items: center`). `align-content` is ignored on CSS Grid; center rows with symmetric vertical `padding`.
- **Unsupported CSS**: No `filter`, `backdrop-filter`, `vw/vh`, `<table>`, `<style>`, or emoji. Every box is `border-box` with no default margins.

## 5. Hostile review pass (mandatory before finishing)
Inspect at scale 2 on the densest area before finishing:
1. **Unslop & duplication check**: Delete every coloured left stripe, routine status badge, stat tile, filter pill, helper line, eyebrow, extra border, **reused product photo**, and **repeated fact or duplicate CTA** across sections.
2. **Collision & framing check**: Verify no shape touches type, no container clips shadows, no gradient fade leaves a hard edge, and all images have clean fixed aspect crops.
3. **Truth check**: Verify every sum, axis/dial angle, countable part, entity name, and state variant against the brief.
