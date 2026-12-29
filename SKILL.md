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
adds `CLAUDE.md`, `.specs/project/`, `.adp/harness.yaml` and the safety hooks, and never overwrites
a file. Then:

1. Fill in `CLAUDE.md` and `.specs/project/PROJECT.md`. For an existing app, read the code first and
   describe what it does today.
2. Set the commands in `.adp/harness.yaml` to ones that exist, and run each of them once.
3. Leave no `{placeholder}` behind.

## 3. Write the spec

Ask only what the code and `PROJECT.md` can't answer: the problem, who has it, what is out of scope,
and how we'll know it worked.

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
- **Any size with a screen:** collect two to five reference screens, for example from Mobbin. In the
  spec or design, link each one and say what to take from it and what to leave. Borrow layout and
  behavior, not another company's brand, copy or images.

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
- `STATE.md` has the decisions and anything the next feature should know.
- Code is on a feature branch with a pull request. The user merges.

## Avoid

- Writing an RFC for a small change.
- Building before the spec is approved.
- Tests that check how the code is written instead of what it does.
- An interface with one implementation and no second one in sight.
