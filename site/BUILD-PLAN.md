# Site redesign - Build plan (stages 8 to 12)

> Detailed plan for the build, to run on the author's machine with a GPU. Approved as a plan by
> the author on 2026-12-14; every stage still stops for the author's approval of its result.

Read first, in this order: `BRIEF.md`, `DIRECTION.md`, `STORYBOARD.md`, `DESIGN.md` and
`tokens.json`, `PROTOTYPE.md`, `TECH.md`. The prototype (`site/prototype/index.html`) is the reference for rhythm and the starting point
for the scene code.

## 0. Setting up the machine

1. Check out the branch with the plans and read the files above.
2. Node 22 LTS or newer; a recent Chrome; Blender is not needed (the scene is procedural).
3. Tools for verification, in Claude Code:
   - Chrome DevTools MCP (performance traces, Lighthouse);
   - Playwright MCP or the Playwright library (screenshots at 375, 768 and 1440 px, with and
     without reduced motion).
4. A mid-range Android phone and an older iPhone on the same network, for the dev server.

## Stage 8 - Assets

The scene has no model files. The assets are data, generated textures and posters.

| Asset | Content | Budget |
|---|---|---|
| Neuron catalog (`neurons.json`) | Every neuron: name, type, short text, source path, whether it is on the read path, and its seeded position. Names follow the example product used so far (`BR-`, `ENT-`, `FEAT-`, `ADR-`, `API-`, `PERSONA-`, `FLOW-`, `US-`, `SCHEMA-`). | ≤ 20 KB |
| Glow textures | Radial glow and a soft star, drawn on a canvas at start | 0 KB download |
| Fonts | Newsreader 400, 400 italic, 600 and Archivo 500, 600, 700, Latin subset, `woff2` | ≤ 200 KB total, two preloaded |
| Fallback poster | A still of the network at the contradiction moment, exported from the scene at 1600 and 800 px (`webp`) | ≤ 180 KB for the large one |
| Social image | 1200×630 from the same scene, with the key message | ≤ 200 KB |

Done when: the catalog covers every neuron in the scene, and the poster reads as the same scene.

## Stage 9 - Implementation

### File structure (Astro project in `site/`, next to the plans)

```
site/
  package.json, astro.config.mjs
  BRIEF.md ... BUILD-PLAN.md   the plans stay where they are
  src/
    pages/index.astro          the single page, sections in storyboard order
    content/                   copy (pt-BR): chat lines, answer, steps, sections, FAQ
    data/neurons.json          the neuron catalog
    styles/tokens.css          generated from site/tokens.json
    styles/global.css          base, cuts (cut-s, cut-m, cut-l, cut-bl), diagonal section edges
    components/                ChatPlain, Warning, ChatLB, Steps, NeuronCard, DocList, Sections,
                               Testimonials, TestimonialForm, Consent, RepoNumbers, Footer
    scene/
      index.ts                 boot: tier detection, lazy start after first paint, pause off-screen
      rig.ts                   camera path, scroll-to-progress mapping, look-at blending
      neurons.ts               soma, nucleus, tapered dendrites, spines, merged per neuron
      axons.ts                 links with myelin segments, read-path fibres
      light.ts                 moving light sources shared by all tissue shaders
      lightning.ts             the request's lightning (ribbon, forks, head)
      ambient.ts               background firing scheduler
      contradiction.ts         stop mark, red halo, red tint of the conflicting neuron
      post.ts                  selective bloom, depth of field, vignette, output
      pick.ts                  hover labels and click to card (raycast on hit spheres)
      motion.ts                reduced-motion and tier switches
  public/
    testimonials.json          moved from docs/ unchanged at cutover
```

`docs/` keeps serving the current site until the cutover in stage 12.

### The page, beat by beat

