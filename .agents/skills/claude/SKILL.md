---
name: claude
description: How to write and edit CLAUDE.md files in this user's style, with two sections (# GENERAL, # PROJECT) of one-line bullet rules, sorted shortest first, holding durable rules only. Use whenever creating, editing, reviewing, or tidying any CLAUDE.md, setting one up for a new project, running /init, or when the user says "add this to the rules", "record this as a principle", or "put that in CLAUDE.md", even if they never name the file.
---

# CLAUDE.md style

A CLAUDE.md is read at the start of every session, so every line costs attention in every session from then on. Keep it small and plain enough that the whole file is taken in at a glance.

## Shape

```
# GENERAL
- Use American English.
- YAGNI+SOLID+DRY+KISS.

# PROJECT
- pfm is math as it already is.
- Extend math only where undeniably necessary.
```

- Two sections, in this order. `# GENERAL` holds rules for every project. `# PROJECT` holds rules for this project only.
- Copy `# GENERAL` word for word from `~/.claude/CLAUDE.md`, so every project says the same thing the same way.
- Leave out `# PROJECT` when the project has no rules of its own.
- Nothing else: no title, no intro, no subsections, no prose, no code blocks.
- One blank line between the sections. No blank line after a heading.

## Rules

- One rule per line, starting with `- ` and ending with a period.
- Durable rules only. A rule must hold for the life of the project. Plans, scope, phases, todos, and decisions that may change ("for now", "in v0", "until we add X") go in the plan or the docs. Ask: will this line still be true a year from now?
- As few plain words as it takes. A rule that needs a second sentence is two rules, or it belongs in a plan.
- Leave out what the code, README, or tooling already says.
- American English. No em or en dashes.
- Keep the user's own wording when they give it. Ask before rewording a rule they wrote.

## Sorting

Sort the bullets in each section by length, shortest first, keeping ties in their order. The shape is part of the style: every one of the user's files reads this way.

Use the bundled script rather than sorting by eye:

```
awk -f <this-skill-dir>/scripts/sort.awk CLAUDE.md > /tmp/claude.md && mv /tmp/claude.md CLAUDE.md
```

To check a file without changing it, `awk -f <this-skill-dir>/scripts/sort.awk CLAUDE.md | diff - CLAUDE.md` prints nothing when the file is already sorted.

## Example

The user asks to record "pfm is math as it already is" and "no LaTeX input, for now".

- "pfm is math as it already is." is a principle for this project. It goes under `# PROJECT`, and then the section is sorted again.
- "No LaTeX input, for now." says "for now", so it is a plan decision. It goes in the plan, not in CLAUDE.md. Tell the user where it went.
