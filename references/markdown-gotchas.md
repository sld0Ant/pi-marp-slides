# Markdown gotchas

Marpit parses slides as CommonMark + Marp directives. Inline HTML is allowed, but
the parser has sharp edges that turn live HTML into visible escaped text.

## The blank-line trap (most common bug)

**Symptom:** a slide shows raw HTML like `&lt;div style=...&gt;` inside grey
boxes instead of rendering it.

**Cause:** a blank line followed by indented content inside what you intended to
be one HTML block. CommonMark then re-interprets the indented lines as an
*indented code block*, escaping the angle brackets.

**Wrong:**
```markdown
<div class="row">

  <div class="card">
    content
  </div>

</div>
```

**Right** — keep child elements of one HTML block on consecutive lines:
```markdown
<div class="row">
  <div class="card">
    content
  </div>
</div>
```

Blank lines are fine *between* top-level markdown elements (paragraphs, headings,
separate `<div>` blocks at slide top level) but NOT inside a `<div>…</div>` you
intend to render as live HTML.

## Other notes

- `enableHtml` (implicit when you put raw HTML in slides) unlocks SVG, `<details>`,
  `<abbr>`, `<input>`, animations. Without any HTML, only markdown renders.
- SVG `<text>` must use `text-anchor="middle"` + explicit `x` for centering.
- Don't wrap SVG `<circle>` dasharray math in markdown backticks inside the SVG —
  keep it as plain attributes.
- Marp auto-escapes `<` only when it thinks the line is code. If unsure, test-render
  one slide before generating the full deck.