| Beat | Build | Notes |
|---|---|---|
| 0 | Plain chat (`plain` theme): "Quanto custa manter uma IA burra?", "Envie a mensagem e descubra." and the ready message | The heading is the LCP element |
| 1 | Send by click or Enter | - |
| 2 | Bad answer in blocks, about 8 s, with a skip control | Copy from `STORYBOARD.md`; final wording reviewed by the author |
| 3 | Warning dialog with "Testar agora" | Real `<dialog>`, focus trapped, Escape closes; no figures |
| 4 | Living Brain chat, same message ready | `universe` theme |
| 5 | Dive, 1200 ms | As validated in the prototype |
| 6 | Flight through the neurons, about 7 screens of scroll, with the step panel | Realism specification below |
| 7 | Pull-back, 800 ms | As validated |
| 8 | Glowing bubble, then the full answer with its source | As validated |
| 9+ | Sections on `deep` (navy and black alternating, diagonal edges) | List below |

### Sections after the universe (beat 9 onward)

| Section | Brief point | Source to write from |
|---|---|---|
| The key message, "Ideia ruim morre no papel, onde é barato." | 1, the inversion | `framework/foundations/wiki/00-overview.md` |
| Two layers, two readers. No token-saving claim (`BRIEF.md`, point 3) | 3 | `framework/document-architecture/wiki/00-overview.md` |
| Automations and hooks: SessionStart gives context; Stop runs `lb-check` and holds the end of the session once with its findings, never twice; it never blocks a commit; `LIVING_BRAIN_HOOKS=off` turns both off; `lb-check` can also run in CI. Shows the measured effect (changelog in 9 of 9 code runs, against 2 of 9 without the plugin) and its cost (the check also holds sessions that change no documented behavior) | 4 | `plugins/living-brain/hooks/`, `plugins/living-brain/scripts/lb-check`, plugin README, the third evaluation round (`BRIEF.md`, Evidence) |
| Every statement has a source | 5 | `framework/foundations/wiki/01-principles.md` principle 8 and `framework/agents/wiki/00-overview.md`; **both DRAFT, the author reviews them before this section ships**. May say each change records its source (6 of 6 against 0 of 6); may not say the plugin invents less than no plugin |
| Install | - | The current site's install block and the README |
| Testimonials and the form | - | Carried over (`TECH.md`) |
| FAQ | - | The current site's FAQ, reviewed against the framework |
| Footer: version, license, metrics consent, repository numbers | - | Carried over |

Points 1 and 2 are told by the 3D sequence itself; the step panel and the answer carry their text in
HTML.

### Realism specification for the scene (author's notes, `PROTOTYPE.md`)

**Darker.**
- Background stays `bg` (`#050816`); exponential fog around 0.02 so far neurons sink into it.
- Idle fibres and dendrites at 10 to 14% opacity; a light vignette pass.
- Selective bloom: only emissive layers (lightning, nuclei, lit fibres, firing pulses) bloom; idle
  tissue never does.
- If the GPU review still finds it too bright, darken `bg` toward `#03050C` and record the change in
  `DESIGN.md` and `tokens.json`.

**Neurons that look like tissue.**
- Soma: an icosahedron displaced by low-frequency noise so no two bodies are identical; a fresnel
  rim; a soft inner nucleus glow.
- Dendrites: tapered tubes (radius shrinking along each branch, generated, not constant), three
  branching levels, tiny spine points near the tips.
