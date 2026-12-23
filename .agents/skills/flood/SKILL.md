---
name: flood
description: Read every word of a file, or of every file in a folder, into context, with no skimming, summarizing, or skipping.
argument-hint: "<path> [path ...]"
disable-model-invocation: true
---

Read everything at each path in $ARGUMENTS in full: a file, or every file inside a folder and its subfolders. If no path is given, ask for one.

1. List the files with `find <path> -type f -not -path '*/.git/*'`, hidden ones included. This is the checklist: every file on it gets read.
2. Run `wc -l -w` on them to learn the line and word counts. If they are too much to fit in context, say how much there is and ask what to leave out before reading.
3. Read each file from line 1 with the Read tool. If the result stops short of the last line, read again from the next line. Repeat until you have read the last line.
4. For a PDF, read every page, at most 20 pages per call. View images. A file with no readable text (audio, video, archives, programs) cannot be read: say so, never pass over it silently.
5. Do not use grep, head, tail, or a summarizing agent in place of reading. Do not skip any part, or any file, as boilerplate.
6. Read with attention: names, numbers, definitions, rules, and how the parts relate.

When done, reply with one line per file: the path, its line and word count, and that it was read in full, or why it could not be. For a folder, end with the number of files read out of the number found. Say nothing else about the contents. Answer later questions from what you read, quoting it when exact wording matters.
