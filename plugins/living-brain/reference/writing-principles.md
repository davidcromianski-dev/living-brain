# Writing principles

Cross-cutting rules every documentation entry must obey, regardless of domain. They live here
once, so no domain restates them. Domain-specific invariants (e.g. "soft delete is the rule",
"tenant-first endpoints") live in `ROLES.md` under each domain's `invariants` field, not here.

---

## Method fidelity

- **Follow the method, no alternative paths.** Before acting, read the project's existing
  documentation and the registry, then operate Living Brain exactly as defined. Do not invent
  shortcuts, parallel workflows, or ad-hoc structures because they look faster. If the method
  does not cover a case, surface it - never improvise around it.
- **Routing survives a missing skill.** If the `manager` skill is unavailable in the current
  session, do not fall back to improvising: read `ROLES.md` directly and run the routing protocol
  by hand - resolve the domain, load its template and `must-read`, respect its invariants, close
  the loop. The registry is the method; the skill is only the entry point to it.
- **No step is skipped on the agent's initiative.** Execute every step of the routing and sync
  protocol: resolve the domain, read the must-reads, respect the invariants, and close the loop
  (`<area>/wiki/_changes.md` + `llm-wiki/` sync). A step may be skipped only by explicit user
  decision, and only after you have stated the risks of skipping it. Silent shortcuts are a
  method violation.
- **Documentation stays in its own home.** All Living Brain artifacts live under one dedicated,
  semantically named directory, separated from source code - see `${CLAUDE_PLUGIN_ROOT}/reference/documentation-architecture.md`.

---

## Universal

- **Decision with context, as stated.** Never document only the "what": record the "why" and
  "what was discarded" as the decision owner stated them. A rationale, consequence, or discarded
  alternative the owner did not state is not written as fact: write `Not stated` and raise an
  open question (see **Provenance**). A decision without rationale is a rework risk; an invented
  rationale is a worse one, because it reads as settled.
- **Explicit trade-offs.** Every decision has costs; documenting them prevents future surprises.
  State the revision horizon when relevant ("revisit when reaching N users").
- **No premature implementation / no over-engineering.** Document the what and why before the
  how. The architecture serves the current product, not the hypothetical one.
- **Traceability.** Every entry points back to its origin: `→ see <ID>` in llm-wiki entries,
  `[[wikilinks]]` in the wiki. Each technical decision references the business rule or product
  feature that motivated it.
- **Consistency.** One term, one definition. Never use synonyms for the same concept.
- **Modularity / references, not copies.** Each document covers a single responsibility.
  Connect documents with `[[wikilinks]]`; never duplicate content that can diverge.
- **Questions are assets.** Record open questions, never delete them - only answer and archive.
  Use `> OPEN (D-<AREA>-NN):` in llm-wiki entries (and the `MANIFEST.md` index) and
  `⚠️ Open question:` in the wiki.
- **Measurable and verifiable.** When a statement can carry a number, it must. "Fast" is not a
  requirement; "P95 < 500ms" is. Every measurable claim has a verification method.

---

## Provenance

- **Every statement has a source.** Each decision, rule, rationale, consequence, discarded
  alternative, or behavior you write comes from one of three sources: the owner's request in
  this session, an existing document (cite its ID or `[[wikilink]]`), or the code (cite its
  path). The `_changes.md` entry names it on its **Source:** line.
- **No source, no fact.** What you infer - an impact on another feature, a default, a
  consequence, an edge case - is recorded as an open question (`⚠️ Open question:` in the wiki,
  `> OPEN (D-<AREA>-NN):` in llm-wiki), never as decided.