- Axons: long links with a periodic radius change along their length (myelin segments, as in the
  author's first reference image).

**Light that travels and lights its surroundings.**
- `light.ts` keeps up to eight moving point lights: the lightning head and samples along the last
  part of its trail.
- Every tissue shader (soma, dendrites, axons) adds `color * intensity / (1 + k * d²)` from those
  lights, so nearby branches and bodies catch green light as the lightning passes and fade after.
- The read fibre keeps a lit band from its start to the head (`uProgress` uniform along the curve).
- The lightning itself: a camera-facing ribbon along the fibre with a jagged offset regenerated about
  18 times a second, a white core, and short forks that fade in about 120 ms. Its area stays small;
  brightness changes are not full-screen flashes (WCAG 2.3.1).

**A brain that is alive (decided in `PROTOTYPE.md`).**
- `ambient.ts` picks a random link off the read path every 250 to 900 ms and sends a short pulse
  along it; the target soma brightens briefly.
- At most four pulses at once; cyan or white, dim, never `green`.
- Off under reduced motion and on the low tier.

**Camera.**
- Path as in the prototype, with a slight sway; neurons placed so several pass close to the screen
  edges.
- Depth of field on the high tier, focused on the nearest read neuron.

### Interaction and accessibility

- Hover or keyboard focus shows a neuron's name; a click opens its card (`NeuronCard`, paper, cut
  corner, source line; red border only on the conflicting rule after the contradiction).
- "Documentos na cena" lists every neuron as buttons; it is the keyboard and screen reader path and
  the no-WebGL path.
- The canvas is `aria-hidden`; the step panel is `aria-live`.
- The bad answer's 8 s sequence has a skip control (WCAG 2.2.2).

## Stage 10 - Visual QA and the anti-generic check

1. Screenshots at 375, 768 and 1440 px, with and without reduced motion, for beats 0, 3, 5, 6
   (start, middle, contradiction), 8, and each section after it.
2. Run the B3 checklist from the study again and write a justification for every "yes".
3. The logo swap test: with name and logo swapped, the page must not fit another product.
4. Compare against the canvas boards (stage 3 and stage 5 boards) and the prototype.

Done when: zero unjustified items in B3, and the author approves the screenshots.

## Stage 11 - Performance and accessibility QA

| Check | Target | Tool |
|---|---|---|
| LCP, lab, Slow 4G and CPU 4x | ≤ 3.0 s, and the element is text | Chrome DevTools MCP trace |
| CLS | ≤ 0.1 | Trace |
| INP | ≤ 200 ms | Trace with interactions |
| Initial JS | ≤ 150 KB gzip | Build report |
| Initial 3D payload | ≤ 3 MB (expected far below: procedural scene) | Network panel |
| Frame time | p95 ≤ 16.7 ms desktop; ≤ 33 ms mid-range Android | Trace on device |
| Draw calls, triangles | ≤ 100 and ≤ 300 thousand on phones | `renderer.info` |
| Contrast | AA everywhere | axe or Lighthouse |
| Reduced motion | Every movement has its alternative; scroll stays native | Emulation and manual |
| Flashing | Nothing above 3 flashes per second | Manual review of beats 6 to 8 |
| Keyboard | Every action reachable with visible focus, including neuron cards | Manual |
| No JS, no WebGL | All content readable; poster shown | Disable both and browse |
| Lighthouse (mobile) | Performance ≥ 85, Accessibility ≥ 95, SEO ≥ 95 | Lighthouse |

## Stage 12 - Deploy and monitoring

1. GitHub Actions workflow: install and build in `site/`, upload `site/dist`, `actions/deploy-pages`.
2. Switch the repository's Pages source to "GitHub Actions" (a repository setting, done by the
   author).
3. Keep `traffic-stats.yml` as it is; the site reads `traffic.json` from the `traffic-data` branch.
4. Cutover: move `docs/testimonials.json` to `site/public/`, update the paths named in the comments
   of `.github/scripts/testimonials-sheet.gs` (`docs/index.html`, `docs/testimonials.json`), then
   retire `docs/` (its removal and the matching `CLAUDE.md` update are the author's call).
5. Field metrics: the `web-vitals` library reporting LCP, INP and CLS as Clarity custom events, only
   after consent.
6. Done when the p75 field values stay within the targets for 28 days.
7. The move to Render stays a separate project (`BRIEF.md`).

## Order of approvals

Stage 7 spike → stage 8 assets → stage 9 build of beats 0 to 8 → stage 9 sections → stage 10
screenshots → stage 11 numbers → stage 12 deploy. The author approves each before the next.
