# Site redesign - Visual direction

> ⚠️ DRAFT - Stage 3 of the redesign process. The author chose the combination on 2026-12-14; the
> combined style tile awaits approval.

Style tiles: the canvas "Living Brain: direções visuais (etapa 3)" in the author's Claude account
(private). Three directions were proposed: A "Fichário de procedência", B "Cabine de sinais",
C "Planta em camadas".

## Decision

**"Fichário intertravado"**: the material of direction A combined with the interaction of
direction B.

- **Material (from A).** The product is a card catalog: paper index cards with ruling and a
  margin line, a drawer in paper and brushed metal, raking light from the left. References: 2, 3,
  4, 5, 7, 13 in `REFERENCES.md`.
- **Interaction (from B).** The visitor writes a request on a blank card and pulls the catalog
  lever. A route runs through the cards that must be read, the new card rises with a "recorded"
  stamp, and a request that contradicts an archived card locks the drawer. References: 10, 11,
  12, 18.
- **Key message (from A).** "Ideia ruim morre no papel, onde é barato." Source:
  `framework/foundations/wiki/00-overview.md` ("kill bad ideas in the planning phase").

## Tokens (first pass, refined in stage 5)

| Role | Name | Value |
|---|---|---|
| Background | Archive board | `#E6EAE7` |
| Content | Card | `#FFFFFF` |
| Text, recorded stamp | Ink | `#22252B` |
| Route being read | Blue ruling | `#3E6FA8` |
| Contradiction only | Red | `#B8322A` |

- Type: Newsreader (text and headings, italic sidenotes for sources); Archivo (card addresses and
  drawer labels, sentence case).
- States are never told by color alone:
  - read: a filled punch hole;
  - recorded: a rectangular ink stamp;
  - in conflict: a red frame with hatching;
  - source: an italic sidenote joined by a hairline.

## Change from direction A

In A, the margin red marked sources and actions. In the combined direction, red is reserved for
contradiction, so that it keeps one meaning across the site; sources move to italic sidenotes in
ink.
