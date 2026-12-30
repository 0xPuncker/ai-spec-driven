#!/usr/bin/env bash
# Adds the starter files and a copy of both skills to a new or existing project, so it runs
# with nothing else installed. Never overwrites a file.
# To update the skills in a project: delete .claude/skills/<skill>, then run this again.
#   new-project.sh [project-dir]      (default: current directory)

set -euo pipefail

HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
ADP="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}/adp"
HOOKS="$ADP/templates/hooks"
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

# adp's own reviewers and its parallel builder, next to the team in starter/.claude/agents
for agent in "$ADP"/templates/agents/*.md; do
  add "$agent" ".claude/agents/$(basename "$agent")"
done

add_skill() { # source name items...
  local source="$1" name="$2" dest="$PROJECT/.claude/skills/$2"; shift 2
  if [ -e "$dest" ]; then
    echo "kept   .claude/skills/$name"
  else
    mkdir -p "$dest"
    for item in "$@"; do cp -R "$source/$item" "$dest/"; done
    echo "added  .claude/skills/$name"
  fi
}
add_skill "$HERE" spec-driven-dev SKILL.md references templates
add_skill "$ADP" adp SKILL.md templates

# adp ignores .specs/, .adp/ and its own skill globally. The project's own .gitignore wins
# over that, so these lines keep them in version control. Only missing lines are added.
ignore="$PROJECT/.gitignore"
missing=$(if [ -f "$ignore" ]; then grep -vxFf "$ignore" "$HERE/starter/gitignore" || true; else cat "$HERE/starter/gitignore"; fi)
if [ -z "$missing" ]; then
  echo "kept   .gitignore"
else
  if [ -s "$ignore" ]; then printf '\n' >> "$ignore"; fi
  printf '%s\n' "$missing" >> "$ignore"
  echo "added  specs and skills rules to .gitignore"
fi
