---
name: cleanup
description: Pick Claude Code sessions from a selection card and delete them.
disable-model-invocation: true
---

1. Run `~/.claude/skills/cleanup/scripts/list ${CLAUDE_SESSION_ID}`. Each line is id, date, project, and title, separated by tabs. If it prints nothing, say there are no other sessions and stop.
2. Show the sessions with one AskUserQuestion call, multiSelect on every question. Each option's label is the session title. Its description is the date and project. Split the sessions into questions of 2 to 4 options, at most 4 questions. Header each question "Sessions". If there is only one session, ask one question with the options Delete and Keep. If there are more than 16 sessions, show the next 16 in another call once the first is answered.
3. Run `~/.claude/skills/cleanup/scripts/delete <id> ...` with the ids of the chosen sessions. If none were chosen, delete nothing.
4. Reply in one line: how many sessions were deleted.
