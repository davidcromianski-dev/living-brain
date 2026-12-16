# Change History - Foundations

> Changelog for this area. Linked to [[INDEX|wiki of this area]]; each entry references the affected documents as `[[wikilinks]]` to appear in the Obsidian graph.

---

## [2026-12-16] A deduction from a documented rule is not a source

**Context:** The evaluation of plugin 0.2.0 (battery 3) found 2.3 invented statements per
documentation task with the plugin; most applied an existing rule to the new decision and wrote
the result as settled, and two runs supplied a user story's "so that" the owner never gave.
**What changed:**
- [[01-principles]]: Principle 8 - a conclusion drawn by applying a documented rule to a new
  decision is an inference (open question), and a rationale or "so that" the owner did not give
  reads `Not stated`
**Source:** evaluation of plugin 0.2.0 (battery 3, 2026-12-14); owner's choice of changes,
2026-12-16
**Open questions:** none
**Affected documents:** [[01-principles]]

## [2026-12-09] Principle 8 added; Principles 1 and 4 clarified for plugin 0.2.0

**Context:** An evaluation of plugin 0.1.1 found agents recording decisions, rationales, and
discarded alternatives nobody had stated, with and without the plugin; and the plugin now ships
a session check, which Principle 4 described as absent.
**What changed:**
- [[01-principles]]: Principle 8 - every statement has a source; inferences are open questions
- [[01-principles]]: Principle 1 - asked what the system does, the agent answers from the code
  and reports the divergence; which side is corrected follows from the sources
- [[INDEX]]: the principles count is now 8
- [[01-principles]]: Principle 4 - the session check is a reminder, not a gate; nothing blocks a
  commit or a publish
**Source:** evaluation of plugin 0.1.1 (batteries 2 and 2b, 238 runs); owner request to refactor
the plugin, 2026-12-09
**Open questions:** none
**Affected documents:** [[01-principles]], [[INDEX]]

## [2026-08-24] Foundations aligned with the mechanism that exists

**Context:** Simplification round 1, decisions DEC-01, DEC-02 and DEC-12. The foundations sold a
nine-agent blocking pipeline and hook/CI enforcement, neither of which the method implements.
**What changed:**
- [[00-overview]]: pillar 2 is no longer "Specialist agent pipeline"; it names the per-task check
  the routing skill performs. "When coding can start" no longer conditions code on approval by
  all pipeline agents - readiness is the team's judgment, and the absence of an automated gate is
  stated outright
- [[01-principles]]: Principle 3 now states the real prerequisite (read the domain's prior
  documentation before writing, refuse content that contradicts it) instead of pipeline
  traversal; Principle 4 no longer claims enforcement by hooks and CI/CD, and says why an
  unenforced rule must be labeled as such; Principle 6 (periodic agents) removed with the
  automation area; the remaining principles renumbered, and the count in [[INDEX]] corrected
  from 8 to 7
- [[02-comparison]]: the blocking row, the idea-validation row and the positioning paragraph
  describe the real mechanism; "Agent pipeline with blocking power" and "Automated periodic
  verification" are out of the invention list; the DevOps line no longer claims continuous
  verification
**Affected documents:** [[00-overview]], [[01-principles]], [[02-comparison]], [[INDEX]]

## [2026-06-16] - Method fidelity and explicit skip rule in [[01-principles]]

**Context:** The method must be followed exactly, with no alternative paths; pipeline steps must not be skipped silently; and documentation must live separated from code.
**What changed:**
- Principle 3: a required stage is never skipped on the agent's initiative; it may be skipped only by explicit user decision, after the agent states the risks, and the decision is recorded
- Added Principle 8 (Fidelity to the method): read existing docs and follow Living Brain as defined, no alternative paths; documentation lives in a single dedicated, semantically named directory separated from code
- Updated [[INDEX]]: the principle count was still "7" after Principle 8 was added
**Affected documents:** [[01-principles]], [[INDEX]]

## [2026-05-30] - Human review of [[02-comparison]]

**Context:** Human review session. Open question D-04 resolved.
**What changed:**
- Removed DRAFT banner
- Added "Living Brain vs Pair Programming with AI" section: broader scope across all product areas, LLM-optimized knowledge, reduced hallucination risk, persistent context
- XP comparison explicitly out of scope

## [2026-05-30] - Human review of [[01-principles]]

**Context:** Human review session. Open question D-03 resolved.
**What changed:**
- Removed DRAFT banner
- Principle 3: pipelines adapted per scenario (hotfix/bugfix/improvement), each with its own validations
- Principle 4: renamed and strengthened - publishing without documentation is blocked by hooks and CI/CD

## [2026-05-30] - Human review of [[00-overview]]

**Context:** First human review session. Open questions D-01 and D-02 resolved.
**What changed:**
- Removed DRAFT banner
- Clarified target audience: all team sizes, primary focus on Product, Engineers, and Software Architects
- Replaced open questions with resolved content
- Added "When coding can start" section: all pipeline agents must approve

## [2026-04-21] - Initial creation by AI

**Context:** First documentation of the method, extracted from an interview with the author via Claude Code.
**What was created:** [[00-overview]], [[01-principles]], [[02-comparison]]
**Status:** Draft - awaiting human review
