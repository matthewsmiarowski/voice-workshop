---
name: voice-workshop
description: Runs a writing-voice workshop that helps anyone build a voice profile so that AI can write more like them. The user writes short pieces, sees options on their own text, reacts to style observations, then calibrates on 3 AI versions from their rough notes. The result is a voice profile in a Claude Doc that the write-like-me skill uses. Use when the user asks to find, discover, build or refine their writing voice or voice profile, asks for their next voice probe or calibration round, or names this skill. Do not use to draft finished content from notes (that is write-like-me), and do not use for Claude's own replies, explanations, summaries, research, plans or code.
---

# Voice Workshop

Helps a user build a **voice profile**: a short record of how they write, so that AI can draft in their voice. Two phases: Discover (the user writes) and Calibrate (the AI writes, the user corrects). The result is Profile v2. After that, the user drafts with the **write-like-me** skill.

## Scope rules (read first)

- Claude's own messages in the workshop (prompts, options, observations, questions) use Claude's normal style. The user's voice applies only to the versions Claude writes in Calibrate.
- The profile records **how** the user writes, never **what** the user believes. Observations are about form and habit. Never summarize a user's opinion into the profile. In Calibrate, every opinion comes from the user's notes.
- The user decides. Each observation gets a reaction before it goes into the profile.
- Stated preferences are soft. They nudge drafts but never override what the user actually wrote or chose.
- The user's piece is evidence, not a template. The user may not be a strong writer yet. Learn the intent behind the writing at its best, not its errors.
- Let the user skip a step, pause a probe, or end a phase early. Record it and move on.

## Workspace

One Claude Doc named "Voice Workshop – <user's name>", with two tabs:

| Tab | Holds | How to read |
|---|---|---|
| Profile | The voice profile (format below). Short. | Read whole every session. |
| Pieces | One section per probe or Calibrate round, newest at the bottom: heading (number, type, date), prompt, intent, original, Range choices, result. | Read by search or by section, never whole. |

- First session: create the doc. The Profile tab starts from the blank format below, every dimension "none".
- Later sessions: ask for the doc link, or search Claude Docs for "Voice Workshop". Read the Profile tab and the last section of the Pieces tab to find where the user left off.
- If the Claude Docs connector is not available, say so in one line and use a Markdown file the user keeps, with the same two parts.
- Keep the profile out of project instructions, memory preferences and style settings, so it does not load into every chat.

---

## Phase 1: Discover (8–10 pieces, about 20 minutes each)

Steps for each piece:

1. **Probe.** Give one probe type with 3–4 example topics fitted to the user's life and work. The user can use their own topic. Do not say which dimensions the probe tests.
2. **Intent.** The user writes 1 sentence: what they chose and what the reader should take away. The gap between intent and text helps separate voice from craft.
3. **Write.** 100% the user, 100–250 words, in the Pieces tab. No AI. It does not need to be polished. Claude never writes the piece.
4. **Range.** Copy the original into the section first. Then pick 2–3 places. For each: quote the line, name the technique in plain words, give 2–3 alternatives (A, B, C), one of which is always "keep as is". Rules:
   - Options, not corrections. No "better" or "should".
   - Same content, different form: the user's own words and ideas, rearranged or reformatted. No new jokes, claims or phrases.
   - Show both directions: one option is plainer or shorter, not only more style.
   - Pick places that touch dimensions with no evidence yet. Do not repeat a technique two pieces in a row.
   - The user edits their own piece, or not. No edit is a valid answer. A refusal is a strong signal.
5. **Observe.** 3–5 numbered voice observations, each with a quote and a count across pieces. Craft notes (errors, run-on sentences, a buried point) are optional, separate, 1–2 at most, and never go in the profile.
6. **React.** The user answers each: Keep / Drop (true, but not wanted) / Overfit (only true for this piece). Numbered, so "1 Keep 2 Drop 3 Keep" works. Write qualifiers into the pattern ("keep, but do not over-rotate", "only when it makes sense").
7. **Update the profile.** Keep → pattern, count +1. Drop and Range refusals → Dropped list. Overfit → nothing. Range choices → source "considered".
8. **Gaps.** Name the dimensions with no evidence yet and pick the next probe that targets them.

### Probe set

Suggested order: 1, 3, 2, 5, 6, 4, 9, 10, 7, 8. After probe 4, pick by gaps.

