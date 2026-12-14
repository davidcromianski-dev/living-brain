# Site redesign - Brief

> ⚠️ DRAFT - Stage 1 of the redesign process. Awaiting the author's approval.

Process reference: the study "Sites com 3D, Parallax e Animação sem Cara de IA Genérica" (Dec 2026),
Part B. This brief is the output of stage B1.1.

---

## Goal

A visitor leaves the site **understanding the method**. Installing the plugin is a consequence of
that understanding, not the page's primary goal.

## Audience

Developers who use Claude Code, and vibe-coding enthusiasts.

## What the visitor must understand

1. **The inversion.** An idea is born, grows, and dies in the documentation before it becomes
   code. A bad idea dies during planning, where killing it is cheap.
   Source: `framework/foundations/wiki/00-overview.md`.
2. **Validation at write time.** Every request goes through four steps: the area is identified,
   what was already decided is read, a contradiction is refused, and the change is recorded. It
   happens once per task, with no queue and no ceremony.
   Source: `framework/pipeline/wiki/00-overview.md`.
3. **The two layers.** `wiki/` for people (the source of truth) and `llm-wiki/` with atomic
   entries the AI looks up one at a time, which saves tokens.
   Source: `framework/document-architecture/wiki/00-overview.md`.
4. **Claude Code automations and hooks.** The session check: at session start the agent receives
   the project's documentation context; before the session ends, `lb-check` runs on what the
   session changed and, if the documentation loop is open, blocks the stop once with the
   findings. It never blocks twice and never blocks a commit. `lb-check` can also run in CI.
   Source: `plugins/living-brain/hooks/`, `framework/agents/wiki/00-overview.md` (part 3 is a
   DRAFT awaiting review).
5. **Every statement has a source.** The AI records, it does not decide. Each rule comes from the
   owner's request, an existing document, or the code. What the AI infers is recorded as an open
   question, and product decisions stay with the person.
   Source: `framework/foundations/wiki/01-principles.md` principle 8 (a DRAFT awaiting review),
   `framework/agents/wiki/00-overview.md` principle 5. Real material: the order-cancellation run
   where the plugin asked five questions before writing.

## Form

3D, parallax, and interaction in service of the explanation. The visitor understands the method by
interacting with the site, or by watching its interactions flow.

## Must not look like

- A generic AI page.
- Simplistic.
- Confusing.

Diagnosis of the current site (checklist B3, Dec 2026), to avoid repeating:

- Centered hero with a pill badge and two buttons.
- A monospace uppercase eyebrow above every section heading.
- The same fade-up reveal in 8 of 10 sections.
- Scroll hijacking on desktop (one section per wheel gesture, hidden scrollbar).
- At least 9 high-impact motion moments competing for attention.
- A visual skeleton that would fit any developer-tool landing page if the logo were swapped.
- Auto-moving content with no pause control (marquee, hero card, carousel autoplay), against
  WCAG 2.2.2.

## Key message

Open. To be decided in stage 3 (directions).

## What stays

Nothing is fixed in content, structure, or visual identity. These features stay:

- Microsoft Clarity analytics behind the consent prompt.
- Live repository numbers (clones, stars, open issues).
- Testimonials from `testimonials.json`.
- The testimonial form posting to the Apps Script web app.

Language: site text in Brazilian Portuguese; code and comments in English (`CLAUDE.md`).

## Technical constraints

- A static site generator is acceptable.
- Responsive, designed desktop-first.
- Deadline: none.
- Hosting: migration to Render is a separate project, out of scope here.

## Performance and accessibility budget

Starting point: study section B4, to be refined in stage 7.

- Field Core Web Vitals at p75: LCP ≤ 2.5 s, INP ≤ 200 ms, CLS ≤ 0.1.
- The WebGL canvas is never the LCP element.
- Initial 3D payload (models + decoders) ≤ 3 MB; the rest loads lazily.
- Full content readable with JavaScript and WebGL disabled.
- Every motion has a `prefers-reduced-motion` state; native scroll is never taken over.

## Open questions

1. Points 4 and 5 rest on framework text marked DRAFT. The author reviews it before the site
   states it.
2. The mobile 3D experience level (same scene, lighter scene, or static fallback). Stage 7.
3. Whether the new site's source moves out of `docs/`. The language exception in `CLAUDE.md`
   covers `docs/` only.
