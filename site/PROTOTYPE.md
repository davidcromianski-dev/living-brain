# Site redesign - Motion prototype

> Stage 6 of the redesign process. The plan (rhythm and sequence) was approved by the author on
> 2026-12-14. The look is not final: the author asked for a more realistic scene, specified below.

Prototype: `site/prototype/index.html`, also published as the private artifact "Living Brain:
protótipo de movimento" in the author's Claude account. One HTML file, Three.js 0.160 from
jsDelivr through an import map, `UnrealBloomPass`; it opens straight from disk in Chrome (it needs
network access for the library and fonts). It covers beats 4 to 8 of
`STORYBOARD.md` and stops at a placeholder for beat 9.

## What the prototype validated (approved)

| Beat | Behavior | Value |
|---|---|---|
| 4 | Living Brain chat with the fixed message, sent by button or Enter | - |
| 5 | Dive: the chat scales up and fades while the camera moves into the scene | 1200 ms, `ease-dive` |
| 6 | Flight driven by native scroll; neurons pass near the screen edges | About 7 screen heights of scroll |
| 6 | The business area brightens first; the lightning follows `Seu pedido` → `INDEX.md` → `MANIFEST.md` | Lightning head tied to scroll progress |
| 6 | The camera turns to `BR-cancelamento-24h`; the lightning stops before it; the neuron turns red | Red pulse under 1 cycle per second |
| 6 | Step panel: area identified, `INDEX.md` read, `MANIFEST.md` read, contradiction and nothing written | HTML, `aria-live` |
| 7 | Pull-back with a field-of-view punch (60° to 115° and back) and a bloom surge | 800 ms, `ease-dive` |
| 8 | Processing bubble glowing green, then the full answer with its source | Answer after 2 s |
| - | Hover shows a neuron's name; click opens its card; a "Documentos na cena" list does the same by keyboard | - |
| - | Reduced motion: cuts, four still states advanced by scroll, no lightning jitter | Also a toggle to preview it |

## Realism notes from the author (to apply in the final build)

1. **Darker.** Less overall glow: the background stays near black navy, idle fibres recede, and
   only what is active stands out.
2. **Light where the lightning passes, and around it.** The lightning lights the fibres it travels
   and the nearby dendrites and neuron bodies, with falloff by distance, so the passage reads as
   light moving through tissue rather than a line drawn on top.
3. **Other neurons fire through other links, like a real brain.** The scene is never static:
   unrelated neurons fire short pulses along their own links while the request travels.

Author's visual references (stage 5): rendered and microscopy images of neurons with branching
dendrites, segmented axons, translucent bodies, bright nuclei and glowing points on a dark blue
field.

### Decision on note 3

`BRIEF.md` and `DIRECTION.md` rule "only what was read lights up" to keep the network from reading
as generic AI. Decided by the author on 2026-12-14: ambient firing stays in `neuron` cyan or white,
dim, short and small, never `green`; green stays reserved for the method's own path, so the visitor
can still tell what the method read.

## Technical lessons from the prototype

- **Color space.** `renderer.setClearColor` with `EffectComposer` and `OutputPass` lifted the navy
  background to about `#263253`. Setting `scene.background = new THREE.Color(bg)` fixed it.
  Check the background pixel against `bg` after any change to the post-processing chain.
- **Additive glow adds up fast.** With additive blending, many dendrites, halos and nebula sprites
  saturate the frame. Tuned values that worked: bloom strength 0.75, radius 0.45, threshold 0.22;
  dendrites at 20% opacity (50% on read neurons); halos at 7% (22% on read neurons); nebula at 16%.
- **Stars.** `PointsMaterial` without a texture draws squares; use a radial glow texture.
- **Framing the contradiction.** In the last 15% of the flight the look target must blend toward
  `BR-cancelamento-24h`, or the red moment ends off-screen.
- **Verification limits.** The prototype was checked only in headless Chromium with software
  rendering (SwiftShader): no errors, correct states, but frame time, bloom quality and phones
  were not measurable there. That is why the final build and visual tuning move to a machine with
  a GPU (see `BUILD-PLAN.md`).
