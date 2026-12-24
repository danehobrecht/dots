---
name: craft
description: How Dane makes things. What every project shares, then our checklist and config templates for building and running a small-business website, then the same for a local program such as a command-line tool. Use whenever starting a new website or command-line program (copies `assets/`), auditing an existing one, checking one before launch or release, or when the user asks how we do something, such as hosting, SEO, code limits, tests, or pricing, even if they never say "craft". It writes no document of its own.
---

You pay for care, not code.

How we make things. General, below, is for every project. Then read the file for the kind of project at hand:

- `references/websites.md`: a small-business website.
- `references/programs.md`: a local program, such as a command-line tool.

Each line is a thing we decided or measured; the reasons are short or left out. Nothing here repeats what a tool's documentation or general knowledge already says (commands, flags, standard tags, how a service works): that changes, so look it up fresh when needed, and keep it out of these files. `assets/` holds the real config files. A new project starts with "New project" at the end of its file.

## General

### Tools

- Mac (Apple Silicon) running a Lima aarch64 Ubuntu VM. The repo folder is shared, so the Mac browser and the VM see the same files at once.
- Edit in Vim. Claude Code with the skills below. Terse replies; code, commits, and docs in plain full prose.
- `make` is the way in, with as few commands to remember as possible: one that runs every check, not one for each. A comment on any that is not plain.
- Few dependencies. Each one has to earn its place.

### Limits

- A linter with hard limits keeps code written by an agent readable: Biome for websites, golangci-lint for Go.
- The same limits everywhere: cognitive complexity 15, 50 lines per function, 4 parameters, 4 levels deep.
- Every finding is an error, so a change either passes or it does not. A rule turned off carries its reason in a comment.
- Never `--no-verify`. Never loosen a rule without asking. Fix failures at the cause.
- When a limit is hit, split by meaning: one file or function per job.
- Exact version pins; update deliberately.

### Refactoring

- A refactor is its own step, never hidden inside a new feature.
- Keep a build of the old version, and compare the two on the same input. Look hardest where the tests do not reach.

### Tests

- Test for truth, not only for crashes: check answers against a second source that is known to be right.
- Work out the expected answer before running the code. An answer copied from the program can write a bug down as correct.
- Sweep the simple cases, every pair of them, before the clever ones.
- Break the code on purpose once, to see the new test fail.

### Documents

- Code and docs written to be read by the next person: small, plain, commented with the why.
- `README.md` is short: what it is, how to set it up, how to use it.
- A guide is written like Kernighan and Ritchie: a preface says what the thing is and what the reader will build, the first example is as small as it can be, and each section adds one idea.
- Say how to do a thing before the reader needs it.
- Every example in a document is run by a test.
- Three good examples, simplest first, rather than a dozen.

### Work

- Plan, critique the plan (`/critique`), settle it, then build when told to start.
- `PRIMARY/` holds sources as they came. `SECONDARY/` holds what agents write. Never commit the contents of `SECONDARY/`, or a source that is private or under copyright.
- One project document, `SECONDARY/HANDOFF.md`, written with `/handoff` and read with `/flood`.
- Commit or push only when asked.

### Skills

- `critique`: before building a plan of any size.
- `claude`: when writing a project's `CLAUDE.md`.
- `handoff` and `flood`: write and read the project document.
- `run`: start the app and look at a change.
- `code-review`: before pushing a larger change.
- `stale`: before a release, to correct the figures in the documents.