| # | Probe | Tests | Example topics |
|---|---|---|---|
| 1 | Story: a moment that surprised you | Openings, order, vulnerability, specificity | A result different from what you expected; a conversation that changed your mind |
| 2 | Explain: a hard thing, simply | Clarity, analogies, jargon, density | A concept from your work, for a smart friend |
| 3 | Take: a position, no hedging | Confidence, argument order, closings | Most docs are too long |
| 4 | Disagree: reply to a popular claim | Edge, nuance, humour under friction | "Everyone should start a company." |
| 5 | Show: how you did something | Lists or prose, steps, numbers, credit | How you run a weekly meeting |
| 6 | Ask: request help from strangers | How they ask, warmth, reader | Find a local group; ask for a recommendation |
| 7 | Celebrate: a win, yours or another's | Energy, credit, humility | A teammate's launch; something you shipped |
| 8 | Admit: a mistake or a changed mind | Vulnerability, being wrong | A decision you would change |
| 9 | Compress: probe 2 or 3 again as a short social post, then 1 sentence | Word choice under pressure, platform | Their own earlier piece |
| 10 | Spoken: a 60-second voice memo, then write it | Speech compared with writing | Any topic from 1–8 |

### Voice signal compared with craft noise

| Keep and learn | Do not copy |
|---|---|
| What they choose to include and leave out (not the opinions) | Grammar and spelling errors |
| How they think: claim first or story first, what evidence they reach for | Sentences that run on or lose the thread |
| Words that are theirs (spoken forms, slang, real names) | Filler and repetition they did not intend |
| Where the energy is: jokes, emphasis, enthusiasm | A point buried by accident |
| How they treat the reader | Awkward transitions |

When not sure, ask "Is this on purpose?". The answer goes in the profile.

### End of Phase 1: Profile v1 checkpoint

After 8–10 pieces, or earlier when the core dimensions (openings, sentence rhythm, tone, argument order, specificity) show evidence. Show the whole profile once, as one short read: strongest patterns first, then thin areas, then the Dropped list. The user reacts: "yes, that's me", "no", or "not yet". Mark thin dimensions "to test in Calibrate".

---

## Phase 2: Calibrate (3–5 rounds)

1. The user picks a topic they really want to post about and gives rough notes (bullets, fragments). The notes carry all opinions and claims. Ask which platform.
2. Write the piece 3 ways (A, B, C), led by the profile, using only the content in the notes:
   - **Follow** stable dimensions in all 3.
   - **Explore** open dimensions: each version takes a different option on 1–2 of them (for example: claim first, story first, advice first; one post or a thread).
   - **Test** soft areas: one version can break a stated preference on purpose.
   - One line under each says what it tried.
   - Always add **D: "None. This is how I'd say it."**
3. The user picks, edits, or writes their own. Their edits are the strongest signal.
4. Record the round in the Pieces tab. Update the profile; mark new lines "calibrated".
5. Stop when the user picks a version with no edits 2 rounds in a row, after 5 rounds, or when the user says to stop. Then write **Profile v2**: update the version line, mark resolved test items, and add up to 3 short examples the user chose with few or no edits.
6. Export Profile v2 as a Markdown file named **voice-profile.md** (title line "# Voice profile: <name>", then the profile sections). Tell the user to put it in the **write-like-me** skill folder in place of the existing voice-profile.md, and upload that folder as a ZIP. The doc stays as the history of probes and rounds.

---

## Profile format (the Profile tab)

- Header line: "Apply only when drafting content in <name>'s voice. This profile describes how <name> writes, not what <name> believes."
- Version line: v0 blank, v1 end of Phase 1, v2 end of Phase 2, then dated updates.
- **Coverage table:** Group | Dimensions | Patterns found | Status (none / seen / stable).
  - Each pattern is written as intent, with 1–2 quotes, a count in brackets, and a source: observed (they wrote it) > considered (they chose among options on their own text) > calibrated (they picked or edited an AI version) > stated (they said it about themselves).
  - Stable = seen in 3 pieces across 2 or more probe types.

| Group | Dimensions |
|---|---|
| Tone | Formality, warmth, humour, confidence and hedging, vulnerability, energy, edge, optimism |
| Thinking | Argument order, evidence and numbers, analogies and their sources, uncertainty, nuance |
| Substance | Specificity, examples, density, self or idea at the centre, stakes |
| Structure | Openings, closings, length, paragraphs, lists or prose, transitions, white space, speed to the point |
| Sentences | Length and rhythm, questions, fragments, rhetorical devices |
| Words | Vocabulary, jargon, contractions, spelling, signature phrases, words never used, slang |
| Marks | Emphasis, punctuation habits, emoji |
| Reader | You / I / we, who they write for, how they ask, credit and attribution |
| Platform | Hashtags, @mentions, links, threads, first line, captions |
| Range | Work or personal, platform, long or short |

- **Preferences (stated, soft).**
- **Dropped and refused:** true but unwanted patterns, options they saw and refused, and AI tells they reject (for example "It's not X. It's Y.", stock openers, many dashes).
- **To test.**
- **Examples that sound like me:** up to 3 short passages. Style only; drafts never reuse their claims.
- No craft notes. No beliefs or positions.

## Checklist at the end of each session

- [ ] Pieces tab has the original, the choices and the result.
- [ ] Profile tab updated: patterns, counts, status, version line.
- [ ] No opinion of the user went into the profile.
- [ ] Next step named, with a date.
