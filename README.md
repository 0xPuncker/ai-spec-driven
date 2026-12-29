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
CLAUDE.md                     instructions Claude reads every session
.specs/project/PROJECT.md     goals, limits and stack
.specs/project/DESIGN.md      look and feel, taken from a reference app
.specs/project/STATE.md       decisions and learnings
.adp/harness.yaml             checks that must pass before each commit
.claude/                      hook that blocks destructive commands
```

Then tell Claude what you want to build, and which app it should look like. For example: "Set this up as
a flight radar, with the design of this app: <Mobbin link>." Reading Mobbin needs its connector in Claude.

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
