# {Project}

{One sentence: what it does and for whom.}

## Commands

- Test: `npm test`
- Build: `npm run build`

## How we work

- Use the `spec-driven-dev` skill for any change bigger than a small fix.
- Read `.specs/project/PROJECT.md` for goals and limits, and `STATE.md` for past decisions.
- Before any screen work, read `.specs/project/DESIGN.md` and use its tokens and parts.
- Each feature has a folder in `.specs/features/`. Its `spec.md` is the source of truth. If the code has to differ, change the spec first.
- A spec needs approval before any code is written.
- For a feature with a spec, hand the work to the agents in `.claude/agents/`, as "The team" in the `spec-driven-dev` skill describes. Do small fixes yourself.
- The checks in `.adp/harness.yaml` must pass before each commit.

## Commits and pull requests

- The repo's owner is the only author. Never add a `Co-Authored-By`, `Claude-Session` or "Generated with/by Claude Code" line to a commit, pull request or comment.
- In a cloud thread, git starts out as Claude. Before the first commit, set the owner as author:
  ```bash
  git config user.name "$(gh api repos/{owner}/{repo} --jq .owner.login)"
  git config user.email "$(gh api repos/{owner}/{repo} --jq '.owner|"\(.id)+\(.login)@users.noreply.github.com"')"
  ```

## Never without asking

- Force-push, `git reset --hard`, `git clean -f`, or push straight to the main branch.
- Delete data, deploy to production, or change another project's repo.
