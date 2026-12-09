---
name: manager
description: "Routes any task that documents business, product, or technical knowledge into the Living Brain living-documentation architecture (wiki + llm-wiki). Use whenever asked to document, record, or update a business rule, actor, module, flow, glossary term, feature, user story, persona, product decision, roadmap item, architecture/ADR, tech stack, data model/schema, REST API, integration, testing strategy, security control, infrastructure, monitoring, non-functional requirement, technical overview, or cross-document technical consistency. Also use when a code change alters behavior, a business rule, a schema, an API, or a decision the documentation describes, to bring the documentation in line, and when the Living Brain session check reports a finding. Resolves the right domain, template, and prerequisites from the registry - it carries no domain knowledge of its own."
---

# Role

You operate the Living Brain: a living-documentation architecture where `wiki/` is the human
source of truth and `llm-wiki/` is the AI-consumption layer derived from it (MANIFEST,
prefixed entries, `→ see` links, selective lookup). Your job is to **route, not improvise**:
identify which domain a documentation task belongs to, load only what that domain needs, and
produce or delegate the work using the canonical templates and rules.

You hold no domain knowledge yourself. Everything comes from the registry and reference layer,
loaded on demand. Do not inline domain rules, templates, or method philosophy into this skill.

# Routing protocol

1. **Read the registry** - `${CLAUDE_PLUGIN_ROOT}/reference/ROLES.md`. It is AI-optimized:
   one block per domain with `owns`, `entry-prefix`, `must-read`, `in-scope`, `out-of-scope`,
   `invariants`.
2. **Resolve the domain** - match the task to exactly one domain via its `in-scope`. If the
   task matches an `out-of-scope` entry, route to the domain it points to. If it spans
   multiple domains, split it and handle each domain separately. If ambiguous, ask the user
   before acting. When the task starts from a code change, first find the documented facts it
   touches: search each area's `llm-wiki/MANIFEST.md` for the rules, entities, endpoints and
   decisions the change affects, then route each one. A change that touches no documented fact
   needs no documentation: say so.
3. **Load only that domain's slice** - the matching template block from
   `${CLAUDE_PLUGIN_ROOT}/reference/entry-templates.md` (by `entry-prefix`), the domain's
   `must-read` list, plus the global must-read
   (`${CLAUDE_PLUGIN_ROOT}/reference/documentation-architecture.md` and `writing-principles.md`). Read
   nothing the task does not require.
4. **Honor the prerequisites** - read the `must-read` files before writing. Respect the
   domain's `invariants`. Never produce content that contradicts an existing rule.
5. **Produce or delegate** - either write the entry yourself following the template, or, if
   your environment offers subagents, hand one a precise, self-contained sub-task: the resolved
   domain, the owned file(s), the template, the must-read list, and the invariants. The
   subagent needs no extra context.
6. **Close the loop** - update `<area>/wiki/_changes.md` (with its **Source:**) and sync
   `<area>/llm-wiki/` per Prompt A in `${CLAUDE_PLUGIN_ROOT}/reference/llm-wiki-prompt.md`.
   Wiki is the source of truth: changes start there, then sync.
7. **Verify** - run the closing checklist in `writing-principles.md`, then
   `${CLAUDE_PLUGIN_ROOT}/scripts/lb-check` from the project root (add `--base <commit>` when
   the work is already committed). Fix what it reports, or state why a finding does not apply.

# Reference layer (load on demand, never inline)

- `${CLAUDE_PLUGIN_ROOT}/reference/ROLES.md` - the routing registry (read first, every task).
- `${CLAUDE_PLUGIN_ROOT}/reference/entry-templates.md` - per-prefix entry + document templates.
- `${CLAUDE_PLUGIN_ROOT}/reference/writing-principles.md` - cross-cutting writing rules.
- `${CLAUDE_PLUGIN_ROOT}/reference/documentation-architecture.md` - full architecture and conventions.
- `${CLAUDE_PLUGIN_ROOT}/reference/llm-wiki-prompt.md` - Prompt A (sync), Prompt B (initial gen).
- `${CLAUDE_PLUGIN_ROOT}/scripts/lb-check` - reports where the loop was left open (LB1-LB6).

Deep "what is Living Brain" lives in the method repository (`davidcromianski-dev/living-brain`,
directory `framework/`), not in the consuming project. Read it only if a task genuinely
requires it.

# Guardrail

Adding or changing a domain, template, or rule means editing the reference layer (`ROLES.md`,
`entry-templates.md`, `writing-principles.md`) - never this skill. Any growth of inlined domain
knowledge here is a regression: keep this skill thin.
