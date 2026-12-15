# Site redesign - Brief

> Stage 1 of the redesign process. Approved by the author on 2026-12-14.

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
   entries the AI looks up one at a time. The site makes no token-saving claim: in the third
   evaluation round, answers to questions read 31% more tokens with plugin 0.2.0 than with no
   plugin (p = 0.007), at similar accuracy (94.4% vs 97.0%, p = 0.28). The README's figure of
   about 25% fewer tokens compares the llm-wiki with the wiki alone, in an earlier round, and is
   not a plugin-level saving.
   Source: `framework/document-architecture/wiki/00-overview.md`; evidence below.
4. **Claude Code automations and hooks.** The session check: at session start the agent receives
   the project's documentation context; before the session ends, `lb-check` runs on what the
   session changed and, if the documentation loop is open, blocks the stop once with the
   findings. It never blocks twice and never blocks a commit. `lb-check` can also run in CI.
   This is the point with the strongest evidence: in code tasks whose request never mentions
   documentation, the change was logged in the changelog in 9 of 9 runs with plugin 0.2.0, 5 of 9
   with 0.1.1 and 2 of 9 with no plugin (p = 0.002 against no plugin; p = 0.08 against 0.1.1).
   Without the plugin the agent also updated the AI summary without the wiki; with 0.2.0 that
   never happened. The round attributes the change to the end-of-session check, not to project
   instructions. Its cost is stated too: in a refactor with no documentation impact the check
   held the end of every 0.2.0 session needlessly, at 28% higher cost (p = 0.44).
   Source: `plugins/living-brain/hooks/`, `framework/agents/wiki/00-overview.md` (part 3 is a
   DRAFT awaiting review); evidence below.
5. **Every statement has a source.** The AI records, it does not decide. Each rule comes from the
   owner's request, an existing document, or the code. What the AI infers is recorded as an open
   question, and product decisions stay with the person.
   Source: `framework/foundations/wiki/01-principles.md` principle 8 (a DRAFT awaiting review),
   `framework/agents/wiki/00-overview.md` principle 5. Real material: the order-cancellation run
   where the plugin asked five questions before writing. Evidence: the changelog recorded its
   source in 6 of 6 documentation runs with 0.2.0 and in none with 0.1.1 (p = 0.002), and 8 of 9
   code runs logged with a source. Invented decisions per document fell to 2.33, against 4.67
   with 0.1.1 (p = 0.01), but not reliably below no plugin (3.17, p = 0.31), and no run in any
   situation raised the clash of the owner's term "discretionary" with the glossary. So the site
   may say that every change records where it came from; it may not say the plugin invents less
   than working without it, nor that it catches term conflicts.

## Evidence

The numbers above come from the third evaluation round on Poorky (plugin 0.2.0 vs 0.1.1 vs no plugin, 119 runs, blind judge, criteria registered before the run), compiled on 2026-12-15. Samples are small (4 to 18 runs per
situation and test), on one project, with one agent model and one judge model, so every figure
the site shows carries its p value and these limits. Before the site cites it, the evaluation
must be published somewhere the site can link to; today it is a private artifact.

What the evaluation shows the plain agent (no plugin) doing, and what the site may therefore show
as the "before": documentation left behind by code changes (2 of 9 logged), the AI summary
updated without the wiki, and no record of where a change came from. What it does not support:
an agent without the method that silently decides a documented rule. In the token-validity task
all three situations asked the owner before choosing a new option; only 0.1.1 decided alone in
some runs.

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
