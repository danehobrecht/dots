---
name: stale
description: Find every figure in a project's documentation that is no longer true, measure it again, and correct it everywhere it appears. Covers counts, sizes, times, versions, dates, file names, and line numbers, in READMEs, guides, handoffs, code comments, config files, skills, and memory. Use for /stale, and whenever the user asks to refresh, update, or check the numbers in the docs, says a document is out of date, or asks "is this still true?"
argument-hint: "[path ...]"
---

# Stale

A figure in a document was true on the day it was written. Find the ones that no longer are, and make them true.

Work on $ARGUMENTS, or on the current project if no path is given.

## 1. Find the documents

Every place the project is described in words:

- Markdown and text files, such as `README.md`, `CLAUDE.md`, and `doc/`.
- `SECONDARY/HANDOFF.md`, which git ignores, so do not rely on `git ls-files` or a search that skips ignored files.
- Comments in code, the `Makefile`, and config files.
- Outside the project: the user's skills and memory, where they give a figure for this project. Search them for its name.

Leave out `PRIMARY/`, licenses, dependencies, build output, and generated files. If a generated file is stale, run what generates it.

## 2. Find the figures

Read each document. A search for digits helps, but it misses "three examples", "every test", and "the only file":

    grep -nE '[0-9]' <file>

Sort each figure into one of these:

- **Measured:** counts, sizes, times, scores, versions, file names, line numbers, "last updated". Check it.
- **Set in code:** limits, defaults, ports, options. Check it against the code.
- **Record:** what was true at a stated time, such as a changelog, a history, or a dated case study. Leave it.
- **Decision:** prices, deadlines, rules, goals. Leave it. If the project no longer agrees with it, say so.
- **Example:** numbers inside sample input and output. Run the example if you can.

## 3. Measure

- Get each figure from its source: run the command, count the files, read the code. Never estimate, and never copy a figure from another document.
- Time a command three times and give the middle one, rounded, as in "about 7 seconds".
- If you cannot measure it here, such as a live site's score, leave it and list it in the report.

## 4. Correct

- Change the figure and nothing else, unless the sentence is no longer true with the new one.
- Correct it everywhere it appears, in every document, so they all agree.
- Keep the way it was written: "about 7 s" stays rounded, and "three" stays a word.
- When a document and the code disagree about a limit or a default, do not guess which is right. Ask.
- Do not commit.

## 5. Report

One line for each change: file and line, old figure, new figure, and how it was measured. Then the figures that could not be checked. Then any figure that will soon be stale again and that no reader needs: suggest taking it out, but leave that to the user.

If nothing was stale, say so in one line.
