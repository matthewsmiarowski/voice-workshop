# Voice Workshop

Two Claude skills that help AI write more like you.

Most advice says "give the AI your past writing". That fails if you do not have past writing you like. These skills build your voice from new writing instead:

1. **voice-workshop** runs a short workshop. You write 8–10 short pieces yourself, see options on your own text, and react to observations about your style. Then you calibrate: the AI writes 3 versions from your rough notes, and you pick or edit. The result is your **voice profile**.
2. **write-like-me** first helps you shape your rough notes into a clear piece, then turns them into 3 polished versions in your voice, using that profile. You review and pick.

The profile records **how** you write, never **what** you believe. Every opinion in a draft comes from your notes.

## What is in this repo

```
skills/
├── voice-workshop/
│   └── SKILL.md                    # runs the workshop (Discover, then Calibrate)
└── write-like-me/
    ├── SKILL.md                    # drafts from your profile
    ├── voice-profile.md            # your profile goes here (blank to start)
    └── voice-profile-template.md   # a blank copy, for reference
```

## How to use it

### 1. Install voice-workshop

1. Zip the `skills/voice-workshop` folder (the folder itself, not only its contents), or run `./package.sh`.
2. In claude.ai, go to **Customize > Skills**, click **+**, then **+ Create skill**, then **Upload a skill**, and choose the ZIP. If your sidebar shows **Plugins**, go to claude.ai/plugins, click **Add**, then **Upload plugin**.
3. Turn the skill on.

See [Use skills in Claude](https://support.claude.com/en/articles/12512180-use-skills-in-claude) for the current steps.

### 2. Build your voice profile

1. Start a new chat and say: "Run the voice workshop with me."
2. The skill creates a "Voice Workshop" doc with a **Profile** tab and a **Pieces** tab. It works best with the Claude Docs connector. Without it, the skill keeps the profile in a Markdown file.
3. **Phase 1: Discover (8–10 pieces, about 20 minutes each).** For each piece you get a prompt type (a story, a take, an explanation, an ask…). You write 100–250 words yourself, with no AI. The skill shows 2–3 options on your own text, then gives 3–5 observations. You answer each with Keep, Drop or Overfit.
4. **Phase 2: Calibrate (3–5 rounds).** You give rough notes for a real post. The skill writes 3 versions plus option D ("None. This is how I'd say it."). You pick or edit. Stop when you pick a version with no edits, or when you feel it has enough.
5. At the end, the skill exports **Profile v2** as `voice-profile.md`.

You can skip steps or stop early. The workshop is a guide, not a test.

### 3. Install write-like-me with your profile

1. Replace `skills/write-like-me/voice-profile.md` with the file from the workshop. Keep the file name.
2. Zip the `skills/write-like-me` folder, or run `./package.sh`.
3. Upload it the same way as step 1.

### 4. Write

Start a new chat, say "write like me", and paste rough notes. The skill first shows the shape of your piece: the takeaway, the reader, the problem, the claim, the supporting points, the evidence and the ask, each marked clear, thin or missing. If the takeaway is generic or an important part is missing, it asks you at most 3 short questions. It never fills a gap itself. Say "just draft it" to skip the questions.

Then you get 3 versions plus D, a character count for X, and short critical notes.

When you post, send the final text back. The skill gives you the exact lines to update in `voice-profile.md`. Every few posts, apply them and upload the skill again.

## Principles

- **You write every word in Discover.** The AI observes and shows options. It never writes your piece.
- **You decide.** Every observation gets your reaction before it goes into the profile.
- **Your writing is evidence, not a template.** The profile describes your writing at its best, not its errors.
- **Style only.** The profile never stores your opinions. Drafts use only the claims in your notes.
- **Stated preferences are soft.** What you write and choose beats what you say about your writing.
- **The voice applies only when you ask.** Claude's normal replies stay in Claude's normal style.

## Privacy

`voice-profile.md` holds quotes from your writing. If you fork this repo, do not commit your own profile to a public repo unless you want to share it.

## License

MIT. See `LICENSE`.
