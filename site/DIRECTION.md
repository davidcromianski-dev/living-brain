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
- **Interaction is never forced.** Everything advances as the visitor scrolls. An example
  request sends itself on scroll.
- **Free prompt.** The visitor can also type their own request and watch the network react.
- **Key message.** "Ideia ruim morre no papel, onde é barato." Source:
  `framework/foundations/wiki/00-overview.md` ("kill bad ideas in the planning phase").

## What keeps it from looking like generic AI

A glowing network is the image most associated with generic AI. The brief rules that look out, so
the network stays tied to the method:

- Every node is a real document with a readable name (`INDEX.md`, `MANIFEST.md`,
  `BR-reembolso`), never a loose point of light.
- Only what was read lights up. No decorative particles, no glowing anatomical brain.
- A contradiction has its own form: the pulse stops in red and the card is not born.

## Tokens (first pass, refined in stage 5)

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

## Open question for stage 7

The free prompt has no AI behind it: the site is static and the plugin runs only in Claude Code.
Routing a typed request to an area has to be simulated in the browser (for example, by matching
words against the domains in `plugins/living-brain/reference/ROLES.md`), or call a hosted model,
which needs a backend and an API key. The site must not present a simulation as the real plugin.
