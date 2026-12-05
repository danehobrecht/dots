---
name: flood
description: Read every word of a file into context, with no skimming, summarizing, or skipping.
argument-hint: "<path> [path ...]"
disable-model-invocation: true
---

Read each file named in $ARGUMENTS in full. If no path is given, ask for one.

1. Run `wc -l -w <path>` to learn the line and word count.
2. Read the file from line 1 with the Read tool. If the result stops short of the last line, read again from the next line. Repeat until you have read the last line.
3. For a PDF, read every page, at most 20 pages per call.
4. Do not use grep, head, tail, or a summarizing agent in place of reading. Do not skip any part as boilerplate.
5. Read with attention: names, numbers, definitions, rules, and how the parts relate.

When done, reply with one line per file: the path, its line and word count, and that it was read in full. Say nothing else about the contents. Answer later questions from what you read, quoting it when exact wording matters.
