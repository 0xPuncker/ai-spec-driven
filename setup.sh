#!/usr/bin/env bash
# Installs two Claude Code skills into ~/.claude/skills:
#   spec-driven-dev  this repo: how to specify and design
#   adp              github.com/0xPuncker/adp: runs the work and checks it
#
#   ./setup.sh                  from a clone
#   curl -fsSL https://raw.githubusercontent.com/0xPuncker/ai-spec-driven/main/setup.sh | bash
#
# Options (environment variables):
#   CLAUDE_SKILLS_DIR   where skills live (default: ~/.claude/skills)
#   SPEC_DRIVEN_REF     branch or tag of this repo when run through curl (default: main)
#   ADP_REF             branch or tag of adp (default: main)
#   SKIP_ADP=1          leave adp alone

set -euo pipefail

SKILLS_DIR="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
TARGET="$SKILLS_DIR/spec-driven-dev"

fail() { echo "error: $*" >&2; exit 1; }
command -v git >/dev/null 2>&1 || fail "git is required"

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

fetch() { # repo ref dest
  git -c advice.detachedHead=false clone --quiet --depth 1 --branch "$2" \
    "https://github.com/0xPuncker/$1.git" "$3" || fail "could not download $1 ($2)"
}

# Use the files next to this script, or download them when piped from curl.
SOURCE=""
if [ -n "${BASH_SOURCE[0]:-}" ]; then
  SOURCE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
fi
if [ -z "$SOURCE" ] || [ ! -f "$SOURCE/new-project.sh" ] || [ ! -d "$SOURCE/starter" ]; then
  SOURCE="$TMP/ai-spec-driven"
  fetch ai-spec-driven "${SPEC_DRIVEN_REF:-main}" "$SOURCE"
fi

mkdir -p "$TARGET"
rm -rf "$TARGET/references" "$TARGET/templates" "$TARGET/starter"
cp -R "$SOURCE/SKILL.md" "$SOURCE/new-project.sh" \
  "$SOURCE/references" "$SOURCE/templates" "$SOURCE/starter" "$TARGET/"
echo "Installed spec-driven-dev in $TARGET"

# Copy adp's whole templates folder: its own skill-only installer fetches just two of them.
ADP="$SKILLS_DIR/adp"
if [ "${SKIP_ADP:-0}" = "1" ]; then
  echo "Skipped adp"
elif [ -e "$ADP/.git" ]; then
  echo "Kept adp in $ADP (it is a git clone, update it with git)"
else
  fetch adp "${ADP_REF:-main}" "$TMP/adp"
  mkdir -p "$ADP"
  rm -rf "$ADP/templates"
  cp -R "$TMP/adp/SKILL.md" "$TMP/adp/templates" "$ADP/"
  echo "Installed adp in $ADP"
fi

echo
echo "Restart Claude Code. To add the starter files to a project:"
echo "  bash $TARGET/new-project.sh /path/to/project"
