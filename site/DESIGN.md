# Site redesign - Design system

> ⚠️ DRAFT - Stage 5 of the redesign process. Awaiting the author's approval. Machine-readable
> values are in `tokens.json`; this file explains them.

Sources: `BRIEF.md`, `DIRECTION.md` ("Universo de neurônios"), `STORYBOARD.md`.

## Themes

The page moves through three surfaces. Each has its own token set.

| Theme | Where | Character |
|---|---|---|
| `plain` | Beats 0 to 4: the chat without the method | Deliberately bland and neutral, the "before", with soft radii (author, stage 5). It imitates no real product's interface or name. |
| `universe` | Beats 4 to 8: the chat with Living Brain and the brain | The direction: navy deep space, cyan neurons, green lightning, paper cards on click. |
| `deep` | Beat 9 onward: the sections outside the 3D | Navy and black, alternating, to the end of the page (author, stage 5). |

## Color

Contrast ratios are WCAG 2.x, computed for each pair below. Body text needs 4.5:1; large text
(24 px and up) and non-text shapes need 3:1.

### `universe`

| Token | Value | Role | Contrast |
|---|---|---|---|
| `bg` | `#050816` | Deep-space navy, page and scene background (author, stage 5) | - |
| `surface` | `#0C1430` | Chat bar, panels, the requester's message | 1.10 on `bg`: needs `line-strong` as its edge |
| `line` | `#1E2B52` | Dividers only | 1.45 on `bg` |
| `line-strong` | `#52699A` | Input and outline-button edges | 3.65 on `bg`, 3.32 on `surface` |
| `neuron` | `#5CD0FF` | Neuron bodies and fibres (fibres at reduced opacity) | 11.32 on `bg` |
| `green` | `#5CF29A` | Lightning, glow where it passed, primary action | 13.89 on `bg` |
| `on-green` | `#04140B` | Text on green | 13.17 on `green` |
| `card` | `#EEF2F1` | The paper card a click on a neuron opens | 17.67 on `bg` |
| `text` | `#E8EEEC` | Body text | 16.98 on `bg`, 15.43 on `surface` |
| `text-muted` | `#8FA3A8` | Secondary text, neuron labels | 7.57 on `bg`, 6.88 on `surface` |
| `text-on-card` | `#16222A` | Text on a card | 14.35 on `card` |
| `red` | `#E2574C` | Contradiction only | 5.42 on `bg` |

`green` and `neuron` have close luminance (1.23:1). Lightning is told apart by form, not by color:
a jagged stroke with forks, a white core, and motion.

### `deep`

The sections after the universe reuse the `universe` tokens and alternate two backgrounds:

| Token | Value | Contrast |
|---|---|---|
| `bg-navy` | `#050816` | `text` 16.98, `text-muted` 7.57, `green` 13.89 |
| `bg-black` | `#000000` | `text` 17.87, `text-muted` 7.97, `green` 14.62, `red` 5.70 |

Links are `green` with an underline. A paper card on these sections uses `card` and
`text-on-card`; `#4A5A60` (6.37) for its secondary text and `#B8322A` (5.27) for a contradiction
inside it.

### `plain`

Neutral grays with no accent, one sans family (Archivo): `bg #F4F4F3`, `surface #FFFFFF`,
`text #1F2123` (14.68), `text-muted #5C6166` (5.68), `line #DCDDDA` (dividers only),
`line-strong #80858A` (input edge, 3.38), primary button `#1F2123` with white text (16.15).

### Rules

- Red means contradiction and nothing else.
- Green means "the method is working here": the lightning, the glow it leaves, the primary
  action.
- States are never told by color alone: a read neuron gets a brighter body and a lit fibre; a
  contradiction adds a red halo and a stop mark where the lightning ends.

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
- No rounded corners in the `universe` and `deep` themes (author, stage 5): radius 0, with one
  cut corner (top right) instead:
  - `cut-s` 8 px: buttons, inputs' inner controls, tags.
  - `cut-m` 14 px: panels, the message field, the llm-wiki entry.
  - `cut-l` 24 px: paper cards.
  - The requester's chat message is cut bottom left (14 px), to tell it from the answer.
  - Round shapes are kept only for things that are round in the scene: neuron bodies, glow
    points, the "Seu pedido" origin.
- Sections change on a diagonal edge (about 40 to 60 px of rise across the width), never on a
  straight line.
- The `plain` theme keeps soft radii: 10 px controls, 16 px chat surfaces (author, stage 5).
- No perfect symmetry (author, stage 5): compositions are offset, text columns are uneven, and
  elements may overlap the scene. No centered hero, no equal-card grid.
- Depth comes from light, not shadows: a read neuron and its fibre glow. No generic grey drop
  shadows.

## Motion

| Token | Value | Use |
|---|---|---|
| `ease-settle` | `cubic-bezier(.2,.7,.1,1)` | Things arriving: a card lighting up, a panel opening |
| `ease-standard` | `cubic-bezier(.4,0,.2,1)` | State changes in the interface |
| `ease-dive` | `cubic-bezier(.7,0,.2,1)` | Camera dive (beat 5) and pull-back (beat 7) |
| `linear` | `linear` | Lightning travelling along a fibre |
| `dur-micro` | 120 ms | Hover and focus feedback |
| `dur-short` | 240 ms | Buttons, small state changes |
| `dur-medium` | 480 ms | Card opening, dialog entrance |
| `dur-return` | 800 ms | Beat 7 |
| `dur-dive` | 1200 ms | Beat 5 |
| `pulse-speed` | 600 px/s | Lightning along a fibre, screen space |
| `glow-max-rate` | 3 per second | Upper bound for any flashing (WCAG 2.3.1) |

- Under `prefers-reduced-motion: reduce`: every camera move becomes a cut; lightning is replaced
  by fibres that are lit at once; durations above `dur-short` drop to 0.
- One orchestrated moment per screen. No fade-up reveals on every section (B3 audit).

## 3D

| Token | Value |
|---|---|
| Neuron | Procedural: a translucent body with a bright nucleus, 6 to 8 branching dendrites, no texture files |
| Neuron label | HTML on hover and keyboard focus, `text` on `bg` at 85% with a `neuron` edge |
| Card | HTML overlay opened by a click, `card` paper, cut corner; never rendered in WebGL |
| Fibre idle | `neuron` at 28% opacity |
| Fibre read | `neuron` at 55%, plus a `green` glow at 22% |
| Lightning | Jagged path along the fibre with short forks, `green` stroke and a white core, bloom |
| Contradiction | The lightning stops before the neuron, red halo and stop mark |
| Background | `bg` with a faint nebula and a sparse star field |
| Lighting | Emissive only (neurons, lightning); no studio HDRI |
| Depth of field | On, focused on the active neuron |
| Device pixel ratio | Capped at 1.5 |
| Budgets | From `BRIEF.md`: initial 3D payload at most 3 MB; the canvas is never the LCP element |

Every neuron is a focusable element with its name, and the same documents exist as an HTML list
for keyboard and screen reader users and for the no-WebGL fallback.

## Pending approval

1. The whole system, validated on the canvas board "Etapa 5: sistema de design".
