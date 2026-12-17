---
tags: [living-brain, agents, vision]
version: 1.2
date: 2026-12
---

# Agents - Overview

> How Living Brain produces and maintains its documentation: one routing skill reading a registry
> of domains, and a session check that puts the method to work without being asked.

---

## The model

Living Brain does not maintain its own roster of specialist personas. Producing documentation
rests on three parts:

1. **The routing skill (`living-brain:manager`)** - the single entry point. It matches a
   documentation task, resolves which domain it belongs to, loads that domain's template and
   prerequisites, and writes the entry.
2. **The registry (`reference/ROLES.md`)** - the source of truth for routing. One block per
   domain describes the roles it owns, the entry prefix it produces, what to read first, its
   in/out scope, and its invariants.
3. **The session check (plugin hooks + `lb-check`)** - the part that does not wait for the model
   to decide. At session start it gives the agent the project's documentation context; before
   the session ends it checks what changed and, if the documentation loop is open, asks the
   agent once to close it.

> ⚠️ DRAFT - Part 3 added with plugin 0.2.0. Awaiting human review.

Why the third part exists: a skill runs only when the model chooses to call it. An evaluation of
plugin 0.1.1 found that it was called on tasks that asked for documentation in so many words,
and almost never otherwise: answering questions, reading stale documentation, or implementing a
feature. The promise of living documentation lives in exactly those other tasks, so the method
cannot depend on that choice alone. The session check is not a publish gate: it never blocks a
commit, and the agent can always finish by saying why a finding does not apply.

> ⚠️ DRAFT - Updated with plugin 0.2.1. Awaiting human review.

Code changed with no documentation is a notice for the user, not a request to the agent. In the
evaluation of plugin 0.2.0, that request stopped the agent only on refactors with nothing to
document, while on feature work the agent had already called the skill on its own. At session
start the agent is told to start from the documentation, to confirm in the code any statement
about how the system behaves now (a rule, limit, status, error or flow), and to take the why of a
decision from the documentation alone. Telling it to answer from the code (plugin 0.2.0) made it
read code on questions about why; telling it to open the code only for an exact value (the first
cut of 0.2.1) made it repeat stale documentation, because an entry that states the value looks
like the answer. Confirming every behavior statement in the code then cost about half again as
many tokens as having no plugin, because the agent looked for the code one search at a time and
every step rereads the whole context; so the context also asks it to search the documentation
and the code in the same step and answer in as few steps as possible.

A role is a responsibility with a default file, not the file itself. An adopting project can bind
a role to the path it actually uses, or declare it absent, without editing the registry. That is
what lets one registry serve projects whose directory layouts do not match.

The durable knowledge of a domain (ownership, prefix, prerequisites, writing invariants) lives
in the registry, not in a persona. Any generic agent becomes a competent specialist by reading
the relevant registry block. That is the whole point: the specialist is a block of data, not a
resident personality.

### Subagents are an option, not a component

The manager can hand a resolved task to a subagent instead of writing it itself - the domain, the
owned files, the template, the must-read list and the invariants are enough to make the sub-task
self-contained. The manager names no provider of subagents: it uses one if the environment offers
it.

> ⚠️ DRAFT - Updated with plugin 0.2.0. Awaiting human review.

The method no longer points at the superpowers plugin for this. In the evaluation of plugin
0.1.1, sessions with superpowers installed never invoked one of its skills, so it showed no
measured effect on Living Brain.

This is a choice about where the work runs, not a part of the model. Living Brain works with the
manager writing directly, and nothing in the method depends on subagents being available.

---

## Domains

The registry defines the domains, what each one owns, and the prefixes it produces.

**`plugins/living-brain/reference/ROLES.md` is the single source for that data.** It is not
restated here, and it is not restated anywhere else: a second copy is a copy that will disagree
with the first one, and the manager reads the registry, not this page.

This page describes the *model*; the registry holds the *contents*.

---

## Principles

1. **One routing surface** - tasks enter through `manager`; there is no per-domain skill to
   pick by hand.
2. **Knowledge in the registry** - domains are data (`ROLES.md`), not personas. Adding or
   changing a domain means editing the registry.
3. **Selective loading** - the manager reads only the slice a task needs (the domain block,
   its template, its prerequisites), never the whole method.
4. **Explicit scope and redirection** - each domain declares its in-scope and the domain that
   owns each out-of-scope request.
5. **The method documents, it does not decide** - open product and scope decisions belong to
   the human; the model records the what and the why.
6. **The registry is not a self-service guide** - `ROLES.md` is routing data for `manager`, not
   a manual a human follows to write an entry by hand. All documentation writes go through
   `manager`, including when a human is operating Claude Code directly, so template and
   invariant compliance is never left to memory.
7. **Routing is single-project** - a task resolves and writes within one product repository at a
   time. A demand that genuinely affects more than one product is split into one routed task per
   project; `manager` never writes across repository boundaries in a single task.

---
