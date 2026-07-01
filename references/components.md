# Components

Copy-paste markup for the building blocks. Live demos of all of these are in
`examples/marp_sample.md`. Charts use inline SVG; component colors come from the
theme CSS variables (`--accent`, `--green`, `--red`, `--yellow`).

## Metric card (gradient top border)

```html
<div style="position:relative; overflow:hidden; background:var(--card); border:1px solid var(--border); border-radius:12px; padding:20px;">
  <div style="position:absolute; top:0; left:0; right:0; height:2px; background:linear-gradient(90deg, var(--accent), transparent);"></div>
  <!-- icon + label + big number + trend arrow -->
</div>
```

## Progress bar

Track + gradient fill. Width sets the value.

```html
<div style="display:flex; justify-content:space-between; font-size:0.75em; margin-bottom:4px;">
  <span>Label</span><span style="color:#888;">75%</span>
</div>
<div style="background:#f0ebe5; border-radius:6px; height:10px; overflow:hidden;">
  <div style="background:linear-gradient(90deg,#e89b3e,#f5b86b); width:75%; height:100%; border-radius:6px;"></div>
</div>
```

## Donut chart (SVG)

Math: `circ = 2*pi*r`. Each segment is a separate `<circle>` with
`stroke-dasharray="<len> <circ>"` and a negative `stroke-dashoffset` accumulating
from previous segments. Always `transform="rotate(-90 cx cy)"`.

```html
<svg width="180" height="180" viewBox="0 0 180 180">
  <!-- r=70 → circ ≈ 440. Segment A 60% → len 264, offset 0 -->
  <circle cx="90" cy="90" r="70" fill="none" stroke="#c89058" stroke-width="32"
          stroke-dasharray="264 440" stroke-dashoffset="0" transform="rotate(-90 90 90)"/>
  <!-- Segment B 25% → len 110, offset -264 -->
  <circle cx="90" cy="90" r="70" fill="none" stroke="#2c2c2c" stroke-width="32"
          stroke-dasharray="110 440" stroke-dashoffset="-264" transform="rotate(-90 90 90)"/>
</svg>
```

## Gauge / half-circle meter

SVG path arc for the background + a colored value arc + a needle line + a pivot
circle. `stroke-linecap="round"`. Good for 0–100 scores.

## Sparkline (inline mini)

```html
<svg width="50" height="16"><polyline points="0,14 8,12 16,10 24,8 50,2" fill="none" stroke="#22c55e" stroke-width="1.2"/></svg>
```

## Stacked / vertical bar chart

Stacked: flex div with colored `width:N%` segments, `border-radius`, `overflow:hidden`.
Vertical: `display:flex; align-items:flex-end;` with gradient bars
`background:linear-gradient(180deg, var(--accent), #cc5515); border-radius:3px 3px 0 0;`.

## Radar / spider

SVG polygon for the hexagonal grid + a data shape with `fill-opacity:0.1` and a
stroke outline.

## Status dots

```html
<svg width="8" height="8" viewBox="0 0 8 8"><circle cx="4" cy="4" r="4" fill="#22c55e"/></svg>
```
green `#22c55e` = active, yellow `#f5a623` = learning, red `#ef4444` = paused.

## Verdict tags

```html
<span class="tag" style="background:#22c55e12; color:var(--green); border:1px solid #22c55e22;">Scale</span>
```
Swap colors for red (kill) / yellow (review).

## Comparison columns

```html
<div style="display:flex; gap:24px;">
  <div style="flex:1;">…column A…</div>
  <div style="width:1px; background:#e8e0d8;"></div>
  <div style="flex:1;">…column B…</div>
</div>
```

## Interactive elements

- Collapsible: `<details><summary>Title</summary><p>Content</p></details>`
- Tooltip: `<abbr title="Full text">TERM</abbr>`
- Slider: `<input type="range" style="accent-color:var(--accent);" />`
- Checkbox: `<input type="checkbox" checked style="accent-color:var(--accent);" />`
- Progress: `<progress value="76" max="100" style="accent-color:var(--accent);"></progress>`

## Layout components

- **Before/after split** — two flex panels, `border-top` red vs green
- **Terminal mockup** — traffic-light dots + monospace body
- **Browser mockup** — dots + URL bar div
- **Chat bubbles** — user (left) + agent (right, accent-tinted)
- **Flowchart** — boxes + SVG arrow connectors
- **Timeline** — vertical `border-left` + dot circles
- **Card row** — `display:flex; gap:14px;` with `flex:1` children

## SVG icons

Wrap in `<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="var(--accent)" stroke-width="1.5">`.
Sizes: inline=16, cards=44, features=32.

Common paths (append inside the `<svg>`):
- **Check** (green): `path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"` + `polyline points="22 4 12 14.01 9 11.01"`
- **Arrow up** (green): `polyline points="18 15 12 9 6 15"`
- **Arrow down** (red): `polyline points="18 9 12 15 6 9"`
- **Heart**: `path d="M12 21C12 21 4 15 4 8.5C4 5.42 6.42 3 9.5 3C11.24 3 12 4 12 4S12.76 3 14.5 3C17.58 3 20 5.42 20 8.5C20 15 12 21 12 21Z"`
- **Lightning**: `path d="M13 2L3 14h9l-1 8 10-12h-9l1-8z"`
- **Clock**: `circle cx="12" cy="12" r="10"` + `polyline points="12 6 12 12 16 14"`

## Animations (HTML export only)

- `float`: translateY(0) → -8px and back
- `glow`: box-shadow pulse with accent color
- `blink`: border-color toggle for cursors
Stagger with delay: `animation: float 4s ease-in-out 0.5s infinite;`
