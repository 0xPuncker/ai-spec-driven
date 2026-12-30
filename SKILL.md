---
name: spec-driven-dev
description: >
  Write and agree a spec before code, sized to the work, then hand it to the adp skill to build.
  Use when the user wants to start a project or MVP, plan or design a feature, write a spec or RFC,
  or apply DDD, TDD, Clean Architecture or SOLID. Triggers on "spec this out", "plan this properly",
  "design before code", "help me architect this" and "start a new project". Skip it for one-off
  scripts, small fixes, or when the user says they don't want to plan.
---

# Spec-Driven Development

Agree on what to build before writing code. This skill covers the thinking: scope, spec, design
and tests. The `adp` skill covers the running: tasks, checks, commits and progress.

## 1. Size the work

| Size | Looks like | Write | Then |
|------|------------|-------|------|
| **Small** | Up to 3 files, no design choice | Nothing, or a one-line goal | adp quick mode |
| **Medium** | Clear feature, under 10 tasks | `spec.md` | `adp run` |
| **Large** | Several components, 10+ tasks | `spec.md` and `design.md` | `adp run` |
| **Complex** | New domain, or unclear | The above, plus `rfc.md` and `domain.md` | `adp run` |

If you are between two sizes, take the smaller one. Move up when the spec shows you need to.

Everything goes in `.specs/features/<feature>/` in the project, under version control.

## 2. Start a project

For a project without `.specs/`, run `new-project.sh <project-dir>` from this skill's folder. It
adds `CLAUDE.md`, `AGENTS.md`, `.specs/project/`, `.adp/harness.yaml`, the safety hooks and a copy of both skills,
and never overwrites a file. Each product gets its own repo and its own Claude project. Then:

1. Fill in `CLAUDE.md` and `.specs/project/PROJECT.md`. For an existing app, read the code first and
   describe what it does today.
2. Set the commands in `.adp/harness.yaml` to ones that exist, and run each of them once.
3. If it has screens, take the design from a reference (below).
4. Leave no `{placeholder}` behind.

### Take the design from a reference

Ask the user for one app they want it to look like, or use the link they gave. Then fill in
`.specs/project/DESIGN.md`:

1. **Look at the screens.** For a Mobbin link, search the Mobbin connector for that app by name and
   check that each result really is that app. For a website, take screenshots. Look at the images:
   don't describe an app from memory. Without access, ask the user for screenshots.
2. **Cover the kinds of screen the project needs:** the main one, a list, a form, and an empty state.
3. **Write down what you see:** colors, type, spacing, corners, and how buttons, fields, cards and
   navigation behave. Read colors from the image pixels, and mark them as approximate.
4. **Keep the project's own identity.** Follow the layout and style, but never copy a logo, brand
   name, illustration, photo or text. Use a free font if the reference's font is licensed.
5. **Show the user one real screen** as a mockup before building on it.

## The team

A project has agents in `.claude/agents/`, one file each. You lead them: give each one its input, check
what comes back, and talk to the user. They start without this conversation and can't ask the user anything.

| Step | Agent | Hands back |
|------|-------|------------|
| Spec | `product-manager` | `spec.md` and open questions |
| Screens | `designer` | `DESIGN.md`, a mockup, or differences from it |
| Design, Large and Complex only | `architect` | `design.md` and `tasks.md` |
| Failing tests, then trying to break it | `tester` | Tests, and proof for each `REQ` |
| Build, one task at a time | `developer` | Code that passes the checks |
| Build `[P]` tasks in parallel | adp's `worktree-agent` | A commit for each task |
| Review | adp's `contract-reviewer` and `evaluator` | Gaps, then a score |

- **Small:** no agents. **Medium:** `product-manager`, `developer` and `evaluator`, plus `designer` if it has screens.
- Whoever built something never reviews it.
- Only you commit, ask for approval and open the pull request, apart from `worktree-agent`'s own commits.
- Each agent uses the user's plan, so call one only when it has real work to do.

## 3. Write the spec

Ask only what the code and `PROJECT.md` can't answer: the problem, who has it, what is out of scope,
and how we'll know it worked.

For a feature with screens, read `DESIGN.md`, make a mockup with its tokens in the feature's folder, and
link the closest reference screens in the spec.

Write `spec.md` from adp's `templates/SPEC.md`. Give each requirement an ID (`REQ-01`) and criteria
that a test can check (`WHEN … THEN …`). Include what happens when things fail or data is missing.

**Gate: the user approves `spec.md` before any code.** adp doesn't stop to ask once it runs, so
this is the user's chance to change direction. Resolve every open question first.

## 4. Design (Large and Complex)

Write `design.md`: the parts, how data flows, the interfaces between them, and what existing code is
reused. Then, as needed:

- **Complex:** `rfc.md` from [RFC_TEMPLATE](templates/RFC_TEMPLATE.md) for a decision with real
  alternatives, and `domain.md` from [DOMAIN_MODEL_TEMPLATE](templates/DOMAIN_MODEL_TEMPLATE.md),
  using the [DDD guide](references/DDD_GUIDE.md).

## 5. Build with adp

Run `adp run <feature>`. Its Specify step is already done: keep the approved `spec.md` (and `design.md`)
as they are, and go on from the next step. While it works, apply:

| When | Read |
|------|------|
| Writing tests, before the code | [TDD guide](references/TDD_GUIDE.md) |
| Deciding where code goes | [Clean Architecture guide](references/CLEAN_ARCH_GUIDE.md) |
| Reviewing a finished task | [SOLID guide](references/SOLID_GUIDE.md) |

Fit these to the project. A small app needs business rules kept apart from I/O, not four layers of
folders. Follow the structure that is already there.

## 6. Finish

- Every `REQ` has a passing test, or a written manual check.
- `spec.md` matches what was built.
- Screens match `DESIGN.md` on a computer and a phone. Compare screenshots with the mockup.
- `STATE.md` has the decisions and anything the next feature should know.
- Code is on a feature branch with a pull request. The user merges.

## Avoid

- Writing an RFC for a small change.
- Building before the spec is approved.
- Tests that check how the code is written instead of what it does.
- An interface with one implementation and no second one in sight.
