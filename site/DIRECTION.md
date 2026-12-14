# Site redesign - Visual direction

> Stage 3 of the redesign process. Approved by the author on 2026-12-14. Motion details are
> left to stage 4 (scroll storyboard) and stage 6 (motion prototype).

Style tiles: the canvas "Living Brain: direções visuais (etapa 3)" in the author's Claude account
(private). Three directions were proposed: A "Fichário de procedência", B "Cabine de sinais",
C "Planta em camadas". A combination of A's material and B's interaction ("Fichário intertravado",
with a lever) was rejected: a forced manual interaction reads as dated and unhelpful.

## Decision

**"Universo de fichas"**.

- **Flow.** The page opens as a conversation. A request is sent, and the camera dives into the
  product's "brain": a dark universe of paper cards joined by light. Pulses travel only along the
  links the method actually reads, and the new card is born connected to the network.
- **Interaction is never forced.** Some moments run on their own; the brain is driven by scroll.
  The sequence is in `STORYBOARD.md`.
- **Fixed message.** The visitor sends a ready message; there is no free prompt (author's
  decision in stage 4, replacing the free prompt chosen in stage 3).
- **Key message.** "Ideia ruim morre no papel, onde é barato." Source:
  `framework/foundations/wiki/00-overview.md` ("kill bad ideas in the planning phase").

## What keeps it from looking like generic AI

A glowing network is the image most associated with generic AI. The brief rules that look out, so
the network stays tied to the method:

- Every node is a real document with a readable name (`INDEX.md`, `MANIFEST.md`,
  `BR-reembolso`), never a loose point of light.
- Only what was read lights up. No decorative particles, no glowing anatomical brain.
- A contradiction has its own form: the pulse stops in red and the card is not born.

## Tokens (first pass, superseded by `DESIGN.md`)

In stage 5 the universe background became pure black (`#000000`) at the author's request; the
current values are in `DESIGN.md` and `tokens.json`.

| Role | Name | Value |
|---|---|---|
| The universe (background) | Archive at night | `#0F1B1F` |
| Card not yet read | Unlit card | `#1C2C31` |
| Card that was read | Lit paper | `#EEF2F1` |
| Pulse and action | Amber light | `#F2B544` |
| Contradiction only | Red | `#E2574C` |

- Type: Newsreader (text and headings); Archivo (card addresses, sentence case).
- 3D: cards as paper planes in space with depth of field. The camera travels through the network,
  driven by scroll. Light comes from the pulses, not from a studio HDRI.
