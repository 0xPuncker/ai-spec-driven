# Spec-Driven Development

A starting point for building projects and MVPs with Claude Code: agree on a spec first, then let
Claude build it with checks at every step.

It has two parts that work together:

| Part | What it does |
|------|--------------|
| **spec-driven-dev** (this repo) | Scope, spec, design and tests, with DDD, TDD, Clean Architecture and SOLID guides |
| **[adp](https://github.com/0xPuncker/adp)** | Runs the work: tasks, checks, commits, reviewer agents and progress |

## Install

macOS, Linux, WSL or Git Bash:

```bash
curl -fsSL https://raw.githubusercontent.com/0xPuncker/ai-spec-driven/main/setup.sh | bash
```

Windows PowerShell:

```powershell
irm https://raw.githubusercontent.com/0xPuncker/ai-spec-driven/main/setup.ps1 | iex
```

This puts both skills in `~/.claude/skills`. It needs `git`. Restart Claude Code afterwards, and run
it again to update. To uninstall, delete `spec-driven-dev` and `adp` from that folder.

If you installed an earlier version, also delete `~/.claude/plugins/cache/local/spec-driven-dev`.

## Start a project

```bash
bash ~/.claude/skills/spec-driven-dev/new-project.sh /path/to/project
```

It works on new and existing projects and never overwrites a file. It adds:

```
CLAUDE.md                     what this project is, and its commands
AGENTS.md                     how Claude uses both skills, and the rules it follows
.specs/project/PROJECT.md     goals, limits and stack
.specs/project/DESIGN.md      look and feel, taken from a reference app
.specs/project/STATE.md       decisions and learnings
.adp/harness.yaml             checks that must pass before each commit
.claude/hooks/                blocks destructive commands
.claude/skills/               a copy of both skills
.claude/agents/               the team, one file per agent
```

Then tell Claude what you want to build, and which app it should look like. For example: "Set this up as
a flight radar, with the design of this app: <Mobbin link>." Reading Mobbin needs its connector in Claude.

## Run each project on its own

Use one repo and one Claude project per product. This repo is only the template: no product work
happens here. A product's repo carries its own skills, specs and rules, so it needs nothing from this
one, and a later change here doesn't reach it.

1. Create a private repo, run `new-project.sh` in it, and push to its main branch.
2. Open [New project](https://claude.ai/code/projects/browse) on claude.ai, name it after the product,
   and add **only that repo** under Context.
3. In **Project settings > General**, keep "Let Claude access this project from elsewhere" off, and
   turn off "Let this project and other projects message each other".

Each Claude project then has its own chat, threads, files and memory. Connectors belong to your account,
so every project can use them.

Cloud threads load `CLAUDE.md` and the skills, but [don't run the repo's hooks](https://code.claude.com/docs/en/claude-projects#what-threads-pick-up-from-your-repositories).
There, the "Never without asking" rules in `AGENTS.md` are instructions, not a hard block. Protect the
main branch on GitHub if you want one.

To update the skills in a project, run `setup.sh`, delete `.claude/skills/adp` and
`.claude/skills/spec-driven-dev` from the project, and run `new-project.sh` again.

## The team

Each file in `.claude/agents/` is one agent. Claude leads them, and you approve the spec and the pull request.

| Agent | Job |
|-------|-----|
| `product-manager` | Writes the spec |
| `designer` | Keeps screens true to `DESIGN.md` |
| `architect` | Plans large features and splits them into tasks |
| `developer` | Builds one task at a time, tests first |
| `tester` | Tests against the spec and tries to break it |
| `contract-reviewer`, `evaluator`, `worktree-agent` | From adp: check the plan, score the result, build in parallel |

Claude calls them when a feature needs them. You can also ask by name: "ask the designer to compare the
search screen with the mockup". To change an agent, edit its file in the project. To add one, add a file with
a `name` and a `description` ([format](https://code.claude.com/docs/en/sub-agents#frontmatter-reference)).

A project made before this gets the team when you run `setup.sh`, delete its `spec-driven-dev` and `adp`
folders in `.claude/skills/`, and run `new-project.sh` again. Its own `CLAUDE.md` is kept, so add a line with
`@AGENTS.md` to it: Claude reads `AGENTS.md` only through that line when there is a `CLAUDE.md`.

## How a feature goes

1. **Size it.** Small fixes skip the spec. Bigger work gets more documents.
2. **Spec it.** You approve `.specs/features/<feature>/spec.md` before any code.
3. **Design it**, if it is large. Screens follow `DESIGN.md`.
4. **Build it.** adp writes tests and code task by task and runs the checks.
5. **Review it.** The work arrives as a pull request that you merge.

[SKILL.md](SKILL.md) has the full process.

## Repository

```
SKILL.md          the process Claude follows
references/       DDD, TDD, Clean Architecture and SOLID guides
templates/        RFC and domain model, for complex work
starter/          files that new-project.sh adds
setup.sh, .ps1    installers
tests/            ./tests/test-install.sh checks the installer end to end
```

## License

MIT
