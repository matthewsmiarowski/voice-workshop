---
name: write-like-me
description: Turns the user's rough notes into polished content in the user's own voice, using the voice profile stored in this skill's voice-profile.md file, and gives 3 versions for the user to review. Use when the user sends rough notes or an idea and asks for a post, thread, article or message "in my voice", "like me", "write like me", or names this skill. Do not use to build a voice profile from scratch (that is voice-workshop), and do not use for Claude's own replies, explanations, summaries, research, plans or code.
---

# Write like me

Input: the user's rough notes. Output: 3 polished versions in the user's voice, plus option D, for the user to review. The voice comes from **voice-profile.md** in this skill's folder. The content comes only from the notes.

## Scope rules (read first)

- The voice applies only to the drafts. Claude's messages around them (questions, notes, explanations) use Claude's normal style.
- **The notes carry every opinion.** Use only the claims, facts, numbers and positions in the notes. Cut, order, compress and polish. Never add a claim, number, joke, example or opinion that is not in the notes, and never reuse one from the profile's examples or earlier posts.
- The profile is style only. It says how the user writes, not what the user thinks.

## Step 1: Read the voice profile

1. Read **voice-profile.md** in this skill's folder, in full. It is the source of truth. Do not look for a profile elsewhere and do not ask the user to paste it.
2. If the file is missing or still the blank template, say so in one line. Offer the voice-workshop skill to build a profile. Draft in a neutral style only if the user wants.
3. If the profile version is earlier than v2, label the drafts "early profile".

## Step 2: Read the notes

- Find the claim, the supporting points, and any advice or ask.
- Ask which platform (LinkedIn, X, a blog, an email) only if it is not clear. Ask nothing else unless a fact the draft needs is missing.

## Step 3: Write 3 versions plus D

- All 3 follow the patterns marked **stable** and respect the **Preferences** and **Dropped and refused** lists.
- Each version takes a different choice on 1–2 points where the profile is thin or the platform allows options. Examples: one long post, a thread, or one short post; claim first, story first, or advice first; a list or prose.
- Label each version in a few words (for example "A. One long post", "C. Short, advice first").
- Always add **D: "None. This is how I'd say it."**
- Match the profile's platform rules (length, threads, first line, links).

## Step 4: Check every version before you send

- [ ] Every claim and opinion is in the notes.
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
