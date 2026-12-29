#!/usr/bin/env bash
# Adds the starter files to a new or existing project. Never overwrites a file.
#   new-project.sh [project-dir]      (default: current directory)

set -euo pipefail

HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
HOOKS="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}/adp/templates/hooks"
PROJECT="${1:-.}"

[ -f "$HOOKS/PreToolUse.sh" ] || { echo "error: adp is not installed, run setup.sh first" >&2; exit 1; }
mkdir -p "$PROJECT"
PROJECT=$(cd "$PROJECT" && pwd)

add() { # source relative-destination
  if [ -e "$PROJECT/$2" ]; then
    echo "kept   $2"
  else
    mkdir -p "$(dirname "$PROJECT/$2")"
    cp "$1" "$PROJECT/$2"
    echo "added  $2"
  fi
}

while IFS= read -r file; do
  add "$HERE/starter/$file" "$file"
done < <(cd "$HERE/starter" && find . -type f ! -name gitignore | sed 's|^\./||' | sort)

for hook in PreToolUse.sh SessionStart.sh; do
  add "$HOOKS/$hook" ".claude/hooks/$hook"
done

# adp ignores .specs/ and .adp/ globally. The project's own .gitignore wins over
# that, so these lines keep the specs in version control.
if grep -qsF '!.specs/' "$PROJECT/.gitignore"; then
  echo "kept   .gitignore"
else
  if [ -s "$PROJECT/.gitignore" ]; then printf '\n' >> "$PROJECT/.gitignore"; fi
  cat "$HERE/starter/gitignore" >> "$PROJECT/.gitignore"
  echo "added  specs rules to .gitignore"
fi
