# Living Brain

[![Git clones](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fdavidcromianski-dev%2Fliving-brain%2Ftraffic-data%2Ftraffic.json&query=%24.summary.clones&label=git%20clones&color=1E7552&cacheSeconds=3600)](https://github.com/davidcromianski-dev/living-brain/blob/traffic-data/traffic.json)
[![Unique cloners, last 14 days](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fdavidcromianski-dev%2Fliving-brain%2Ftraffic-data%2Ftraffic.json&query=%24.summary.last_14_days.unique_cloners&label=unique%20cloners%20%2814%20days%29&color=1E7552&cacheSeconds=3600)](https://github.com/davidcromianski-dev/living-brain/blob/traffic-data/traffic.json)

A software development method in which documentation is written before the code it describes,
and every new piece of documentation is checked against what the product has already decided.

> **Runs in Claude Code only.** Living Brain is a Claude Code plugin: the terminal CLI, the Claude
> Code desktop app, the IDE extensions, or Claude Code on the web (claude.ai/code). It does not
> run in the regular Claude chat on claude.ai, in the Claude desktop or mobile chat apps, or in a
> Claude Project.

**Website (in Portuguese):** https://davidcromianski-dev.github.io/living-brain/

---

## The problem it addresses

A product's knowledge ends up scattered across tickets, chat threads, and the heads of the people
who happened to be there. Documentation written after the fact describes what got built, not why,
and drifts the moment it is finished. An AI agent asked to work on that product either gets fed
the whole repository or gets fed nothing, and both are expensive.

Living Brain treats documentation as the product's source of truth rather than a byproduct of it:
a `wiki/` a human reads, and an `llm-wiki/` derived from it that an agent looks up selectively,
one atomic entry at a time.

---

## What exists today

Four things, and all four can be verified by opening this repository:

| | |
|---|---|
| **The `manager` routing skill** | One entry point. It resolves which domain a documentation task belongs to, reads that domain's prerequisites before writing, applies the canonical template, and refuses to produce content that contradicts a rule already documented. It carries no domain knowledge of its own. |
| **The session check** | Plugin hooks that make the method act without waiting for the model to call the skill: at session start they give the agent the project's documentation context; before the session ends they check what it changed (`lb-check`) and ask it once to close the documentation loop; code changed with no documentation only produces a notice for you. |
| **The reference layer** | The data the skill routes on: the domain registry (`ROLES.md`), the entry and area templates, and the writing principles. Adding a domain means editing data, not writing a new persona. |
| **The document architecture** | The two-layer `wiki/` + `llm-wiki/` pattern for product documentation, with its conventions: prefixes, canonical IDs, changelog, the flat glossary. |

The method itself is documented in `framework/`; the plugin lives in `plugins/living-brain/`.

---

## What does not exist

Stated as plainly as the above, because the difference is the point:

- **No automated publication gate.** Documentation before code is a discipline the team holds.
  The session check asks the agent to close the loop before a Claude Code session ends, but
  nothing blocks a commit or a publish whose documentation is missing.
- **No periodic agents.** Nothing runs on a schedule to verify that documentation and code still
  agree; the session check looks only at what a session changed.
- **No general token-reduction figure.** One evaluation, on one adopting project and with one
  model (Claude Sonnet), measured about 25% fewer tokens per lookup question with the llm-wiki
  than with the wiki alone, at the same accuracy. That is one project and one model, so no
  general number is claimed.
- **One platform.** Living Brain is distributed as a Claude Code plugin and runs only in Claude
  Code. The regular Claude chat cannot load plugins, so it cannot run there. This is a constraint
  of the current implementation, not a claim about where the ideas apply.

---

## Adopting it

You do not copy the method into your repository - you install it as a plugin and create your own
documentation areas.

See **[INSTALL.md](INSTALL.md)**. Inside Claude Code, installing takes two commands:

```
/plugin marketplace add davidcromianski-dev/living-brain
```

```
/plugin install living-brain@living-brain
```

A note on the clone badges at the top: adding the marketplace makes Claude Code clone this
repository, so the clone count is the closest public signal to an install that exists. It is not
an install count. Plugin updates, people reading the code, automation, and the author's own
sessions are counted too. GitHub keeps traffic data for 14 days only, so a scheduled workflow
saves it once a day; the raw history is public in
[`traffic.json`](https://github.com/davidcromianski-dev/living-brain/blob/traffic-data/traffic.json)
on the `traffic-data` branch.

---

## License

[MIT](LICENSE).
