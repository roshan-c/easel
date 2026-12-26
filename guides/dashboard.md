# Dashboards & product UI: decision-first workspaces, zero bloat

Use this alongside `craft` for `1440x900` workspaces, consoles, and tools.

## 1. Design around the decision, not a template
Name the single decision this screen drives and give it the largest region:
- A live **master–detail workspace** (list/queue on one side, live inspector on the other),
- A **dominant live instrument** with compact controls, or
- A **focused exception queue** with direct inline actions.

Never default to "sidebar + 4 KPI cards + area chart + table." Skip the sidebar if a `52px` top bar with 3–4 tabs is cleaner.

## 2. Calm, plain operational surfaces
- **No paragraphs, welcome lines, or helper text.** Labels are 1–3 words; alerts state the exact fault and value in one line.
- **Badges for exceptions only**: Highlight only urgent/fault states (`Overdue`, `Blocked`, `Degraded`). Routine states (`Active`, `Settled`, `Queued`) stay quiet plain text—no coloured left borders and no `●` dot on every row.
- **No redundant chrome**: Never repeat KPI figures as sidebar badges, never repeat the year on every row, and never show two competing primary buttons. Fill `1440x900` cleanly without 120px empty voids.

## 3. Tables & charts
- **CSS Grid tables**: Size columns to content with explicit `column-gap`, symmetric vertical `padding` (never fixed `height`), full-width clickable rows with quiet trailing chevrons (`›`) when navigable, left-aligned text, right-aligned `tabular-nums`.
- **Precision SVG charts**: Compute all coordinates from one dataset in `script`. Equal round tick intervals, HTML-positioned axis labels (`translateY(-50%)` on the gridline), zero gridlines crossing labels, and callouts within `12px` of their point.
