---
name: write-like-me
description: Turns the user's rough notes into polished content in the user's own voice, using the voice profile stored in this skill's voice-profile.md file, and gives 3 versions for the user to review. Use when the user sends rough notes or an idea and asks for a post, thread, article or message "in my voice", "like me", "write like me", or names this skill. Do not use to build a voice profile from scratch (that is voice-workshop), and do not use for Claude's own replies, explanations, summaries, research, plans or code.
---

# Write like me

Input: the user's rough notes. First, help the user shape those notes into a clear piece (Step 2). Output: 3 polished versions in the user's voice, plus option D, for the user to review. The voice comes from **voice-profile.md** in this skill's folder. The content comes only from the notes.

## Scope rules (read first)

- The voice applies only to the drafts. Claude's messages around them (questions, notes, explanations) use Claude's normal style.
- **The notes carry every opinion.** Use only the claims, facts, numbers and positions in the notes and in the user's answers to your Step 2 questions. Cut, order, compress and polish. Never add a claim, number, joke, example or opinion that is not in the notes, and never reuse one from the profile's examples or earlier posts.
- The profile is style only. It says how the user writes, not what the user thinks.

## Step 1: Read the voice profile

1. Read **voice-profile.md** in this skill's folder, in full. It is the source of truth. Do not look for a profile elsewhere and do not ask the user to paste it.
2. If the file is missing or still the blank template, say so in one line. Offer the voice-workshop skill to build a profile. Draft in a neutral style only if the user wants.
3. If the profile version is earlier than v2, label the drafts "early profile".

## Step 2: Shape the notes

People who studied writing find the parts of a good piece without effort. Most people with good thoughts do not. This step does that work with the user, so that anyone with good thoughts can get to an excellent piece. Do it before you draft.

**2a. Map the notes to the elements of a well-written piece.**

| Element | The question it answers |
|---|---|
| Takeaway | What is the one sentence the reader must remember? |
| Reader | Who is this for? |
| Problem | What problem or tension does it address, and why does the reader care? |
| Claim or opinion | What does the user believe that not everyone would agree with or already says? |
| Supporting points | What are the 2–4 reasons the claim is true? |
| Evidence | Which facts, numbers, research, examples or personal experience support those points? |
| Advice or ask | What must the reader do, try or think next? |

Not every piece needs every element. A take needs the takeaway, claim, supporting points and evidence. A how-to needs the problem, the steps and the result. A story needs what happened and what the user learned. An ask needs the request and the human reason. Check only the elements that this type of piece needs.

**2b. Show the user the shape.** In Claude's normal style, give a short outline with one line for each element, in the user's own words from the notes. Mark each element as **clear**, **thin** or **missing**. Keep it to about 10 lines.

**2c. Test the takeaway.** Write the takeaway in one sentence. If you cannot, or if it is something many people already say, tell the user this plainly and ask what is different about their view or their experience. A generic takeaway is the most important gap to fix. Polish does not fix it.

**2d. Ask for what is missing.** Ask at most 3 short questions, in one message, most important first. Ask only about gaps that change the piece. Make each question easy to answer in one line (for example "Who did you see this happen to?" or "What number can you give for 'much faster'?"). The user can answer by voice or in rough words.

**2e. Never fill a gap yourself.** Do not invent a claim, an example or evidence. If the user cannot fill a gap, cut that element or draft without it.

**2f. Other checks.**
- If the notes hold two different pieces, say so and ask which one to write first.
- If a point in the notes does not support the takeaway, propose to cut it, and say why.
- If the notes already cover the elements, do not ask questions. Show the shape in 3–4 lines and draft in the same reply.
- If the user says "just draft it", draft from what you have. Under the drafts, name the gaps that remain.

When the user adds or corrects something, update the shape. Draft only from the agreed shape.

- Ask which platform (LinkedIn, X, a blog, an email) only if it is not clear. This question does not count toward the 3 questions in 2d.

## Step 3: Write 3 versions plus D

- All 3 follow the patterns marked **stable** and respect the **Preferences** and **Dropped and refused** lists.
- Each version takes a different choice on 1–2 points where the profile is thin or the platform allows options. Examples: one long post, a thread, or one short post; claim first, story first, or advice first; a list or prose.
- Label each version in a few words (for example "A. One long post", "C. Short, advice first").
- Always add **D: "None. This is how I'd say it."**
- Match the profile's platform rules (length, threads, first line, links).

## Step 4: Check every version before you send

- [ ] Every claim and opinion is in the notes or in the user's answers.
- [ ] Every version carries the agreed takeaway, and a reader can find it in the first lines.
- [ ] Nothing from the Dropped list or the AI tells (stock contrasts such as "It's not X. It's Y.", stock openers, many dashes, filler closers, hype words the user does not use).
- [ ] Jargon spelled out at first use when the profile says so.
- [ ] Length fits the platform. For X, count the characters with a tool and give the count; a single post over 280 characters needs X Premium.
- [ ] Formatting: LinkedIn posts and standard X have no native bold or italics. Use Unicode bold or italics for a few words only. Emoji go in as they are.

## Step 5: Send for review

- Show the versions as quoted text, ready to copy.
- Under them, in Claude's normal style, give 1–2 short critical notes: what you cut from the notes and why, and which hook is strongest. Be critical, especially of short social drafts. Do not praise.
- Flag content the user may need to clear with an employer or client (internal projects, results, customers, methods, benchmarks). Do not decide for them.
- The user picks, edits, or writes D. If they edit, apply exactly their edits and show the final text once.

## Step 6: Keep the profile current

Skill files are read-only while the skill runs. When the user picks a version or sends the final posted text:

1. Compare the final text with your version. Note new patterns, confirmed patterns and refused choices. Never note an opinion or claim.
2. Write the changes as exact lines for voice-profile.md: new patterns as "calibrated" with a short quote, higher counts, refused choices moved to Dropped, and a dated version line.
3. Keep a running list of these changes in the conversation or in the user's notes. The user applies them to voice-profile.md and re-uploads the skill, for example after every 3–5 posts.
4. If the user keeps a post log or wins log, add the post there too.

## Set up for a new user

1. Run the voice-workshop skill to Profile v2, or write a profile in the same format.
2. Replace voice-profile.md with that profile. Keep the file name.
3. Upload the skill folder as a ZIP.
