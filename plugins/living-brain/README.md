# Living Brain plugin

The Living Brain method, packaged as a Claude Code plugin so any project can install it
without copying the method into its repository. The plugin ships a single thin routing skill,
a reference layer, and a session check that runs on its own, so the method needs no
instructions in the adopting project.

It runs in Claude Code only (CLI, desktop app, IDE extensions, or claude.ai/code). The regular
Claude chat cannot load plugins.

## What ships here

### Skill

| Skill | Role |
|-------|------|
| `manager` | Single routing entry point. Matches any documentation task, including one a code change makes necessary, resolves the target domain from `reference/ROLES.md`, loads only that domain's template + prerequisites, writes the entry itself or hands a self-contained sub-task to a subagent, then verifies the result. Holds no domain knowledge of its own. |

When installed, the skill is namespaced as `living-brain:manager`.

### Reference layer (`reference/`)

The durable substance of the method, read on demand (never inlined into the skill):

- `ROLES.md` - AI-optimized routing registry: one block per domain with `owns`,
  `entry-prefix`, `must-read`, `in-scope`, `out-of-scope`, `invariants`. It is the single
  source for which domains exist and which entry prefixes each one owns.
- `entry-templates.md` - canonical structure for each entry prefix, plus the changelog and
  wiki-document templates.
- `area-templates.md` - the structure of an area: `wiki/` and `llm-wiki/` skeletons, including
  `INDEX.md`, `_changes.md`, `MANIFEST.md` and `USAGE.md`.
- `writing-principles.md` - deduplicated cross-cutting writing rules.
- `documentation-architecture.md` - the full documentation architecture and conventions.
- `llm-wiki-prompt.md` - Prompt A (maintenance/sync) and Prompt B (initial generation).

The registry and the templates are data. Adding a domain, a prefix, or a rule means editing
the reference layer, never writing a new skill.

### Session check (`hooks/`, `scripts/`)

A skill only runs when the model decides to call it, and an evaluation showed that it rarely
does outside tasks that ask, in so many words, for documentation. The session check makes the
method act without that decision. It runs only in projects that use Living Brain (a
`.living-brain.yml`, or an area wiki under the docs root) and stays silent anywhere else.

| Part | What it does |
|---|---|
| `hooks/session-start` | Records the commit the session started from and gives the agent a short context: where the documentation lives, to search it and the code in the same step and answer in as few steps as possible, that a statement about current behavior (a rule, limit, status, error or flow) must agree with the code while the why of a decision comes from the documentation alone, that code wins over documentation on current behavior and a disagreement is reported, and that documentation changes go through `living-brain:manager`. |
| `hooks/stop` | Runs `lb-check` on everything the session changed. If the loop is open, it blocks the stop once with the findings as the reason. The next stop goes through, and the same findings never block twice, so the agent can always finish by saying why a finding does not apply. A notice alone (LB5) never blocks: it is shown to the user once. |
| `scripts/lb-check` | The check itself, usable on its own and in CI (`lb-check --base origin/main`). |
| `hooks/run-hook.cmd` | Runs the hook scripts with bash on macOS, Linux and Windows (Git Bash). |

`lb-check` findings:

| Code | Finding |
|---|---|
| LB1 | An area's wiki changed but its `wiki/_changes.md` did not |
| LB2 | A new `_changes.md` entry has no line that starts with **Source:** |
| LB3 | An area's wiki changed but its `llm-wiki/` did not |
| LB4 | An area's `llm-wiki/` changed (other than `USAGE.md`) but its wiki did not |
| LB5 | Notice, not a finding: code changed but no documentation did. Shown to the user, never blocks, exit status 0 |
| LB6 | Documentation changed without the `living-brain:manager` skill (from the session transcript) |

It is not a publish gate: it never blocks a commit, and it runs only inside Claude Code
sessions unless a team wires `lb-check` into its CI. Requirements: bash and git. Set
`LIVING_BRAIN_HOOKS=off` in the environment to turn both hooks off. Per-session state and a log
of each result live in `<git-dir>/living-brain/`, outside the working tree. The Windows path is
written but not yet tested.

## Installing

Inside Claude Code:

```
/plugin install living-brain --marketplace davidcromianski-dev/living-brain
```

The full adopter guide, including the team-wide settings snippet and version pinning, lives in
[`INSTALL.md`](../../INSTALL.md) at the repository root. This file does not restate the settings
snippet, so there is only one copy to keep correct.

## Optional - subagent isolation

The `manager` can hand a resolved task to a subagent instead of writing the entry itself. The
domain, the owned files, the template, the prerequisites and the invariants already make the
sub-task self-contained, so a fresh subagent keeps a long documentation task from crowding the
main context.

This is optional and nothing in the method depends on it: the `manager` names no subagent
provider, and `plugin.json` declares no dependency on one. The public
[superpowers](https://github.com/obra/superpowers) plugin is one way to get subagents. In the
evaluation that motivated version 0.2.0, sessions with superpowers installed never invoked one of
its skills, so no effect of it on Living Brain has been measured.

## Path conventions

The `manager` skill writes and reads the Living Brain documentation areas **relative to the
consuming project's root**, or relative to the `docs-root` the project declares in
`.living-brain.yml` (see `reference/ROLES.md`):

- `business/`, `product/`, `technical/` - the area trees (`wiki/` + `llm-wiki/`)
- `glossary/` - the named exception: a single flat `INDEX.md`, with no `llm-wiki/` layer
- `${CLAUDE_PLUGIN_ROOT}/reference/...` - the bundled reference layer, resolves in any project

## Not shipped here

Project-specific session skills (for example, a technical-analysis-session bound to a
particular company's guidelines) stay in the consuming project's own `.claude/skills/`. This
plugin carries only the reusable method routing + reference layer.

## Local development

Load the plugin from the working tree so your edits apply live:

```
claude --plugin-dir ./plugins/living-brain
```

Changing a domain, template, or rule means editing the reference layer (`ROLES.md`,
`entry-templates.md`, `writing-principles.md`) - never the `manager` skill. Keep the skill thin.

Run the session-check tests after changing `hooks/` or `scripts/`:

```
bash plugins/living-brain/tests/run.sh
```

## Versioning

`version` in `plugin.json` follows semver, and each release is published as a git tag with the
same number (`v0.1.0`, ...). Claude Code uses `version` to decide whether an installed copy is
out of date, so bump it in the same commit that is tagged.
