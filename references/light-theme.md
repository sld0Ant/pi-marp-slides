# Light theme

Light theme variants. Best for lifestyle, nature, editorial, friendly topics.

## Option A — Nunito + Source Sans 3 (warm, friendly)

The `examples/marp_dog-breed.md` deck uses this. Warm earthy accents; great for
animals, food, how-to guides.

```css
@import url('https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800&family=Source+Sans+3:wght@300;400;500&display=swap');

:root {
  --accent: #d98324; --accent-hover: #e89b3e;
  --dark: #4a3728; --card: #ffffff; --border: #e8e0d8;
  --muted: #8a7e72; --light: #faf8f5;
}
section { background: var(--light); color: var(--dark); font-family: 'Source Sans 3', sans-serif; font-weight: 400; padding: 48px 64px; line-height: 1.5; }
h1 { font-family: 'Nunito', sans-serif; font-weight: 800; font-size: 2.8em; color: var(--dark); letter-spacing: -0.02em; line-height: 1.05; margin: 0 0 4px; }
h2 { font-family: 'Nunito', sans-serif; font-weight: 600; font-size: 1.2em; color: var(--muted); margin: 0 0 16px; }
h3 { font-family: 'Source Sans 3'; font-weight: 500; font-size: 0.6em; color: var(--accent); text-transform: uppercase; letter-spacing: 0.18em; margin: 0 0 4px; }
strong { color: var(--accent); font-weight: 600; }
section.lead { display: flex; flex-direction: column; justify-content: center; align-items: center; text-align: center; background: linear-gradient(180deg, #faf8f5 0%, #f3ebe0 100%); }
section.lead h1 { font-size: 3.4em; }
```

## Option B — Space Grotesk + IBM Plex Mono (clean, modern)

For travel, technical-light, or minimal decks.

```css
:root {
  --accent: #2563eb; --dark: #fafafa; --card: #fff; --border: #eee;
  --body: #666; --label: #bbb; --light: #1a1a1a;
}
```
Fonts: Space Grotesk 700 (headings) + IBM Plex Mono 300 (body).

## Option C — Plus Jakarta Sans 800 / 200

For retros, team decks. Single family, heavy contrast between heading and body weight.

## Font pairings (tested)

| Heading | Body | Use |
|---|---|---|
| Nunito 800 | Source Sans 3 | Animals, lifestyle, friendly (default light) |
| DM Serif Display | DM Sans 300 | Recipes, editorial |
| Space Grotesk 700 | IBM Plex Mono 300 | Travel, light themes |
| Sora 700 | Sora 200 | Product comparisons |
| Plus Jakarta Sans 800 | Plus Jakarta Sans 200 | Retros, team decks |
