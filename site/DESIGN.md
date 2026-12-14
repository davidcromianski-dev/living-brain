# Site redesign - Design system

> ⚠️ DRAFT - Stage 5 of the redesign process. Awaiting the author's approval. Machine-readable
> values are in `tokens.json`; this file explains them.

Sources: `BRIEF.md`, `DIRECTION.md` ("Universo de fichas"), `STORYBOARD.md`.

## Themes

The page moves through three surfaces. Each has its own token set.

| Theme | Where | Character |
|---|---|---|
| `plain` | Beats 0 to 4: the chat without the method | Deliberately bland and neutral, the "before". It imitates no real product's interface or name. |
| `universe` | Beats 4 to 8: the chat with Living Brain and the brain | The approved direction: archive at night, paper cards, amber light. |
| `paper` | Beat 9 onward: the sections outside the 3D | Lit paper: the sections read like the cards the brain just read. **Proposal, pending approval.** |

## Color

Contrast ratios are WCAG 2.x, computed for each pair below. Body text needs 4.5:1; large text
(24 px and up) and non-text shapes need 3:1.

### `universe`

| Token | Value | Role | Contrast |
|---|---|---|---|
| `bg` | `#0F1B1F` | The universe, page background | - |
| `surface` | `#17262B` | Chat bar, panels | - |
| `card-unlit` | `#1C2C31` | Card not yet read | 1.21 on `bg`: needs `line` as its edge |
| `line` | `#2C3F45` | Edges, dividers | - |
| `card-lit` | `#EEF2F1` | Card that was read | - |
| `text` | `#E8EEEC` | Body text | 14.93 on `bg`, 13.25 on `surface` |
| `text-muted` | `#8FA3A8` | Secondary text, unlit card labels | 6.66 on `bg`, 5.48 on `card-unlit` |
| `text-on-card` | `#16222A` | Text on a lit card | 14.35 on `card-lit` |
| `amber` | `#F2B544` | Pulses, action, primary button | 9.58 on `bg` |
| `on-amber` | `#1A1405` | Text on amber | 10.01 on `amber` |
| `red` | `#E2574C` | Contradiction only | 4.76 on `bg`; 3.92 on `card-unlit`, so never small text there |

### `paper`

| Token | Value | Role | Contrast |
|---|---|---|---|
| `bg` | `#EEF2F1` | Page background | - |
| `text` | `#16222A` | Body text | 14.35 |
| `text-muted` | `#4A5A60` | Secondary text | 6.37 |
| `amber-ink` | `#8A5C00` | Amber as text or link on paper | 5.15 |
| `red-ink` | `#B8322A` | Contradiction on paper | 5.27 |

### `plain`

Neutral grays with no accent: `bg #F4F4F3`, `surface #FFFFFF`, `text #1F2123`,
`text-muted #5C6166`, `line #DCDDDA`. Exact values are set when beats 0 to 4 are built, with the
same contrast rule.

### Rules

- Red means contradiction and nothing else.
- Amber means "the method is working here": a pulse, the active step, the primary action.
- States are never told by color alone: a read card changes from unlit to lit paper; a
  contradiction adds a red frame and stops the pulse.

## Typography

| Token | Family | Use |
|---|---|---|
| `serif` | Newsreader (opsz 6..72) | Text, headings, chat messages |
| `sans` | Archivo | Card addresses (`BR-cancelamento-24h`), short labels, buttons |

Scale (px), from the classic typographic scale in *The Elements of Typographic Style*:
14, 16, 19, 24, 36, 48, 72.

| Token | Size / line height | Family and weight |
|---|---|---|
| `display` | 72 / 1.02 | serif 600, tracking -0.02em |
| `h1` | 48 / 1.08 | serif 600 |
| `h2` | 36 / 1.12 | serif 600 |
| `h3` | 24 / 1.25 | serif 600 |
| `body` | 19 / 1.6 | serif 400 |
| `small` | 16 / 1.5 | serif 400 |
| `label` | 14 / 1.3 | sans 500 or 700 |

- Labels are sentence case. No uppercase eyebrows (B3 audit).
- Measure: body text at most 66 characters per line.
- Sources are italic `small` sidenotes.

## Space, shape and depth

- Space scale (px): 4, 8, 12, 16, 24, 32, 48, 64, 96, 144.
- Radius follows what the thing is, not one value for everything:
  - 2: tags.
  - 4: paper cards.
  - 10: buttons and inputs.
  - 16: chat surfaces.
  - No pill shapes except the "Seu pedido" origin node (B3 audit: pills were everywhere).
- Depth comes from light, not shadows: a lit card glows with `amber` at 45% opacity. No generic
  grey drop shadows.

## Motion

| Token | Value | Use |
|---|---|---|
| `ease-settle` | `cubic-bezier(.2,.7,.1,1)` | Things arriving: a card lighting up, a panel opening |
| `ease-standard` | `cubic-bezier(.4,0,.2,1)` | State changes in the interface |
| `ease-dive` | `cubic-bezier(.7,0,.2,1)` | Camera dive (beat 5) and pull-back (beat 7) |
| `linear` | `linear` | Pulses travelling along a link |
| `dur-micro` | 120 ms | Hover and focus feedback |
| `dur-short` | 240 ms | Buttons, small state changes |
| `dur-medium` | 480 ms | Card opening, dialog entrance |
| `dur-return` | 800 ms | Beat 7 |
| `dur-dive` | 1200 ms | Beat 5 |
| `pulse-speed` | 600 px/s | Pulse along a link, screen space |
| `glow-max-rate` | 3 per second | Upper bound for any flashing (WCAG 2.3.1) |

- Under `prefers-reduced-motion: reduce`: every camera move becomes a cut; pulses are replaced by
  links that are lit at once; durations above `dur-short` drop to 0.
- One orchestrated moment per screen. No fade-up reveals on every section (B3 audit).

## 3D

| Token | Value |
|---|---|
| Card | Paper plane, aspect 3:2, 4 px radius equivalent, slight fibre normal map |
| Link idle | `line` at 16% opacity |
| Link read | `amber` at 35% opacity, pulse in full `amber` |
| Lighting | Emissive pulses and lit cards; ambient only, no studio HDRI |
| Depth of field | On, focused on the active card |
| Device pixel ratio | Capped at 1.5 |
| Budgets | From `BRIEF.md`: initial 3D payload at most 3 MB; the canvas is never the LCP element |

## Pending approval

1. The `paper` theme for the sections after the universe.
2. The neutral `plain` theme for the chat without the method.
