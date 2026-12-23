---
name: etymology
description: Break a word into its roots so the user sees why the thing is called what it is. Use for /etymology followed by a word, and whenever the user asks where a word comes from, what it literally means, or why something is named the way it is, such as "why is it called a reciprocal?"
---

# Etymology

Explain the word $ARGUMENTS so its name stops being a black box.

1. **Source.** Trace the word to its origin: the language, the original word, and its parts (prefix, root, suffix), each with its literal meaning.
2. **Literally.** Put the parts back together in plain words.
3. **Why the name fits.** Show how the literal meaning leads to today's meaning, in the field the user is most likely asking about. This is the point of the skill: the moment the name makes sense.
4. **Think of.** One everyday word from the same family that the user already knows, written as a bridge: "*reciprocal* is to numbers what *reciprocate* is to favors." A familiar word is the handle the new one hangs on, so always give one.
5. **Related.** One or two more words with the same root, only if they help it stick.

Etymologies are easy to invent and hard to check by feel, so check in this order and stop at the first that settles it:

1. What you know, when you are sure of it.
2. Wiktionary: run `scripts/lookup.sh <word>` from this skill's folder. It prints the word's Etymology sections. Cite Wiktionary.
3. A web search, only if Wiktionary has nothing. Name sites often contradict each other, so say so and cite them.

Check each use of the word separately. A use that steps 1 and 2 don't settle gets the web search; don't stop at "couldn't confirm".

When a word has more than one use, such as a surname and a noun, give each its own section, headed by the use, with all five fields.

If a well-known story goes with the word, address it, because the user may already believe it. Say whether it is true, and if it belongs to a different word, name that word: the "missing the mark" story behind *sin* is about the Greek *hamartia*, the word English Bibles translate as *sin*.

Say when an origin is uncertain or disputed. Never present a folk etymology as fact.

Keep it short and plain. American English. No em or en dashes.

## Example

**reciprocal**

From Latin *reciprocus*, "moving back and forth", from *re-* "back" and *pro-* "forward".

Literally: going back and forth.

Why the name fits: the reciprocal of 2 is 1/2, and the reciprocal of 1/2 is 2 again. Each turns into the other, back and forth, and together they multiply to 1.

Think of: *reciprocate*, to give back in return. *Reciprocal* is to numbers what *reciprocate* is to favors.

Related: *reciprocity*, a fair back-and-forth exchange.
