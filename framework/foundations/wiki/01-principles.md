---
tags: [living-brain, foundations, principles]
version: 0.3
date: 2026-12
---

# Living Brain Principles

> The fundamental values that guide all method decisions.

---

## Principle 1 - Documentation as absolute truth

No feature, fix, or change exists in the system without first existing in the documentation. Documentation does not describe code - code is the implementation of documentation.

If there is a conflict between documentation and code, documentation wins. Code is adjusted.

> ⚠️ DRAFT - Added with plugin 0.2.0. Awaiting human review.

"Wins" does not mean the agent pretends the code already follows it. Asked what the system does,
the agent answers from the code and reports the divergence; which side gets corrected follows
from the sources, and stale documentation is corrected like any other change.

---

## Principle 2 - No progress without a record

Every product advancement passes through documentation. This includes:
- New features
- Bug fixes
- Business rule changes
- Technical decisions
- Architecture adjustments

The record is not bureaucracy - it is what keeps the brain alive.

---

## Principle 3 - Prior documentation is a prerequisite for new documentation

No documentation is written from a blank slate. Every task is routed to the domain it belongs to, and the rules already recorded for that domain are read **before** the new content is written. Content that contradicts an existing rule is not produced; the contradiction is raised instead.

This check runs once per task, at the moment of writing. It scales with the task: a one-line business rule costs one short read, a full technical specification costs more.

→ see [pipeline](../../pipeline/wiki/00-overview.md) for the mechanism

---

## Principle 4 - No publishing without documentation

Code is not published without its documentation being current. This holds as **team discipline**, not as an automated gate: nothing in the method blocks a commit or a publish, and it does not claim to.

> ⚠️ DRAFT - Updated with plugin 0.2.0. Awaiting human review.

Since plugin 0.2.0 the discipline has a reminder: a session check in Claude Code asks the agent, before a session ends, to close the documentation loop on what the session changed, and `lb-check` can run in CI. The agent can still finish by saying why a finding does not apply, and neither stops a commit unless a team wires it to.

The principle is worth stating precisely because it is unenforced. A team that adopts it decides to hold it; a team that presents it as automatic teaches everyone that the method's rules can be ignored.

---

## Principle 5 - Sustainable growth over initial speed

Living Brain is intentionally slower at the start. The return comes in the medium and long term: solid foundation, less rework, always-contextualized agents, reliable deliveries.

> "We don't start at a sprint - we ensure a solid structure for exponential growth."

---

## Principle 6 - Tokens are resources, not infinite

The documentation architecture is designed for efficient LLM consumption. Dense, atomic, addressable documentation avoids loading unnecessary context. Each agent loads only what it needs for its task.

---

## Principle 7 - Fidelity to the method

The agent reads the existing documentation and follows Living Brain exactly as defined. It does not take alternative paths, invent parallel workflows, or improvise shortcuts because they seem faster. When the method does not cover a case, the agent surfaces it instead of working around it.

This fidelity has a structural consequence: all documentation produced by the method lives in a single dedicated, semantically named directory (for example `docs/`, `living-brain/`, `.living-brain/`), separated from the source code - never interleaved with it.

---

## Principle 8 - Every statement has a source

> ⚠️ DRAFT - Added with plugin 0.2.0. Awaiting human review.

Each decision, rule, rationale, consequence, or discarded alternative in the documentation comes from the owner's request, an existing document, or the code. What the agent infers is recorded as an open question, never as decided, and nothing is attributed to the owner that the owner did not say. A gap the owner left open stays open.

An evaluation of plugin 0.1.1 found agents, with and without the plugin, filling every slot of a decision template: alternatives "rejected by the owner" that were never discussed, and consequences nobody asked for. A template slot is a prompt to look for a source, not to supply one.

> ⚠️ DRAFT - Updated with plugin 0.2.1. Awaiting human review.

Applying a documented rule to a new decision is itself an inference: the rule has a source, the conclusion drawn for the new case does not. The evaluation of plugin 0.2.0 found most of the remaining invented statements were of this kind ("the new figure is masked by the privacy toggle", "the mark changes no limit"), plus the "so that" of a user story written when the owner gave no reason. Both are open questions or `Not stated` until the owner confirms them.

---

