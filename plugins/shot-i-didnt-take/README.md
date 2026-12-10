# shot-i-didnt-take

Tell it about a photo you saw but couldn't take; it rebuilds the picture from your memory.

> **These images are AI reconstructions of a memory, not photographs.** Nothing here is evidence that a moment looked exactly this way.

## Why I built it

I ride a motorbike around Bali, and the best pictures happen when both my hands are on the handlebars. Once I saw one I couldn't stop for, rebuilt it at home with AI, and posted it. People liked it, and I wanted a repeatable way to do it.

The test scene I built it with: a golden afternoon, a country road with rice fields on the right, and a few metres ahead a grandfather in white ceremonial clothes on a motorbike, his granddaughter in her school uniform sitting sideways behind him, laughing, holding a cup of milk tea.

## What it does

- You describe the moment out loud. It asks three short rounds of questions: what you saw and why you wanted to stop; then only the details still missing (light, where you were, colours, what would make it wrong); then two or three follow-ups. "I don't remember" is always a fine answer.
- It fills a **scene card**: ten fixed cells, from time and light to "what would make it wrong".
- It writes the prompt from the card, then makes the image:
  - **Gemini** (Nano Banana, photo look). Default.
  - **OpenAI through the Codex CLI** (gouache "memory painting" look), for when you want a painting or when the photo route refuses.
  - **Prompt only**, if you have neither: paste it into Gemini or ChatGPT yourself.
- You say what's wrong ("she sat on the other side", "the light was lower"). It changes only those cells on the card, rebuilds the prompt, and makes a new image. Repeat until you say "that's it".

Things it does on purpose, learned from the first scene:
- Writes body positions as geometry ("sits sideways, both legs on one side of the seat"), not a culture word the model may not know.
- Explains local objects in brackets ("udeng (a Balinese head cloth tied into a small peak at the front)").
- Fixes your viewpoint in the first sentence ("seen from behind, from a motorbike a few metres back").
- Tells the model to add nothing that isn't on the card. Left alone, models turned my Bali road into a postcard: decorated bamboo poles, ceremonial umbrellas, a volcano.

## Faces, strangers and children

The people in these moments are usually strangers, and often children. By default the tool does not aim for a recognisable face: the card describes bodies, clothes and gestures, never facial features, and people stay at the distance you actually saw them. If one model refuses a scene, it offers the other route or the painting style. It does not try to reword its way past a refusal.

## Setup

