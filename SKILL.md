---
name: pi-marp-slides
description: Create beautiful MARP presentation decks (Markdown → HTML/PDF/PPTX) with SVG charts, interactive elements, dashboard components, animations, dark/light themes. Use when the user wants to make slides, a presentation, a deck, a slide deck, or asks to present/pitch a topic. Triggers on 'presentation', 'slides', 'deck', 'marp', 'презентация', 'слайды'.
license: MIT
compatibility: Requires bun or npm for one-time setup (~250MB for Chromium). Renders work offline after install.
metadata:
  author: adapted from robonuggets/marp-slides
  upstream: https://github.com/robonuggets/marp-slides
  version: "2.0"
---

# pi-marp-slides

Turn any topic into a polished slide deck. A single Markdown file with embedded
CSS + inline SVG, exported to HTML / PDF / PPTX via the bundled marp-cli toolchain.

Adapted from [`robonuggets/marp-slides`](https://github.com/robonuggets/marp-slides) v2
for the [pi](https://github.com/mariozechner/pi-coding-agent) agent.

## Setup (one-time)

```bash
cd /path/to/pi-marp-slides && ./scripts/install.sh
```

This installs `marp-cli` locally and downloads a bundled Chromium so PDF/PPTX
export works **offline** (no first-run download, no network needed afterwards).
Requires `bun` or `npm` + ~250 MB disk.

## Rendering

Always render through the bundled wrapper — it points marp at the bundled
Chromium, so PDF/PPTX just work:

```bash
./scripts/marp slides.md --html --allow-local-files -o slides.html
./scripts/marp slides.md --pdf  --allow-local-files -o slides.pdf
./scripts/marp slides.md --pptx --allow-local-files -o slides.pptx
```

`--pptx-editable` needs LibreOffice. Animations and `<details>` survive only in
HTML export. Always pass `--allow-local-files` so relative image paths resolve.

## Workflow

1. **Read 2–3 reference decks** from `examples/` matching the requested style —
   they ARE the quality bar. Do NOT generate before reading them. See the
   category table below.
2. **Clarify** audience, tone, length, dark vs light theme, and any data/visuals —
   ask only what's unclear.
3. **Plan** the slide list out loud (one idea per slide), then generate the `.md`.
4. **Render** to the requested format(s) via `./scripts/marp`.
5. **Report** output paths and offer iteration.

## CRITICAL: inline-HTML markdown gotcha

When writing inline HTML blocks (`<div>`, `<svg>`) inside a slide, **do not leave
blank lines between nested elements within one HTML block**. Marpit treats a blank
line + indented content as an indented code block, so HTML renders as visible
escaped text (`&lt;div&gt;…`) instead of live markup. Keep child elements of one
HTML block on consecutive lines. Full details: [references/markdown-gotchas.md](references/markdown-gotchas.md).

## Example decks (read before generating)

`examples/` holds 22 curated decks — the quality bar. Read 2–3 matching the topic:

| Category | Examples |
|---|---|
| Animals / breed comparison | `examples/marp_dog-breed.md` ← closest to lifestyle/nature |
| Data / dashboard | `examples/marp_facebook-ads.md`, `examples/marp_fitness.md`, `examples/marp_comparison.md` |
| Lifestyle / editorial | `examples/marp_coffee.md`, `examples/marp_wine-tasting.md`, `examples/marp_cocktail.md` |
| Guide / how-to | `examples/marp_garden.md`, `examples/marp_houseplant.md`, `examples/marp_home-gym.md` |
| Fun / creative | `examples/marp_kids-party.md`, `examples/marp_board-game.md`, `examples/marp_film-director.md` |
| Showcase / hero | `examples/marp_hero.md`, `examples/marp_apartment.md`, `examples/marp_wardrobe.md` |
| Reference / sampler | `examples/marp_sample.md` (every component demoed) |

## Core rules

- Slides separated by `---`. YAML frontmatter controls theme/pagination/styles.
- Default 16:9 (1280×720). One idea per slide; overflow clips silently.
- Max ~6 rows per list slide. Charts over raw numbers; mix visual types.
- Relative paths only for images (`./img.png`), never absolute.

## Themes & components

Two palettes ship as ready-to-paste CSS blocks — load only the one you need:
- **Dark** (Outfit 800 + Raleway 100): [references/dark-theme.md](references/dark-theme.md)
- **Light** (Nunito 800 + Source Sans 3, or Space Grotesk + IBM Plex Mono): [references/light-theme.md](references/light-theme.md)

The component vocabulary (metric cards, progress bars, donut/gauge/sparkline/bar
charts, status dots, comparison columns, flowcharts, timelines, `<details>`,
tooltips, SVG icons) with copy-paste markup: [references/components.md](references/components.md)

For nature/lifestyle topics, prefer the **light Nunito/Source Sans 3** palette
(see `examples/marp_dog-breed.md`) with warm earthy accents.

## Frontmatter skeleton

```markdown
---
marp: true
theme: default
paginate: true
style: |
  /* …theme CSS here… */
footer: ''
---
```

Use `<!-- _class: lead -->` for centered title slides; per-slide overrides via
`_backgroundColor`, `_header`, `_paginate`, `_footer`.

## Attribution

Based on [`robonuggets/marp-slides`](https://github.com/robonuggets/marp-slides) (MIT).
Adapted and bundled for pi.
