# How to work in this project

This project uses two skills. Both are in `.claude/skills/`, so nothing else needs to be installed.

| Skill | Decides | Use it to |
|-------|---------|-----------|
| `spec-driven-dev` | **What** to build | Size the work, write the spec, take the design from a reference, lead the team |
| `adp` | **How** it gets built | Split it into tasks, run the checks, commit, score and report progress |

## From idea to pull request

1. **Size it.** A small fix goes straight to `adp run "quick: <fix>"`. Anything bigger needs a spec.
2. **Spec it** with `spec-driven-dev`, in `.specs/features/<feature>/spec.md`. Stop there until the user approves it.
3. **Build it** with `adp run <feature>`. Keep the approved spec as it is, and start from adp's next step.
4. **Check it** with `adp verify`. Every check in `.adp/harness.yaml` must pass before each commit.
5. **Open a pull request.** The user merges it.

| The user says | Do |
|---------------|----|
| "I want …", "plan …" | `spec-driven-dev`: write the spec and show it |
| "Approved", "build it" | `adp run <feature>` |
| "Does it work?" | `adp verify` |
| "Where are we?" | `adp status`. In a new cloud thread its scores are gone, so read `tasks.md` and `contracts/` in the feature's folder |
| "Continue" | `adp resume`, or the next unticked task in `tasks.md` |

These are steps you follow with your own tools, not shell commands. Cloud threads don't have the `adp`
program, so where the skill calls it, such as `adp validate`, do that check by reading the files.

## Files that decide

- `.specs/project/PROJECT.md`: goals and limits. `STATE.md`: past decisions. Read both before planning.
- `.specs/project/DESIGN.md`: read it before any screen work, and use its tokens and parts.
- `.specs/features/<feature>/spec.md`: the source of truth. If the code has to differ, change the spec first.

If the two skills disagree, the user's words come first, then this file, then `spec-driven-dev`, then `adp`.

## The team

For a feature with a spec, hand the work to the agents in `.claude/agents/`, as "The team" in the
`spec-driven-dev` skill describes. Do small fixes yourself. Whoever builds something never reviews it.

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