You need [Claude Code](https://code.claude.com), plus at least one of:

- **Gemini API key** (for the photo route): create one at [aistudio.google.com/apikey](https://aistudio.google.com/apikey) and `export GEMINI_API_KEY=...`. Image models are not on Google's free tier. Google's pricing page listed about US$0.03 per 1K image for `gemini-nano-banana-2.1` in December 2026 ([current pricing](https://ai.google.dev/gemini-api/docs/pricing)). The tool tells you the price and waits for your yes before the first image.
- **Codex CLI** signed in with a ChatGPT plan (for the painting route). Images count against your plan's limits.

Python 3 (standard library only) for the Gemini script.

```bash
claude plugin marketplace add notashhui/ash-skills
claude plugin install shot-i-didnt-take@ash-skills
```

Then in Claude Code: `/shot-i-didnt-take:shot-i-didnt-take`, or just say "I saw something I wanted to photograph".

Your cards, prompts and images are saved in `~/shot-i-didnt-take/<date>-<name>/` (change with `SHOT_DIR`).

## Status

v0.1.0 · Built on 2026-12-07 and run through once, on the test scene above.

What I know so far (one try each, so these are hints, not rules):
- OpenAI's image model refused the realistic version of my scene, even without the girl's age. The same scene as a gouache painting went through on the first try, but the model added postcard symbols on its own.
- Gemini got the realistic version almost right on the first try, with no postcard extras.
- The tool's first full run (painting route through Codex, 2 images) was not refused, and the "add nothing that isn't on the card" line kept the postcard extras out. The first image showed my own handlebars and came out nearly square; both are now handled in the prompt rules.

Untested so far: the Gemini route through **this tool's script** (my one good Gemini result was made in the Gemini app, before the tool existed), anyone else's scenes, and a fresh install by someone other than me. If something breaks, please open an issue.

Not in v0.1 on purpose: uploading your own reference photos, a gallery or web page, saving a library of scenes, sharing.

## Privacy

This plugin runs no server of its own and collects nothing. Your descriptions go to Google (Gemini route) or OpenAI (Codex route) under your own account; images stay in your local folder.

Independent project, not affiliated with Google, OpenAI or Anthropic.

## The story

Posts about how this was made: coming soon.

---

## 中文

**把你看见了、但没拍下来的那个画面，按你的记忆复原成一张图。**

> **这些图是 AI 根据记忆复原的，不是照片。** 不能拿来证明当时就是这个样子。

### 为什么做

我在巴厘骑摩托，最好的画面总在两只手都握着车把的时候出现。有一次看到一个停不下来拍的画面，回家用 AI 复原后发了出去，反响不错，我想要一个能重复的做法。

做这个工具时用的测试场景：金黄色的下午，乡间小路，右边是稻田；前面几米，一位穿白色仪式服的爷爷骑着摩托，穿校服的孙女侧坐在后座，拿着一杯奶茶仰头大笑。

### 做什么

- 你口述那个画面。它分三轮追问：先问你看到了什么、为什么想停下来拍；再只问还空着的细节（光、你在哪、颜色、什么一出现就不对）；最后按缺口补问两三个。「不记得」永远可以。
- 填一张**场景卡**：十个固定格子，从时间和光，到「什么一出现就不对」。
- 从场景卡生成提示词，再出图：
  - **Gemini**（Nano Banana，写实）——默认。
  - **OpenAI，经 Codex CLI**（水粉「记忆画」风格）——想要画风，或写实被拒时用。
  - **只给提示词**——两样都没有时，自己贴到 Gemini 或 ChatGPT。
- 你说哪里不对（「她坐在另一边」「光更低」），它只改场景卡上对应的格子，重新生成提示词再出图，直到你说「就是它」。

从第一个场景学到、刻意这么写的：
- 姿势写成几何描述（「侧坐，两条腿在座位同一侧」），不用模型可能不懂的文化词。
- 本地物件在括号里解释外形（「udeng（巴厘头巾，在额前扎成一个小尖）」）。
- 第一句就写死拍摄者的位置（「从后面，在几米后的摩托上看过去」）。
- 告诉模型卡片上没有的东西一样都别加。不说的话，模型会把巴厘小路画成明信片：装饰竹竿、仪式伞、火山。

### 脸、陌生人和孩子

这些画面里的人通常是陌生人，常常是孩子。默认不追求可辨认的脸：场景卡只写身体、衣服和动作，不写五官，人保持在你当时看到的距离。如果一个模型拒绝了某个场景，它会建议换另一条路线或换画风，不会换说法去绕过拒绝。

### 安装

需要 [Claude Code](https://code.claude.com)，再加至少一样：

- **Gemini API key**（写实路线）：在 [aistudio.google.com/apikey](https://aistudio.google.com/apikey) 创建，`export GEMINI_API_KEY=...`。出图模型不在 Google 免费层里。2026 年 12 月 Google 价格页上 `gemini-nano-banana-2.1` 的 1K 图约 0.03 美元一张（[最新价格](https://ai.google.dev/gemini-api/docs/pricing)）。第一张图之前，工具会先报价、等你同意。
- **Codex CLI**，用 ChatGPT 订阅登录（画风路线）。出图算在你订阅的额度里。

Gemini 脚本需要 Python 3（只用标准库）。

```bash
claude plugin marketplace add notashhui/ash-skills
claude plugin install shot-i-didnt-take@ash-skills
```

然后在 Claude Code 里输入 `/shot-i-didnt-take:shot-i-didnt-take`，或者直接说「我看到一个想拍没拍下来的画面」。

场景卡、提示词和图存在 `~/shot-i-didnt-take/<日期>-<名字>/`（可以用 `SHOT_DIR` 改）。

### 状态

v0.1.0 · 2026-12-07 做好，只用上面那个测试场景跑过一轮。

目前知道的（每种都只试了一次，是迹象不是规律）：
- OpenAI 出图模型拒绝了写实版，即使去掉了女孩的年龄。同一个场景改成水粉画一次通过，但模型自己加了明信片符号。
- Gemini 写实版第一次就几乎对了，没有明信片化。
- 工具第一次完整跑（Codex 画风路线，2 张）没有被拒，「卡片上没有的别加」那句挡住了明信片符号。第一张画进了我自己的车把，比例接近正方形，这两点已经写进提示词规则。

还没测过：**通过本工具脚本**走 Gemini（我那张好的 Gemini 图是在工具做出来之前、在 Gemini 应用里出的）、别人的场景、别人的全新安装。哪里坏了请开 issue。

v0.1 刻意不做：上传自己的参考照片、图库或网页、场景库、分享。

### 隐私

插件没有自己的服务器，不收集任何东西。你的描述会以你自己的账号发给 Google（Gemini 路线）或 OpenAI（Codex 路线）；图只存在你本地的文件夹。

独立项目，与 Google、OpenAI、Anthropic 无关。

### 故事

关于它怎么做出来的帖子：稍后发。
