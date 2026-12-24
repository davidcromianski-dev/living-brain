# Site redesign - Technical decision

> Stage 7 of the redesign process. Stack, source location and quality tiers approved by the
> author on 2026-12-14. The spike that closes this stage runs on the author's machine with a GPU
> (see `BUILD-PLAN.md`).

Inputs: `BRIEF.md` (performance budget, keep list), `STORYBOARD.md`, `DESIGN.md`, `PROTOTYPE.md`,
and the decision matrix in Part B2 of the author's study (artifact "Sites com 3D, Parallax e
Animação sem Cara de IA Genérica").

## Where the work runs

The finished site renders in each visitor's browser in real time (WebGL). Nothing is rendered
offline: the neurons must stay clickable, so a pre-rendered video is ruled out. A machine with a
GPU matters for building and tuning: it shows real frame times, real bloom and depth of field, and
it can drive real phones for testing. The cloud session that wrote these plans only has software
rendering, so the build moves to the author's machine.

## Proposed stack

| Concern | Proposal | Why | Alternative |
|---|---|---|---|
| Site generator | **Astro**, static output | Content is plain HTML at build time: the LCP element is text, everything reads without JS or WebGL, and SEO works. The 3D scene is one client-side island. Static output fits GitHub Pages now and Render later. | Vite multi-page with hand-written HTML |
| 3D | **Three.js**, `WebGLRenderer`, exact version pinned at the start of the build | The scene needs no compute shaders, so WebGL 2 avoids the WebGPU/TSL API churn noted in the study. Already validated by the prototype. | `WebGPURenderer` only if a later effect needs it |
| Framework for the scene | **None** (vanilla modules) | No React state to manage; less JS. | React Three Fiber v9 |
| Post-processing | Three's `EffectComposer` with selective bloom (bloom layer), `BokehPass` on the high tier, `OutputPass` | Validated in the prototype; selective bloom keeps the background dark (realism note 1). | pmndrs `postprocessing`, evaluated in the spike |
| Scroll | **Native scroll**, a CSS `position: sticky` stage and a `requestAnimationFrame` loop that maps `scrollY` to progress | Validated in the prototype, zero dependencies, never takes over the scroll. | GSAP ScrollTrigger if the spike shows jank or a timeline becomes necessary |
| Smooth scroll | **None** | Native scroll is a rule of the brief. | - |
| Small reveals outside the 3D | CSS only, used sparingly | One orchestrated moment per screen (`DESIGN.md`). | - |
| Fonts | Newsreader and Archivo **self-hosted** (`@fontsource`, Latin subset, `woff2`, preload of the two text weights) | No third-party font request before LCP. | Google Fonts |
| Content | Astro content files (Markdown/JSON) for section copy and the neuron catalog | Copy is edited without touching scene code. | Inline in components |
| Hosting | GitHub Pages deployed by a GitHub Actions workflow (build, then `deploy-pages`) | The site is already on Pages; Actions replaces the "serve `docs/` from the branch" setting. | Render, as a separate later project |

## Where the source lives (decided: option B)

`CLAUDE.md` makes `docs/` the only place where Brazilian Portuguese is allowed, because it is the
public website. The site copy stays in Portuguese, so the source has to fit that rule:

- **Option A: the Astro project lives in `docs/`.** Code and comments in English, copy
  in Portuguese, all inside the folder the exception already covers. The Pages source switches from
  "branch, `/docs`" to "GitHub Actions". `CLAUDE.md` needs at most a wording touch ("`docs/` holds
  the source of the public website").
- **Option B (chosen by the author): the Astro project lives in `site/`** next to these plans. The
  language exception in `CLAUDE.md` must be extended to the site's copy in `site/` before any
  Portuguese file is added there.

The planning documents (`BRIEF.md` to `BUILD-PLAN.md`) stay in `site/` in English either way.

## Behaviors carried over from the current site

All of these exist in `docs/index.html` today and are kept (`BRIEF.md`):

| Feature | Current implementation | Keep exactly |
|---|---|---|
| Analytics | Microsoft Clarity loaded only after consent; `CLARITY_ID = "zgbfctcwco"`; choice in `localStorage` key `lb-analytics`; footer button reopens the choice; `clarity("consent")`; custom events through `metric()` | The ID, the key and its values, so stored choices still load |
| Repository numbers | Clones from `traffic.json` on the `traffic-data` branch (written daily by `.github/workflows/traffic-stats.yml`); stars from the GitHub API with `traffic.json` as fallback; open issues from the search API; each item shows only when it loads | Same sources and fallbacks |
| Testimonials | `docs/testimonials.json`, read at runtime; the GitHub login fills the name and avatar | The file and its schema |
| Testimonial form | Posts to a Google Apps Script web app (`.github/scripts/testimonials-sheet.gs`) with `Content-Type: text/plain`; includes the publication consent | The endpoint and payload fields |

## Quality tiers

The scene picks a tier at start and steps down if the first 60 frames run slow.

| Tier | Who | Scene |
|---|---|---|
| High | Desktop with a dedicated GPU | All neurons, ambient firing, selective bloom at full resolution, depth of field, device pixel ratio up to 1.5 |
| Medium | Laptops with integrated GPUs, tablets | All key neurons, about 60% of the others, bloom at half resolution, no depth of field |
| Low | Phones | About 40% of the neurons, no bloom (pre-blurred glow sprites instead), shorter flight, pixel ratio 1 |
| None | No WebGL, or Save-Data | A still poster of the network and the clickable HTML list of documents; the chat and the answer work as HTML |

Reduced motion is independent of the tier: cuts instead of camera moves, still steps advanced by
scroll, no ambient firing.

## Spike that closes stage 7

Done on the author's machine before the full build:

1. Create the Astro project in the chosen location and port the prototype scene as an island.
2. Measure, with Chrome DevTools performance traces:
   - frame time on the desktop (target p95 ≤ 16.7 ms);
   - frame time on a mid-range Android phone (target ≤ 33 ms) and an iPhone at least three years
     old, in the tier each one picks;
   - that the LCP element is the chat heading text, not the canvas.
3. Approve or adjust the stack table above with the numbers.

## Pending

1. The spike above.
2. Extending the language exception in `CLAUDE.md` to `site/` (option B).
