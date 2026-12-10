# ash-skills

**Small, playful AI tools made by someone with ADHD, living in Bali.**

I have too many ideas, a short attention span, and an island full of gamelan, temples and offerings that I can't stop being curious about. AI finally lets someone like me turn an idea into a working thing before the interest fades. This repo is where those things live.

Each tool here started as a problem I had myself. Most are tiny. Some will die. That's part of the method.

> 中文版在下面 ↓

---

## The tools

| Tool | What it does | Status |
|---|---|---|
| [work-music](plugins/work-music) | It learns your taste once from your favorite songs (on a Mac it can read them straight from Apple Music). Then, each time you start work, it asks three questions (what kind of work, how long, OK to generate?) and makes today's instrumental playlist with your Suno account. | v0.2 · new |
| [shot-i-didnt-take](plugins/shot-i-didnt-take) | Describe a photo you saw but couldn't take (hands on the handlebars). It asks questions, fills a scene card, and rebuilds the picture from your memory, revising until it matches. | v0.1 · new, tested on one scene |
| idea-keeper | Capture ideas by voice. Each idea gets a timebox and a signal. When time's up: promote it, or let it go. | planned, not built yet |

More coming — some for ADHD brains, some about Bali.

## Install

These are [Claude Code](https://code.claude.com) plugins (Agent Skills inside).

```bash
claude plugin marketplace add notashhui/ash-skills
claude plugin install work-music@ash-skills
```

Or inside a Claude Code session:

```text
/plugin marketplace add notashhui/ash-skills
/plugin install work-music@ash-skills
```

Each tool's folder has its own README with setup (for example, work-music needs the official Suno MCP and a suno.com account — no cookies, no third-party API keys).

## The method behind the repo

I build like an ADHD brain thinks: lots of small bets, fast.

1. **Ideas go into an inbox first**, not straight into a project.
2. **Each build gets a timebox** (1–4 weeks) and **one signal** written down *before* starting — "I still use it after two weeks", "a friend asks for it".
3. **When the timebox ends:** signal showed up → it gets more of my time. No signal → it goes to the graveyard, no guilt.

The graveyard is public too: see [GRAVEYARD.md](GRAVEYARD.md).

## Follow the process

The tools are the props; the story is the point. I post how each one gets made — the idea, the build, what happened after a week of using it:

- X: [@Ash2Hui](https://x.com/Ash2Hui)
- Instagram: [@ashhuibali](https://instagram.com/ashhuibali)

---

## 中文

**一个住在巴厘岛、有 ADHD 的人，做的好玩小 AI 工具。**

我点子太多、注意力太短，又对岛上的甘美兰、寺庙和供品停不下好奇。AI 终于让我这样的人，能在兴趣消失之前把一个点子变成能用的东西。这个仓库就放这些东西。

每个工具都来自我自己的一个毛病。大多很小，有些会死——这本来就是方法的一部分。

### 工具

| 工具 | 做什么 | 状态 |
|---|---|---|
| [work-music](plugins/work-music) | 先从你的红心歌单整理出你的品味（Mac 上可以直接读 Apple Music 的喜爱歌曲）。之后每次开工问三个问题（做哪类工作、多久、要不要生成），用你自己的 Suno 账号生成今天的纯器乐歌单。 | v0.2 · 刚做好 |
| [shot-i-didnt-take](plugins/shot-i-didnt-take) | 口述一个看见了却没拍下来的画面（手在车把上）。它追问、填场景卡，按你的记忆复原成图，改到对为止。 | v0.1 · 刚做好，只测过一个场景 |
| idea-keeper | 语音记点子；每个点子有时间框和一个信号；到期了，升级或放手。 | 计划中，还没做 |

### 方法

1. 点子先进收件箱，不直接变项目。
2. 开工前写下时间框（1–4 周）和**一个**信号——「两周后我还在用」「有朋友问我要」。
3. 到期：信号来了，给它更多时间；没来，进墓地，不内疚。

墓地也公开：[GRAVEYARD.md](GRAVEYARD.md)。

### 看过程

工具是道具，故事才是重点。每个工具怎么来的——点子、开发、用了一周之后——都发在：

- X：[@Ash2Hui](https://x.com/Ash2Hui)
- Instagram：[@ashhuibali](https://instagram.com/ashhuibali)

---

MIT License
