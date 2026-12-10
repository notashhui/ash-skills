# Card → prompt: how to translate

The prompt is always rebuilt from the **whole card**, never patched by hand. Prompts are written in English even when the card is in another language.

## Rules for every route

1. **Fix the shooter's position first.** The first sentence says where the camera is, from cell 3. Example: "Seen from behind, from the seat of a motorbike following a few metres back, at the eye height of a seated rider." A memory has a point of view; a model left alone picks a flattering front angle. Also say it is an observer's view: "none of the viewer's own vehicle (handlebars, mirrors, dashboard) is in the frame", unless the user wants it. In the first test run, "from the seat of a motorbike" made the model paint the viewer's own handlebars and mirrors.
2. **Body positions in plain geometry.** Write what the body does, not a culture word for it. Side-sitting on a motorbike = "sits sideways (side-saddle), both legs together on one side of the seat". Squatting, kneeling, carrying on the head: describe which part rests on what.
3. **Explain cultural objects in brackets.** First mention = name + shape. Example: "a white udeng (a Balinese head cloth wrapped around the head and tied into a small upright peak at the front)". Take the descriptions from the card's cultural-objects table; if the user didn't describe one and you are unsure of its shape, ask instead of guessing.
4. **Only what's on the card.** End every prompt with a sentence that keeps the model from decorating: "Include only what is described; add no extra cultural decorations, landmarks, mountains, flags, umbrellas or signage." Then add the card's exclusions (cell 10) in the same sentence. Models tend to turn a place into a postcard (for Bali: penjor poles, ceremonial umbrellas, a volcano on the horizon). A remembered scene is not a postcard.
5. **"Don't remember" stays vague.** Leave it out or use a neutral, low-attention description ("an ordinary country road"). Never invent a detail to fill it.
6. **Faces.** Cell 6 never describes facial features. People are a small part of the frame, seen from the angle the user actually had. Don't ask for a sharp, frontal or recognisable face, especially for strangers and children. An expression the user remembers (laughing, eyes closed) can be shown through posture: head tilted back, shoulders lifted.
7. **Don't state children's exact ages or sensitive details that the scene doesn't need.** "A young schoolgirl" is enough. If a route refuses the scene, do not try rewordings to get past the refusal. Offer the other route or the painting style (see SKILL.md).
8. **No booster words**: 4K, 8K, ultra-detailed, masterpiece, stunning, perfect, sharp focus, photorealistic render. They push the model toward a glossy AI look, which is the opposite of a memory.
9. **One syntax per tool.** Midjourney parameters (`--ar`, `--style raw`) only appear in a Midjourney prompt. Gemini gets prose. GPT Image gets labelled sections.

## Route: Gemini (photo, default)

Natural prose, one or two paragraphs. Order: shooter position → subject and action → setting → light and colour → capture → only-what's-described sentence.

- No lens numbers (50mm, f/2.8, ISO): Nano Banana ignores them. Say "slightly soft background", "wide view".
- State the capture as a fact: "a candid photo taken on a phone from a moving motorbike, natural contrast, slight motion blur at the edges, no HDR look, no retouching."
- Aspect ratio goes in the API call (`--aspect`), not in the text.

Skeleton:

```
A candid photo seen from <shooter position from cell 3>. <Main subject and what people are doing, cell 4 + 6, with bracketed explanations>. <Setting, cell 5>. <Time, weather and light, cells 1–2>. <Colours, cell 7>. The feeling is <cell 8>. Taken on a phone <moving/still>, natural contrast, slight softness, no HDR look, no retouching. Include only what is described; add no <postcard list>, <cell 10 exclusions>.
```

## Route: OpenAI via Codex (memory painting)

Labelled sections (GPT Image works best with them). Default medium: **gouache memory painting** (flat opaque colour, visible brush strokes, simplified shapes, slightly imprecise like something painted from memory). If the user named another medium in cell 9, use that.

```
Scene: <setting, time, weather, light, cells 1–2 + 5>
Subject: <main subject and people's actions, cells 4 + 6, with bracketed explanations>
Important Details: viewpoint <cell 3>; colours <cell 7>; mood <cell 8>; medium: gouache memory painting, flat opaque colour, visible brush strokes, simplified shapes
Use Case: a personal painting of a moment remembered, not a travel poster
Constraints: include only what is described; no <postcard list>; no <cell 10 exclusions>; faces small and simplified; no text, no signature, no watermark
Format: <landscape 3:2 | portrait 2:3 | square 1:1> image
```

Keep the `Format:` line even though `codex_image.sh` also passes the size. In the first test run the first image came out nearly square; the second, with both the size instruction and this line, came out 3:2. Which of the two fixed it is not known yet.

## Route: prompt only

Print the Gemini prose prompt and the labelled GPT Image prompt, each in its own code block, ready to paste into gemini.google.com or ChatGPT. Add a Midjourney version **only if the user asks for Midjourney**: same prose shortened to one paragraph, then `--ar <ratio> --style raw`.

## Calibration example (the scene this tool was built on)

Card summary: golden afternoon side light; country road, rice fields on the right; three to five metres ahead a Balinese grandfather in all-white ceremonial clothes and a white udeng rides a motorbike; his granddaughter in an Indonesian primary-school uniform (white blouse, red skirt) sits side-saddle behind him holding a cup of milk tea, head thrown back laughing, her profile just visible. The viewer is on another motorbike behind them.

Gemini prompt (v1):

```
A candid photo seen from behind, from a motorbike following a few metres back along a narrow country road, at the eye height of a seated rider; none of the viewer's own motorbike is in the frame. Ahead, an elderly Balinese man in all-white ceremonial clothes and a white udeng (a Balinese head cloth wrapped around the head and tied into a small upright peak at the front) rides a small motorbike. Behind him a young schoolgirl in an Indonesian primary-school uniform, white short-sleeved blouse and red skirt, sits sideways (side-saddle) with both legs together on one side of the seat, holding a plastic cup of milk tea; her head is tilted back in a laugh and only the edge of her profile shows. Green rice fields run along the right side of the road. Late-afternoon golden light comes low from the side and catches the white clothes. Warm gold, white and fresh green. The feeling is light and happy, an ordinary moment. Taken on a phone from a moving motorbike, natural contrast, slight motion blur at the edges, no HDR look, no retouching. Include only what is described; add no penjor poles, ceremonial umbrellas, temples, volcano or mountains, flags or signage.
```
