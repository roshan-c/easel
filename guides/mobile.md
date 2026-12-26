# Mobile app screens: tactile iOS craft without clutter

Use this alongside `craft` for `390x844` iPhone screens (`overflow: hidden` unless explicitly designing a long scroll).

## 1. Safe areas & paste-ready Status Bar (`data-component="StatusBar"`)
- Margins: `20px` standard (`16px` for dense lists). Top safe area: `54px`. Bottom safe area: `34px` home indicator alone, or `82px` with a tab bar.
- Wrap main content in `flex: 1; overflow: hidden` so bottom chrome sits flush at `y = 844`.

```html
<div data-component="StatusBar" data-name="Status Bar" style="height:54px;padding:14px 24px 0 28px;display:flex;align-items:center;justify-content:space-between;flex-shrink:0;color:var(--ink)">
  <span style="font-size:15px;font-weight:600;letter-spacing:-0.02em;font-variant-numeric:tabular-nums">9:41</span>
  <div style="display:flex;align-items:center;gap:6px">
    <svg width="17" height="12" viewBox="0 0 17 12" fill="currentColor">
      <rect x="0" y="7.5" width="3" height="4.5" rx="1"/>
      <rect x="4.5" y="5" width="3" height="7" rx="1"/>
      <rect x="9" y="2.5" width="3" height="9.5" rx="1"/>
      <rect x="13.5" y="0" width="3" height="12" rx="1"/>
    </svg>
    <svg width="16" height="12" viewBox="0 0 16 12" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round">
      <path d="M1.5 4.2C5.2 0.8 10.8 0.8 14.5 4.2"/>
      <path d="M4.2 7.1C6.4 5.1 9.6 5.1 11.8 7.1"/>
      <circle cx="8" cy="10.2" r="1.2" fill="currentColor" stroke="none"/>
    </svg>
    <svg width="25" height="12" viewBox="0 0 25 12" fill="none">
      <rect x="0.75" y="0.75" width="20.5" height="10.5" rx="2.75" stroke="currentColor" stroke-width="1.2" opacity="0.45"/>
      <rect x="2.5" y="2.5" width="17" height="7" rx="1.5" fill="currentColor"/>
      <path d="M23 4.2V7.8C23.8 7.5 24.3 6.8 24.3 6C24.3 5.2 23.8 4.5 23 4.2Z" fill="currentColor" opacity="0.45"/>
    </svg>
  </div>
</div>
```

## 2. Touch targets & quiet iOS navigation
- Minimum targets: `44x44px` icon buttons, `≥ 36px` tall segmented controls, `48px` primary buttons and interactive rows.
- Use the lightest navigation that fits: clean top title + `44x44px` buttons for focused apps; a tab bar (`82px` total) only for 3–5 peer destinations.
- Place the centered home indicator (`134x5px`, `border-radius: 999px`, `opacity: 0.24`) `8px` from the bottom.

## 3. Showcase screens vs everyday lists
- **Image-led & detail screens**: Give real photography (`<img src="...">` with fixed `width`/`height` and `object-fit: cover`) generous space above a clean sheet or open ground. Put the price/total directly beside or above the primary button. Keep at most 3 visual groups and never invent footer strips to fill `844px`.
- **Everyday queues & lists**: Stay calm and plain on an open surface—title, primary action, and full-width clickable rows with trailing chevrons (`›`). Cut welcome lines, summary stat tiles, filter pills, coloured left stripes, and routine status badges (keep a badge only for genuine exceptions).
- **No duplicates**: Never repeat a hero item as row 1, never repeat a day heading's date on every row beneath it, and never put two controls for the same action on an empty screen.
