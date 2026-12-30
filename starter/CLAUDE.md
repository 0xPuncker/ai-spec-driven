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

## Never without asking

- Force-push, `git reset --hard`, `git clean -f`, or push straight to the main branch.
- Delete data, deploy to production, or change another project's repo.
