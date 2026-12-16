#!/usr/bin/env bash
# Tests for scripts/lb-check and the two hooks. Each case builds a throwaway git repository
# shaped like an adopting project. Run: bash plugins/living-brain/tests/run.sh

set -u
plugin=$(cd "$(dirname "$0")/.." && pwd)
check="$plugin/scripts/lb-check"
hook_start="$plugin/hooks/session-start"
hook_stop="$plugin/hooks/stop"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

pass=0
fail=0
ok() { pass=$((pass + 1)); }
ko() { fail=$((fail + 1)); printf 'FAIL %s\n%s\n\n' "$1" "$2"; }
expect_has() { case "$3" in *"$2"*) ok ;; *) ko "$1" "expected to contain: $2
got: $3" ;; esac; }
expect_lacks() { case "$3" in *"$2"*) ko "$1" "expected not to contain: $2
got: $3" ;; *) ok ;; esac; }
expect_eq() { [ "$2" = "$3" ] && ok || ko "$1" "expected: $2
got: $3"; }

# A project with docs under docs/, two areas with both layers, a glossary and some code.
new_project() {
  local d="$work/$1"
  mkdir -p "$d"
  (
    cd "$d" || exit 1
    git init -q
    git config user.email test@example.com
    git config user.name test
    printf 'docs-root: docs/   # where the areas live\n' > .living-brain.yml
    for area in business technical; do
      mkdir -p "docs/$area/wiki" "docs/$area/llm-wiki/entries"
      printf '# %s\n' "$area" > "docs/$area/wiki/INDEX.md"
      printf 'Rule one.\n' > "docs/$area/wiki/01-rules.md"
      printf '# Change History\n\n---\n\n## [2026-01-01] - Start\n\n**Context:** start\n' > "docs/$area/wiki/_changes.md"
      printf '# Manifest\n' > "docs/$area/llm-wiki/MANIFEST.md"
      printf 'Rule one.\n' > "docs/$area/llm-wiki/entries/BR-one.md"
    done
    mkdir -p docs/glossary docs/routines src
    printf 'Term.\n' > docs/glossary/INDEX.md
    printf 'Report.\n' > docs/routines/INDEX.md
    printf '<?php echo 1;\n' > src/app.php
    printf '# Project\n' > README.md
    git add -A
    git commit -qm initial
  )
  printf '%s' "$d"
}

entry() {  # a changelog entry, with or without its Source line
  printf '\n## [2026-02-02] - Change\n\n**Context:** why\n**What changed:** what\n'
  [ "${1:-}" = source ] && printf '**Source:** owner request (2026-02-02)\n'
  return 0
}

run_check() { (cd "$1" && shift && "$check" "$@" 2>&1); }

# 1. Nothing changed.
p=$(new_project clean)
out=$(run_check "$p"); expect_eq "clean: exit and output" "No findings." "$out"

# 2. Wiki and llm-wiki changed, no changelog: LB1 only.
p=$(new_project lb1)
echo "Rule two." >> "$p/docs/business/wiki/01-rules.md"
echo "Rule two." >> "$p/docs/business/llm-wiki/entries/BR-one.md"
out=$(run_check "$p"); rc=$?
expect_eq "lb1: exit status" 1 "$rc"
expect_has "lb1: reported" "LB1 [business]" "$out"
expect_lacks "lb1: no LB3" "LB3" "$out"
expect_lacks "lb1: no LB5" "LB5" "$out"

# 3. Whole loop closed, Source given: clean.
p=$(new_project closed)
echo "Rule two." >> "$p/docs/business/wiki/01-rules.md"
echo "Rule two." >> "$p/docs/business/llm-wiki/entries/BR-one.md"
entry source >> "$p/docs/business/wiki/_changes.md"
out=$(run_check "$p"); rc=$?
expect_eq "closed: exit status" 0 "$rc"

# 4. Changelog entry without Source: LB2.
p=$(new_project lb2)
echo "Rule two." >> "$p/docs/business/wiki/01-rules.md"
echo "Rule two." >> "$p/docs/business/llm-wiki/entries/BR-one.md"
entry >> "$p/docs/business/wiki/_changes.md"
out=$(run_check "$p")
expect_has "lb2: reported" "LB2 [business]" "$out"
expect_lacks "lb2: no LB1" "LB1" "$out"

# 4b. A source named inside a paragraph is not a Source line: LB2.
p=$(new_project lb2inline)
echo "Rule two." >> "$p/docs/business/wiki/01-rules.md"
echo "Rule two." >> "$p/docs/business/llm-wiki/entries/BR-one.md"
{ entry; printf 'Both layers changed. Source: owner request (2026-02-02).\n'; } >> "$p/docs/business/wiki/_changes.md"
out=$(run_check "$p"); rc=$?
expect_eq "lb2 inline: exit status" 1 "$rc"
expect_has "lb2 inline: reported" "LB2 [business]" "$out"

# 5. Wiki and changelog changed, llm-wiki not: LB3.
p=$(new_project lb3)
echo "Rule two." >> "$p/docs/technical/wiki/01-rules.md"
entry source >> "$p/docs/technical/wiki/_changes.md"
out=$(run_check "$p")
expect_has "lb3: reported" "LB3 [technical]" "$out"
expect_lacks "lb3: no LB1" "LB1" "$out"

# 6. llm-wiki changed alone: LB4.
p=$(new_project lb4)
echo "Rule two." >> "$p/docs/business/llm-wiki/entries/BR-one.md"
out=$(run_check "$p")
expect_has "lb4: reported" "LB4 [business]" "$out"

# 6b. The llm-wiki usage guide is not wiki-derived content: no LB4.
p=$(new_project usage)
echo "How to use." > "$p/docs/business/llm-wiki/USAGE.md"
out=$(run_check "$p"); rc=$?
expect_eq "usage guide: clean" 0 "$rc"

# 7. Code changed alone: LB5, a notice that is not a finding. Code and docs: no LB5.
p=$(new_project lb5)
echo "echo 2;" >> "$p/src/app.php"
out=$(run_check "$p"); rc=$?
expect_eq "lb5: notice only, exit 0" 0 "$rc"
expect_has "lb5: reported as a notice" "LB5 [code] (notice)" "$out"
expect_has "lb5: names the file" "src/app.php" "$out"
expect_has "lb5: no blocking findings" "No blocking findings." "$out"
echo "Rule two." >> "$p/docs/business/wiki/01-rules.md"
echo "Rule two." >> "$p/docs/business/llm-wiki/entries/BR-one.md"
entry source >> "$p/docs/business/wiki/_changes.md"
out=$(run_check "$p")
expect_lacks "lb5: docs changed too" "LB5" "$out"

# 8. Docs outside the areas and top-level markdown are not code.
p=$(new_project other)
echo "More." >> "$p/docs/routines/INDEX.md"
echo "More." >> "$p/README.md"
out=$(run_check "$p"); rc=$?
expect_eq "other docs: clean" 0 "$rc"

# 9. Glossary change counts as documentation for LB5 and needs no changelog.
p=$(new_project glossary)
echo "echo 2;" >> "$p/src/app.php"
echo "New term." >> "$p/docs/glossary/INDEX.md"
out=$(run_check "$p"); rc=$?
expect_eq "glossary: clean" 0 "$rc"

# 10. A new, untracked wiki file is seen.
p=$(new_project untracked)
echo "New page." > "$p/docs/business/wiki/02-new.md"
out=$(run_check "$p")
expect_has "untracked: LB1" "LB1 [business]" "$out"

# 11. Commits made during the session are seen against the session base.
p=$(new_project committed)
base=$(git -C "$p" rev-parse HEAD)
echo "echo 2;" >> "$p/src/app.php"
git -C "$p" commit -qam "code"
out=$(run_check "$p"); rc=$?
expect_eq "committed: invisible against HEAD" 0 "$rc"
out=$(run_check "$p" --base "$base")
expect_has "committed: seen against the base" "LB5 [code]" "$out"

# 12. A new _changes.md (not in the base) is read whole.
p=$(new_project newchanges)
mkdir -p "$p/docs/product/wiki"
echo "Feature." > "$p/docs/product/wiki/01-feature.md"
{ printf '# Change History\n\n---\n'; entry; } > "$p/docs/product/wiki/_changes.md"
out=$(run_check "$p")
expect_has "new changes file: LB2" "LB2 [product]" "$out"
expect_lacks "new changes file: no LB3 without an llm-wiki" "LB3" "$out"

# 13. LB6 reads the transcript.
p=$(new_project lb6)
echo "Rule two." >> "$p/docs/business/wiki/01-rules.md"
echo "Rule two." >> "$p/docs/business/llm-wiki/entries/BR-one.md"
entry source >> "$p/docs/business/wiki/_changes.md"
printf '{"type":"assistant","message":{"content":[{"type":"tool_use","name":"Read","input":{"file_path":"x"}}]}}\n' > "$work/t-none.jsonl"
printf '{"type":"assistant","message":{"content":[{"type":"tool_use","name":"Skill","input":{"skill":"living-brain:manager"}}]}}\n' > "$work/t-manager.jsonl"
out=$(run_check "$p" --transcript "$work/t-none.jsonl")
expect_has "lb6: no manager call" "LB6 [protocol]" "$out"
out=$(run_check "$p" --transcript "$work/t-manager.jsonl"); rc=$?
expect_eq "lb6: manager called" 0 "$rc"

# 14. docs-root defaults to the project root.
p="$work/rootdocs"
mkdir -p "$p/business/wiki" "$p/business/llm-wiki" "$p/src"
(
  cd "$p" && git init -q && git config user.email t@e.com && git config user.name t
  echo "Rule." > business/wiki/01-rules.md
  echo "<?php" > src/app.php
  echo "# Read me" > README.md
  git add -A && git commit -qm initial
)
echo "Changed." >> "$p/README.md"
out=$(run_check "$p"); rc=$?
expect_eq "root docs: top-level markdown is not code" 0 "$rc"
echo "echo 1;" >> "$p/src/app.php"
out=$(run_check "$p")
expect_has "root docs: code" "LB5 [code]" "$out"

# 15. Hooks: SessionStart records the base and gives the context; Stop blocks once on a
# finding and only informs the user on a notice.
p=$(new_project hooks)
start_json=$(printf '{"session_id":"s-1","cwd":"%s","hook_event_name":"SessionStart","source":"startup"}' "$p")
out=$(printf '%s' "$start_json" | bash "$hook_start")
expect_has "session-start: context" '"additionalContext":"Living Brain: this project keeps its documentation in `docs/`' "$out"
expect_has "session-start: documentation first" "start from the documentation" "$out"
expect_has "session-start: behavior confirmed in code" "confirm that statement in the code" "$out"
expect_has "session-start: why from documentation" "come from the documentation alone" "$out"
if command -v python3 >/dev/null 2>&1; then
  printf '%s' "$out" | python3 -c 'import json,sys; json.load(sys.stdin)' 2>/dev/null && ok || ko "session-start: valid JSON" "$out"
fi
expect_eq "session-start: base recorded" "$(git -C "$p" rev-parse HEAD)" "$(cat "$p/.git/living-brain/s-1.base" 2>/dev/null)"

stop_json=$(printf '{"session_id":"s-1","cwd":"%s","transcript_path":"","stop_hook_active":false}' "$p")

# Code committed during the session, no documentation: a notice for the user, no block.
echo "echo 2;" >> "$p/src/app.php"
git -C "$p" commit -qam "code"
out=$(printf '%s' "$stop_json" | bash "$hook_stop")
expect_has "stop: notice shown to the user" '"systemMessage":"Living Brain: LB5 [code] (notice)' "$out"
expect_lacks "stop: a notice does not block" '"decision"' "$out"
if command -v python3 >/dev/null 2>&1; then
  printf '%s' "$out" | python3 -c 'import json,sys; json.load(sys.stdin)' 2>/dev/null && ok || ko "stop: notice is valid JSON" "$out"
fi
out=$(printf '%s' "$stop_json" | bash "$hook_stop")
expect_eq "stop: the same notice is shown once" "" "$out"

# A wiki change without its changelog: a finding, which blocks once.
echo "Rule two." >> "$p/docs/business/wiki/01-rules.md"
echo "Rule two." >> "$p/docs/business/llm-wiki/entries/BR-one.md"
out=$(printf '%s' "$stop_json" | bash "$hook_stop")
expect_has "stop: blocks" '"decision":"block"' "$out"
expect_has "stop: finding in the reason" "LB1 [business]" "$out"
if command -v python3 >/dev/null 2>&1; then
  printf '%s' "$out" | python3 -c 'import json,sys; json.load(sys.stdin)' 2>/dev/null && ok || ko "stop: valid JSON" "$out"
fi
out=$(printf '%s' "$stop_json" | bash "$hook_stop")
expect_eq "stop: same findings do not block twice" "" "$out"
active_json=$(printf '{"session_id":"s-1","cwd":"%s","stop_hook_active": true}' "$p")
echo "Rule three." >> "$p/docs/business/wiki/01-rules.md"
out=$(printf '%s' "$active_json" | bash "$hook_stop")
expect_eq "stop: stop_hook_active lets it through" "" "$out"
out=$(printf '%s' "$stop_json" | LIVING_BRAIN_HOOKS=off bash "$hook_stop")
expect_eq "stop: disabled by LIVING_BRAIN_HOOKS=off" "" "$out"
echo "Rule two." >> "$p/docs/technical/wiki/01-rules.md"
out=$(printf '%s' "$stop_json" | bash "$hook_stop")
expect_has "stop: new findings block again" '"decision":"block"' "$out"
log=$(cat "$p/.git/living-brain/s-1.log" 2>/dev/null)
expect_has "stop: log has the start" "start base=" "$log"
expect_has "stop: log has the notice" "notice LB5" "$log"
expect_has "stop: log has the block" "block LB1" "$log"
expect_has "stop: log has the repeat" "repeat LB1" "$log"

# 16. Projects that do not use Living Brain get nothing.
p="$work/plain"
mkdir -p "$p/src"
( cd "$p" && git init -q && git config user.email t@e.com && git config user.name t && echo x > src/a && git add -A && git commit -qm i )
echo y >> "$p/src/a"
out=$(printf '{"session_id":"s-2","cwd":"%s"}' "$p" | bash "$hook_start")
expect_eq "plain: no context" "" "$out"
out=$(printf '{"session_id":"s-2","cwd":"%s","stop_hook_active":false}' "$p" | bash "$hook_stop")
expect_eq "plain: no block" "" "$out"

# 17. The Windows-and-Unix wrapper runs the named script.
p=$(new_project wrapper)
out=$(printf '{"session_id":"s-3","cwd":"%s"}' "$p" | sh "$plugin/hooks/run-hook.cmd" session-start)
expect_has "wrapper: runs session-start" '"hookEventName":"SessionStart"' "$out"

printf '%s passed, %s failed\n' "$pass" "$fail"
[ "$fail" -eq 0 ]
