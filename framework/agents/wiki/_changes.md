# Change History - Agents

> Changelog for this area. Linked to [[INDEX|wiki of this area]]; each entry references the affected documents as `[[wikilinks]]` to appear in the Obsidian graph.

---

## [2026-12-17] Consultation in as few steps as possible

**Context:** A fifth evaluation (42 runs) measured the rule that confirms behavior statements in
the code. It followed the code and flagged stale documentation in 15 of 15 answers, but questions
read 52% more tokens than with no plugin: answers took 4.9 steps against 3.5, mostly finding the
code one search at a time, and every step rereads the whole context.
**What changed:**
- [[00-overview]]: the session-start context asks the agent to search the documentation and the
  code in the same step, read the hits together and answer in as few steps as possible
**Source:** evaluation of plugin 0.2.1 (battery 5, 2026-12-17); owner's request to reduce the
token cost before release, 2026-12-17
**Open questions:** none
**Affected documents:** [[00-overview]]

## [2026-12-16] Behavior statements are confirmed in the code

**Context:** A fourth evaluation (48 runs) measured the first cut of plugin 0.2.1. With "open the
code only when the answer depends on an exact value", 6 of 15 answers on planted stale
documentation repeated the wrong rule without opening the code, against 0 of 15 with plugin
0.2.0: the entry stated the value, so it looked like the answer.
**What changed:**
- [[00-overview]]: the session-start context tells the agent to start from the documentation,
  confirm in the code any statement about how the system behaves now (a rule, limit, status,
  error or flow), and take the why of a decision from the documentation alone
**Source:** evaluation of the first cut of plugin 0.2.1 (battery 4, 2026-12-16); owner's request
to adjust the rule before release, 2026-12-16
**Open questions:** none
**Affected documents:** [[00-overview]]

## [2026-12-16] Code without documentation is a notice; documentation is read first

**Context:** A third evaluation (119 runs) compared plugin 0.2.0 with plugin 0.1.1 and with no
plugin. The request to the agent when code changed with no documentation (LB5) fired 4 times, all
on a refactor that had nothing to document, and raised its cost 28%; on feature work the agent
had called the `manager` on its own in 9 of 9 runs. The session-start sentence "answer from the
code" made questions read 31% more tokens, with the same accuracy.
**What changed:**
- [[00-overview]]: code changed with no documentation is a notice shown to the user and never
  stops the agent; the session-start context tells the agent to answer from the documentation
  first and open the code only for an exact value, limit, status or error, or a subject no entry
  covers
**Source:** evaluation of plugin 0.2.0 (battery 3, 2026-12-14); owner's choice of changes,
2026-12-16
**Open questions:** none
**Affected documents:** [[00-overview]]

## [2026-12-09] Session check added as the third part of the model

**Context:** An evaluation of plugin 0.1.1 on an adopting project found that the `manager` skill
ran only on tasks that explicitly asked for documentation. In questions, stale-documentation
checks, and feature work it was almost never called, so the documentation loop was left open
after code changes and nothing in the method noticed. Sessions with superpowers installed never
invoked one of its skills.
**What changed:**
- [[00-overview]]: the model has three parts; the session check (plugin hooks + `lb-check`) gives
  each session the documentation context and asks the agent to close the loop before it ends. It
  is not a publish gate
- [[00-overview]]: subagent isolation no longer points at superpowers; the manager uses a
  subagent only if the environment offers one
**Source:** evaluation of plugin 0.1.1 (batteries 2 and 2b, 238 runs); owner request to refactor
the plugin, 2026-12-09
**Open questions:** none
**Affected documents:** [[00-overview]]

## [2026-11-18] Subagent isolation points at the public superpowers plugin

**Context:** Public release. The page named a private fork of superpowers as the source of
subagent isolation. The fork carried no changes of its own, and a public reader cannot install a
private repository.
**What changed:**
- [[00-overview]]: the subsection names the public `obra/superpowers` plugin as one way to get
  subagent isolation. Isolation stays optional; nothing else in the model changed
**Affected documents:** [[00-overview]]

## [2026-08-24] Ownership described as roles, not files

**Context:** Simplification round 2, decision DEC-18. The registry stopped binding a domain to
literal paths: `owns` now declares roles with default files, which an adopting project can rebind
or mark absent through its own overlay. This page still described a domain as owning files, which
was the description of the registry as it was before round 2.
**What changed:**
- [[00-overview]]: the registry is described as declaring the **roles** a domain owns, with a
  short statement of what a role is and why the indirection exists - one registry serving projects
  whose directory layouts do not match. The registry's contents are still not restated here
**Affected documents:** [[00-overview]]

## [2026-08-24] Registry is the single source; subagents become optional

**Context:** Simplification round 1, decisions DEC-11 and DEC-14. The page restated the registry's
domain data in a table, creating a second source that could drift from it, and presented
superpowers subagents as the third mandatory component of the model.
**What changed:**
- [[00-overview]]: the nine-domain table is removed. The page describes the model and names
  `plugins/living-brain/reference/ROLES.md` as the single source for domains, ownership and
  prefixes - no `owns` and no prefix is restated outside the registry
- [[00-overview]]: the model has two parts, not three. Subagents move to their own subsection as
  an option for where the work runs, with the method explicitly not depending on them
- [[INDEX]] and the area `INDEX.md` updated accordingly; the llm-wiki link is gone with the layer
**Affected documents:** [[00-overview]], [[INDEX]]

## [2026-08-24] Human review of [[00-overview]] (AGT-01)

**Context:** Human review session. Open questions D-12 and D-13 resolved.
**What changed:**
- Removed DRAFT banner; bumped version 0.2 -> 1.0
- Resolved D-12: the registry (`ROLES.md`) is routing data for `manager`, not a self-service
  guide. All documentation writes go through `manager`, even when a human is operating Claude
  Code directly, so template and invariant compliance is never left to memory
- Resolved D-13: routing is always single-project. A demand affecting more than one product is
  split into one routed task per project; `manager` never writes across repository boundaries
  in a single task
- Added both resolutions as Principles 6 and 7
**Affected documents:** [[00-overview]]

## [2026-06-10] - Rewrite to the routing model

**Context:** the method no longer ships specialist personas; documentation is produced by a
single routing skill backed by a domain registry, with execution delegated to subagents.
**What changed:** Before: [[00-overview]] described nine pipeline agents -> Now: it describes
the `manager` routing skill, the nine documentation domains in `ROLES.md`, and the principles
of the model. Updated [[INDEX]] and the llm-wiki manifest accordingly.
**Affected documents:** [[00-overview]], [[INDEX]]

## [2026-04-21] - Initial creation by AI

**Context:** First documentation of the agents, extracted from an interview with the author.
**What was created:** [[00-overview]]
**Status:** Draft - awaiting human review. Individual documents per agent not yet created.