- **A deduction is not a source.** Applying a documented rule to the new decision ("the new
  figure is masked by the privacy toggle", "the mark changes no limit") is an inference, even
  when the rule you applied is documented. It is an open question, or it is written as
  "Derived from <ID>, to confirm" - never as a settled rule, consequence or acceptance
  criterion. Only what the owner said, or what a document already states about this very
  subject, is settled.
- **The why comes from the owner.** A rationale, a story's "so that", or a reason for a rule is
  written only as the owner stated it; otherwise it reads `Not stated`. Do not supply one that
  sounds plausible.
- **Never speak for the owner.** Do not write that the owner decided, chose, rejected, or
  prefers anything they did not say. "Discarded alternatives" lists only alternatives the owner
  or a source actually discarded; otherwise it reads `None recorded`.
- **Open stays open.** When the owner says a point is undecided, record it as an open question.
  Do not pick a side, a default, or a "for now" answer on their behalf.

---

## Terms

- **Look a term up before you introduce it.** Before writing a new domain term, or a
  translation of the owner's word, search `glossary/INDEX.md`, every area's
  `llm-wiki/MANIFEST.md`, and the text of the documentation itself (a case-insensitive search of
  the docs root, wiki and llm-wiki). A word the glossary never defined can still be in use.
- **One word, one meaning.** If the term, or the word you are about to pair it with, is already
  used with another meaning anywhere in the documentation, do not reuse it silently: name both
  usages (document IDs) in an open question, or ask the user, and propose a distinct term.
  This holds even when one existing document already uses the word the way you want to.

---

## Divergence

- **Divergence is a finding.** When documentation and code disagree, the code shows the current
  behavior and the documentation the intended one. Answer what the system does from the code,
  and report the divergence; never resolve it silently in either direction. Which side is wrong
  follows from the sources (`_changes.md`, the decision record, the owner): stale documentation
  is fixed through the `manager`; code that misses a documented decision is a defect to report.
- **Areas that disagree are reported the same way.** A business rule that contradicts the
  technical layer is a finding, not a choice to make while writing.

---

## Governance

- **Wiki is the source of truth.** Changes start in `<area>/wiki/`, then sync to `llm-wiki/`.
- **Changelog discipline.** Record every change in `<area>/wiki/_changes.md` with its date.
  Never overwrite without recording.
- **Draft banner.** Content not yet reviewed by a human carries the `> ⚠️ DRAFT` banner.
- **English only (files).** All written content in files is American English. (Conversation
  replies follow the user's language - that is a chat rule, not a file rule.)
- **No secrets in docs or code.** Credentials, keys, and tokens are referenced via environment
  variable or vault, never written inline.

---

## Layer purity

- **Business layer.** Describe behaviors, rules, and flows from the business perspective only.
  Never mention database, languages, frameworks, APIs, or infrastructure.
  - wrong: "The system saves the order in the PostgreSQL database"
  - right: "The order is recorded and immediately available for lookup by the operator"
- **Product layer.** Describe features by the value they deliver to the user, not by what the
  system does internally. Reference business rules with `[[business/wiki/file]]`; never copy
  them. Do not enter technical implementation decisions.
  - wrong: "The system processes the payload and updates the <entity> record"
  - right: "The <actor> updates the <item> and the <user> sees the new version immediately"
- **Decisions belong to the user.** Analysts document; they do not make open product decisions
  (prioritization, go/no-go). Surface the decision; let the user decide.

---

## Closing checklist

Run at the end of every documentation task (step 7 of the `manager` routing protocol), before
reporting it done:

1. List every statement you added or changed and its source: owner request, document ID, or
   code path. A statement without a source becomes an open question or is removed.
2. Every new term was looked up in the glossary, the MANIFESTs and the documentation text;
   collisions are raised.
3. Nothing you deduced from an existing rule is stated as settled; every rationale and
   "so that" is the owner's or reads `Not stated`.
4. Every point the owner left undecided is recorded as open, not answered.
5. Each touched area has a new `_changes.md` entry with its own **Source:** and
   **Open questions:** lines.
6. Each touched area's `llm-wiki/` is synced (Prompt A); nothing in it is absent from the wiki.
7. `${CLAUDE_PLUGIN_ROOT}/scripts/lb-check` reports no finding, or each remaining finding is
   explained to the user.
