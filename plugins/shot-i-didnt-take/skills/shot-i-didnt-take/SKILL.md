---
name: shot-i-didnt-take
description: Use when the user describes a moment they saw but couldn't photograph (hands on the handlebars, phone in the bag, it was over too fast) and wants it rebuilt as an image from memory, e.g. "I saw something I wanted to shoot", "rebuild this scene I saw", "/shot-i-didnt-take:shot-i-didnt-take", "想拍没拍下来", "帮我复原一个画面". Asks three rounds of questions, fills a scene card, writes the prompt from the card, generates with Gemini (photo, default) or OpenAI through Codex (memory painting), and revises one card cell at a time until the user says it's the one.
---

# shot-i-didnt-take — rebuild the photo you didn't take

Spoken memory → three rounds of questions → **scene card** → prompt built from the card → image → "what's wrong?" → change only those cells → new prompt → new image … until the user says "that's it".

Reply in the user's language. Card values stay in the user's words; prompts are always English.

The image is a reconstruction from memory, not a photograph. Say so once when you deliver the first image, and never call it a photo of what happened.

## Files

Shipped with this skill (read-only). `<skill dir>` below means this skill's base directory (shown when the skill loads):
- `scene-card.template.md`: the card format. Fixed; do not add cells.
- `prompt-rules.md`: how a card becomes a prompt, per route. **Read it before writing any prompt.**
- `scripts/gemini_image.py`: Gemini API call (needs `GEMINI_API_KEY`).
- `scripts/codex_image.sh`: OpenAI image through the Codex CLI.

User data: one folder per shot in `${SHOT_DIR:-$HOME/shot-i-didnt-take}/<YYYY-MM-DD>-<short-slug>/`:
- `card.md`: the current card (overwrite on each version; the revision log keeps history)
- `prompt-vN.txt`: the prompt for version N
- `vN.png|jpg|webp`: the image for version N

## 0. Preflight (silent, quick)

Check which routes exist, and remember the result:
- Gemini: `GEMINI_API_KEY` is set (`test -n "$GEMINI_API_KEY"`; never print the key).
- Codex: `command -v codex`.

Don't stop if neither exists; the prompt-only route still works. Mention what's missing only when it matters (step 4).

## 1. Three rounds of questions

Keep each round short. Accept "don't remember" for anything and write `don't remember` in that cell. Never push for detail the user doesn't have; a memory with gaps is still the memory.

**Round 1: one open question.**
> What did you see, and what made you want to stop and take the picture?

Then fill every cell you can from the answer. Write the "why I wanted to stop" line in the user's words.

**Round 2: only the empty cells.** Ask about each cell still empty, in one message, as a short numbered list. The cells:
1. Time & weather
2. Light: which direction it came from, what colour
3. You: where you were, how far away, at what eye height, moving or still
4. Main subject
5. Setting
6. People & what they were doing (bodies, clothes, gestures; **don't ask about faces**)
7. Colours
8. Mood
9. References: a photo, film or painter it felt like (optional)
10. Exclusions: what, if it showed up in the picture, would make it wrong

Also ask about any local object you are not sure how to draw (e.g. a head cloth, an offering): "what does it look like?" Put the answer in the card's cultural-objects table.

**Round 3: 2–3 follow-ups on the biggest gaps** that would change the picture most: usually the viewer's position (cell 3), the light, and how a key body position works (sitting sideways? holding what, in which hand?). Skip round 3 if nothing important is missing.

## 2. Write the card

Fill `scene-card.template.md`, save it as `card.md` in the shot folder, and show it to the user. Pick the aspect ratio from cell 3 and the subject (default 3:2 landscape; 2:3 if the user saw it as tall).

Route default: `gemini-photo` if Gemini is available, else `codex-memory-painting` if Codex is available, else `prompt-only`. If the user asks for a painting or a particular style, use `codex-memory-painting` (or the medium they named).

Ask: "Anything wrong on the card before I make the picture?" Edit cells if they say so.

## 3. Write the prompt

Read `prompt-rules.md`, then build the prompt for the chosen route from the **whole card**. Save it as `prompt-vN.txt`. Show it in a code block.

## 4. Generate

### Gemini (photo, default)

The Gemini API charges per image and image models have no free tier. **Before the first image of a session**, tell the user: model `gemini-nano-banana-2.1`, 1K, about 0.03–0.05 US dollars per image according to Google's pricing page in December 2026 (check https://ai.google.dev/gemini-api/docs/pricing for today's price), and that each revision is one more image. Wait for a clear yes. After that yes, each "what's wrong" round counts as asking for one more image; keep a running count ("image 3 so far, about 0.10 USD") in each reply. If they said "1K is fine, go" up front, that is the yes.

