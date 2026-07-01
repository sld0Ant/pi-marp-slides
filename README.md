# pi-marp-slides

A presentation skill for the [pi](https://github.com/mariozechner/pi-coding-agent) coding agent.
Turn any topic into a polished slide deck — Markdown source, exported to **HTML / PDF / PPTX**.
Ships with a bundled `marp-cli` + Chromium toolchain so renders work **fully offline**
after a one-time install.

Adapted from [`robonuggets/marp-slides`](https://github.com/robonuggets/marp-slides) v2 (MIT).

---

## Why

`marp-cli` alone is fine, but its PDF/PPTX export launches headless Chromium via
Puppeteer — which on a clean machine tries to download Chromium on first render and
times out in restricted/offline environments. This skill ships Chromium pre-wired
through `scripts/marp`, so PDF and PPTX just work, no network.

## Install (for a pi project)

```bash
# 1. clone into your project's skills folder
git clone https://github.com/<you>/pi-marp-slides.git .pi/skills/pi-marp-slides

# 2. one-time toolchain provisioning (~250MB, needs network here only)
cd .pi/skills/pi-marp-slides && ./scripts/install.sh
```

Or clone anywhere and point pi at it via `.pi/settings.json`:

```json
{ "skills": ["/absolute/path/to/pi-marp-slides"] }
```

Pi auto-discovers the skill via its `SKILL.md` description. It triggers on words like
*"presentation"*, *"slides"*, *"deck"*, *"презентация"*, *"слайды"*.

## Using it

In pi, just ask:

> "Make a presentation about renewable energy trends, dark theme"

The agent reads 2–3 matching example decks, plans the slide list, generates a single
`slides.md`, and renders it.

You can also drive the toolchain directly without pi:

```bash
./scripts/marp slides.md --html --allow-local-files -o slides.html
./scripts/marp slides.md --pdf  --allow-local-files -o slides.pdf
./scripts/marp slides.md --pptx --allow-local-files -o slides.pptx
```

## Output formats

| Format | Flag | Notes |
|---|---|---|
| **HTML** | `--html` | Keeps animations, `<details>`, view-transitions. Best for sharing. |
| **PDF**  | `--pdf`  | Print-quality handout. Uses bundled Chromium. |
| **PPTX** | `--pptx` | Editable text boxes in PowerPoint. `--pptx-editable` needs LibreOffice. |

## Structure

```
pi-marp-slides/
├── SKILL.md              # pi skill (frontmatter + workflow, thin router)
├── scripts/
│   ├── install.sh        # one-time: marp-cli + Chromium
│   └── marp              # wrapper → bundled marp + Chromium
├── references/           # progressive disclosure (loaded on-demand)
│   ├── components.md     # metric cards, charts, layouts — copy-paste markup
│   ├── dark-theme.md
│   ├── light-theme.md
│   └── markdown-gotchas.md   # ⚠ read this — the #1 render bug
├── examples/             # 22 curated reference decks (the quality bar)
├── LICENSE
└── README.md
```

## The 22 example decks

Before generating any deck, the skill reads 2–3 examples matching the requested style —
they set the composition, spacing, and visual-density quality bar.

- **Animals/breed** — `marp_dog-breed.md`
- **Data/dashboard** — `marp_facebook-ads.md`, `marp_fitness.md`, `marp_comparison.md`
- **Lifestyle/editorial** — `marp_coffee.md`, `marp_wine-tasting.md`, `marp_cocktail.md`
- **Guide/how-to** — `marp_garden.md`, `marp_houseplant.md`, `marp_home-gym.md`
- **Fun/creative** — `marp_kids-party.md`, `marp_board-game.md`, `marp_film-director.md`
- **Showcase** — `marp_hero.md`, `marp_apartment.md`, `marp_wardrobe.md`
- **Reference** — `marp_sample.md` (every component demoed)

## Requirements

- [pi](https://github.com/mariozechner/pi-coding-agent) (or any agent supporting the
  [Agent Skills](https://agentskills.io) `SKILL.md` format)
- **bun** (preferred) or **npm** — only for `scripts/install.sh`
- ~250 MB free disk (Chromium)

## Markdown gotcha (please read)

When writing inline HTML (`<div>`, `<svg>`) inside a slide, **do not leave blank lines
between nested elements of one HTML block** — Marpit treats blank-line + indent as an
indented code block and your HTML renders as visible escaped text. Details in
[`references/markdown-gotchas.md`](references/markdown-gotchas.md).

## License

MIT — see [LICENSE](LICENSE). Skill content © robonuggets (adapted) + contributors.
Bundled `marp-cli` (MIT) and Chromium (BSD) are installed by `scripts/install.sh`,
not committed.
