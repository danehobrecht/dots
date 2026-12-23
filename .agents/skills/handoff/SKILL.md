---
name: handoff
description: Write or update the project's single handoff document, which is both its requirements and its specification, so a fresh agent can read one file and continue the work. Updates an existing handoff document in place.
argument-hint: "What will the next session be used for?"
disable-model-invocation: true
---

The handoff document is the one place a new session learns everything about the project: what it is, what it must do, how it is built and run, where things stand, and what to watch out for. A new session reads it in full (with `/flood`) and is ready to act.

## Where it lives

1. If the user's arguments name a path, use it.
2. Otherwise use `SECONDARY/HANDOFF.md` at the project's root, creating the file if it is not there yet.
3. Only if the project has no `SECONDARY/` folder, ask the user where to keep it. Do not put it in a temporary directory: it is a lasting project document.

`SECONDARY/` holds what agents write about the project, and its contents are never committed. Make sure the project's `.gitignore` excludes them while keeping the folder:

    SECONDARY/*
    !SECONDARY/.gitkeep

## Updating

If the document exists, read all of it first, then edit only what is stale or new. Keep everything that still holds. Never drop a fact, decision, or warning unless it is wrong or no longer true; when you remove one, make sure nothing else depended on it.

If other project documents hold requirements, plans, or decisions (such as a `PLAN.md`), fold their content into this document and say so in History, so there is one source.

Check facts against the code, git log, and live systems before writing them. Correct anything stale you notice, even outside this session's work.

## Structure

Use these sections, in this order. Keep each short and plain. Leave a section out only if it truly has nothing.

1. **Summary**: what the project is, who it is for, its goal, where it runs, who maintains it, and where the source material is.
2. **Requirements**: what was asked for, what the product must do, what is deliberately left out, the definition of done, and open items waiting on others.
3. **Facts**: domain data the product depends on (names, addresses, prices, hours, and so on), each with its source.
4. **Specification**: how the product behaves and looks, part by part, including the rules that are easy to get wrong.
5. **Architecture**: stack, code layout, platforms and accounts (a table: platform and its role), the path from an edit to production, and any other operational setup (search, analytics, DNS). Also the quality rules: every check and test that runs, every limit it enforces with its number (complexity, function and file length, nesting, parameters, and the like), where each is set, and what to do when one fails.
6. **Working here**: how the user works and what they expect, the development environment, and any terms of the engagement.
7. **State**: where things stand now: the deployed version, what is in progress, what is waiting on the user or others.
8. **History**: settled decisions and rejected approaches, with the reason, so nobody retries them.
9. **Gotchas**: traps in the tools and environment, and how to get past them.
10. **Suggested skills**: which skills the next agent should call, and when. Always include `flood` (to read this document) and `handoff` (to update it).

Start the document with one line saying what it is and that it should be read in full, and the date it was last updated.

## Rules

- Be concrete: give the number, name, path, or command, not a label for it. "Cognitive complexity 15 per function, set in `biome.jsonc`" rather than "complexity limits".
- Record what is true of this project: its decisions, state, and the traps it hit. Leave out what a tool's documentation or general knowledge already covers (command syntax, flags, how a service works): it goes stale, so look it up when needed.
- Point to code, commits, the README, and config files instead of copying them. Copy only what a reader needs to understand without opening them.
- Write in the project's style rules (its `CLAUDE.md`, if any).
- Redact sensitive information, such as API keys, passwords, or personal data that does not belong in the project.
- If the user passed arguments, treat them as what the next session will focus on, and make sure the document covers what that work needs.
