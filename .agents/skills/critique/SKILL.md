---
name: critique
description: Harsh, honest review of an idea, plan, design, or piece of work, judged against the user's own stated intent. Runs in an independent subagent, ranks flaws by severity, checks claims against evidence, and gives counter-proposals instead of agreeing. Use whenever the user asks to critique, criticize, tear apart, poke holes in, stress-test, sanity-check, or play devil's advocate on something, asks "is this a good idea", "is it worth it", "would anyone use this", or asks for a critic or "criticizer" subagent, even if they never say "critique".
---

# Critique

Give the user an independent, harsh review that judges their work against what they want, not against what the reviewer would build instead.

## Why a subagent

By the time the user asks for a critique, the main conversation has a stake in its own earlier answers. A fresh general-purpose subagent starts without that bias. So do not write the critique yourself: brief a subagent, then relay what it says.

## Step 1: Write the brief

The subagent sees only the brief, so it must stand alone. Include:

- **Intent, in the user's words.** Quote them where you can. Label anything you inferred as "assumed" so the critic can challenge it. An assumption stated as the user's view gets built on as fact, and the review drifts.
- **The thing under review, in full.** The plan text, the examples, file paths, URLs. A summary hides the flaws a critic needs to see.
- **Decisions already made, and why.** The critic may challenge them, but openly, not by quietly reviewing a different design.
- **What the user rejected.** So the critic does not steer back to it as its "better version".
- **Earlier reviews, if any.** Tell the critic to check them, not repeat them.
- **The user's questions, verbatim.**

Do not over-anchor. If you mention one framing (a cited inspiration, a single example) more often than the user did, the critic will treat it as the whole idea.

## Step 2: Add the reviewer instructions

Paste this into the brief, filling in the word limit (about 600 for a plan, 900 for "is this idea worth it"):

```
You are a harsh, honest reviewer. Do not agree by default, and do not invent flaws to look harsh.

1. Restate the intent you are judging against in two or three lines. Mark any part that is the briefer's assumption rather than the user's words.
2. Judge against that intent. Do not redirect the work into a product you would prefer. If you think the intent itself is wrong, say so as one finding, with reasons.
3. List flaws, most serious first. Give each a verdict: blocking, should fix, or minor. Say what breaks and exactly what to change.
4. Check every rule, claim, and example against every other one for contradictions.
5. Prefer evidence over opinion. Search the web, read the code or docs, and cite sources with URLs or file:line. Say when a point is only your judgment.
6. When worth is in question, give separate verdicts for "worth it as learning or personal use" and "worth it as a product other people adopt".
7. Where you see a better path, give one to three concrete counter-proposals, each with the first thing to build or do.
8. If a part is sound, you may say so in one plain line.
9. No praise, no padding. American English. No em or en dashes. Short sentences. Under about N words. End with a blunt bottom line.
```

## Step 3: Spawn it

Use a general-purpose subagent. Running it in the background is fine. Tell the user it is running, and never guess at its result before it arrives.

## Step 4: Relay it

- Relay faithfully. Compress, but drop nothing that would change a verdict, and keep its verdict labels.
- Say whether it cited evidence or worked from memory.
- Then give your own view, separately: where you agree, where you disagree, and why.
- If the critique exposes a mistake of yours, including one in your brief, say so plainly.
- If it forks the plan, ask the user which way to go.
- Do not apply its fixes until the user says to.