```bash
python3 "<skill dir>/scripts/gemini_image.py" --prompt-file "<shot>/prompt-vN.txt" --out "<shot>/vN" --aspect 3:2 --size 1K
```

- Exit 2 (no key): explain that the user needs a key from https://aistudio.google.com/apikey with billing on, exported as `GEMINI_API_KEY`. Offer the Codex route or prompt-only meanwhile.
- Exit 3: show the error verbatim. Don't retry blindly; a retry is another charge.
- Exit 4 (no image): read the saved `.response.json`, tell the user what it says. If it was a safety block, go to **When a route refuses**.

### OpenAI via Codex (memory painting)

Uses the image limits of the user's ChatGPT plan through the Codex CLI; no per-image charge from this tool. Takes one to several minutes: run it with a long command timeout (10 minutes), and tell the user it's working.

```bash
bash "<skill dir>/scripts/codex_image.sh" "<shot>/prompt-vN.txt" "<shot>/vN" 3:2
```

The last argument is the card's aspect ratio; this route only takes `3:2`, `2:3` or `1:1`, so use the nearest one.

- Exit 2: Codex not installed or not signed in.
- Exit 4 with `BLOCKED:`: go to **When a route refuses**.

### Prompt only

No route available, or the user wants to paste it themselves: print the prompt(s) as described in `prompt-rules.md` and tell them where to paste (gemini.google.com for photo, ChatGPT for the painting). Ask them to describe or attach the result so the loop can continue.

## 5. Show it and ask what's wrong

Read the image file (so you can see it), show the path, and check it against the card yourself first: anything on the exclusions list? Any postcard extras (decorations, landmarks, mountains) that the card doesn't have? Is the viewpoint the one in cell 3? Mention mismatches you see, briefly.

Then ask: **"What's wrong? Or is this it?"**

## 6. Revise one cell at a time

Map each thing the user says to the cell(s) it belongs to. Change **only those cells**, bump the version, add a revision-log row (version / cells changed / the user's words), save `card.md`, rebuild the whole prompt from the card into `prompt-v(N+1).txt`, and generate again (step 4). If a complaint doesn't fit any cell (e.g. "it looks too AI"), it belongs to the prompt rules, not the card: say so and adjust the capture sentence.

Don't change cells the user didn't mention, even if you think they'd help. If you think another cell is the real cause, say so and let them decide.

## 7. Done

When the user says this is it ("that's it", "就是它"), tell them the final image path and card path, and how many images were generated in total (and the Gemini cost estimate if that route was used). Stop there; no captions, posts, or galleries unless asked.

## When a route refuses

Some scenes with real-looking people, especially children, get refused by one model and accepted by another. Do **not** try rewordings to sneak the same request past a refusal. Instead offer, in this order:
1. the other route (Gemini ↔ Codex) if available,
2. the memory-painting style on the Codex route,
3. prompt-only, so the user can decide themselves.
Note the refusal in the revision log (`route refused: <reason>`).

## Rules

- (Maintainers: never write a dollar sign followed by a digit in this file. Claude Code treats it as an argument placeholder and replaces it.)

- People in the scene are usually real strangers, often children. Never aim for a recognisable face; cell 6 describes bodies and gestures, not faces.
- Never add details the user didn't give. "Don't remember" stays vague.
- Always quote the cost and wait for a yes before the first paid image.
- Never upload or share the images anywhere; they stay in the shot folder.
