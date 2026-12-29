#!/usr/bin/env bash
# Installs into a temporary home, starts a project, and checks the result.
# Downloads adp, unless ADP_DIR points to a local copy.

set -euo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
export HOME="$TMP/home"
unset CLAUDE_SKILLS_DIR
SKILLS="$HOME/.claude/skills"
mkdir -p "$HOME"

check() { # description command...
  local name="$1"; shift
  if "$@" >/dev/null 2>&1; then echo "ok    $name"; else echo "FAIL  $name"; exit 1; fi
}
same() { [ "$1" = "$2" ]; }

# People install from git, so a starter file that git ignores would be missing for them.
check "every starter file is in git" same "$(git -C "$ROOT" ls-files --others starter)" ""

if [ -n "${ADP_DIR:-}" ]; then
  mkdir -p "$SKILLS/adp"
  cp -R "$ADP_DIR/SKILL.md" "$ADP_DIR/templates" "$SKILLS/adp/"
  export SKIP_ADP=1
fi

check "setup.sh runs" bash "$ROOT/setup.sh"
check "setup.sh runs again" bash "$ROOT/setup.sh"
check "spec-driven-dev is installed" test -f "$SKILLS/spec-driven-dev/SKILL.md"
check "adp is installed" test -f "$SKILLS/adp/SKILL.md"

for link in $(grep -oE '\]\((references|templates)/[^)]+\)' "$ROOT/SKILL.md" | sed 's/^](//; s/)$//'); do
  check "SKILL.md link: $link" test -f "$SKILLS/spec-driven-dev/$link"
done

# A project that already has files, on a machine where adp ignores specs globally
P="$TMP/app"
mkdir -p "$P"
printf '.specs/\n.adp/\n' > "$HOME/ignore"
git config --global core.excludesFile "$HOME/ignore"
git init -q "$P"
echo "mine" > "$P/CLAUDE.md"
printf 'node_modules/' > "$P/.gitignore"

NEW="$SKILLS/spec-driven-dev/new-project.sh"
check "new-project.sh runs" bash "$NEW" "$P"
before=$(cat "$P/.gitignore")
check "new-project.sh runs again" bash "$NEW" "$P"
check "second run changes nothing" same "$before" "$(cat "$P/.gitignore")"
check "existing CLAUDE.md is kept" same "$(cat "$P/CLAUDE.md")" "mine"
check "existing .gitignore line is kept" grep -qx 'node_modules/' "$P/.gitignore"

touch "$P/.adp/state.json"
git -C "$P" add -A
tracked=$(git -C "$P" ls-files)
check "specs are tracked" grep -qx '.specs/project/PROJECT.md' <<< "$tracked"
check "design file is tracked" grep -qx ".specs/project/DESIGN.md" <<< "$tracked"
check "checks are tracked" grep -qx '.adp/harness.yaml' <<< "$tracked"
if grep -q 'state.json' <<< "$tracked"; then echo "FAIL  run state is ignored"; exit 1; fi
echo "ok    run state is ignored"

hook() { # command: prints the exit code of the project's registered hook
  local cmd code=0
  cmd=$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["hooks"]["PreToolUse"][0]["hooks"][0]["command"])' "$P/.claude/settings.json")
  printf '{"tool_name":"Bash","tool_input":{"command":"%s"}}' "$1" | CLAUDE_PROJECT_DIR="$P" bash -c "$cmd" >/dev/null 2>&1 || code=$?
  echo "$code"
}
check "hook allows a safe command" same "$(hook 'npm test')" 0
check "hook blocks git reset --hard" same "$(hook 'git reset --hard')" 2

echo "All checks passed"
