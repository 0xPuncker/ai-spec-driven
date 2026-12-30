# CLAUDE.md

This repo is a Claude Code skill (`spec-driven-dev`) plus starter files for new projects. It covers
scope, spec, design and tests. The `adp` skill (github.com/0xPuncker/adp) covers running the work.

- `SKILL.md`: the process. Claude loads it in other projects, so keep it short and put detail in `references/`.
- `references/`: DDD, TDD, Clean Architecture and SOLID guides.
- `templates/`: RFC and domain model, for complex work only.
- `starter/`: files `new-project.sh` copies into a project. `starter/gitignore` is appended to the project's `.gitignore`.
- `starter/AGENTS.md`: how a project uses both skills, and its rules. It is the same in every project. `starter/CLAUDE.md` imports it and holds what differs.
- `starter/.claude/agents/`: the team, one agent per file. Reviewers come from adp. Keep the table in `SKILL.md` in step.
- `setup.sh`, `setup.ps1`: install both skills into `~/.claude/skills`. Keep the two in step.

## Rules

- Don't copy adp's templates, hooks or agents here. Change them in adp.
- This is only the template. Product work happens in the product's own repo and Claude project.
- `new-project.sh` must never overwrite a file and must be safe to run twice.
- Run `./tests/test-install.sh` after changing the installer, the starter or links in `SKILL.md`.
  Set `ADP_DIR=/path/to/adp` to test against a local adp.

## Commits and pull requests

- The repo's owner is the only author. Never add a `Co-Authored-By`, `Claude-Session` or "Generated with/by Claude Code" line to a commit, pull request or comment.
- In a cloud thread, git starts out as Claude. Before the first commit, set the owner as author:
  ```bash
  git config user.name "$(gh api repos/{owner}/{repo} --jq .owner.login)"
  git config user.email "$(gh api repos/{owner}/{repo} --jq '.owner|"\(.id)+\(.login)@users.noreply.github.com"')"
  ```
