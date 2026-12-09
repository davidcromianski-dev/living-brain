# Shared helpers for the Living Brain hooks and lb-check. Sourced, never executed.
# Plain bash + git + sed/grep/awk: no jq, no python, so it runs wherever Claude Code runs
# (on Windows, through Git Bash).

# Value of a string field in a one-object JSON document: lb_json_str '<json>' key
# Hook payloads carry plain paths and ids, so a value never holds an escaped quote.
lb_json_str() {
  printf '%s' "$1" | tr -d '\r\n' \
    | grep -o "\"$2\"[[:space:]]*:[[:space:]]*\"[^\"]*\"" | head -n 1 \
    | sed 's/^[^:]*:[[:space:]]*"//; s/"$//; s/\\\\/\\/g'
}

# Value of a literal field (true, false, a number): lb_json_lit '<json>' key
lb_json_lit() {
  printf '%s' "$1" | tr -d '\r\n' \
    | grep -o "\"$2\"[[:space:]]*:[[:space:]]*[A-Za-z0-9.]*" | head -n 1 \
    | sed 's/^[^:]*:[[:space:]]*//'
}

# A string made safe to sit between double quotes in JSON.
lb_json_escape() {
  printf '%s' "$1" | tr -d '\r' \
    | sed 's/\\/\\\\/g; s/"/\\"/g; s/	/\\t/g' \
    | awk 'BEGIN { ORS = "" } NR > 1 { print "\\n" } { print }'
}

# docs-root declared in <root>/.living-brain.yml, without a trailing slash; empty means the
# project root.
lb_docs_root() {
  local file="$1/.living-brain.yml" value=""
  [ -f "$file" ] && value=$(sed -n 's/^docs-root:[[:space:]]*//p' "$file" | head -n 1)
  value=${value%%#*}
  value=$(printf '%s' "$value" | tr -d "\"'\r" | sed 's/[[:space:]]*$//; s:^\./::; s:/*$::')
  [ "$value" = "." ] && value=""
  printf '%s' "$value"
}

# True when the project at <root> uses Living Brain: it has an overlay, or an area wiki under
# its docs-root.
lb_adopts() {
  local root="$1" docs area
  [ -f "$root/.living-brain.yml" ] && return 0
  docs=$(lb_docs_root "$root")
  for area in business product technical; do
    [ -d "$root${docs:+/$docs}/$area/wiki" ] && return 0
  done
  return 1
}

# Absolute directory where the hooks keep per-session state, inside the git directory so it is
# never part of the working tree.
lb_state_dir() {
  local common
  common=$(git -C "$1" rev-parse --git-common-dir 2>/dev/null) || return 1
  case "$common" in /*|[A-Za-z]:*) ;; *) common="$1/$common" ;; esac
  printf '%s/living-brain' "$common"
}

# A session id reduced to characters that are safe in a file name.
lb_session_key() {
  local key
  key=$(printf '%s' "$1" | tr -cd 'A-Za-z0-9._-')
  printf '%s' "${key:-session}"
}
