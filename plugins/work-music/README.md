# work-music

Say what kind of work you're starting; get today's instrumental playlist in your taste.

## Why I built it

I need music while I work, and recommendation feeds keep getting it wrong for what I'm actually doing. Trying new songs is a gamble, and hunting for the right ones eats the time I meant to spend working.

## What it does

- You say the kind of work (repetitive / deep thinking / decisions) and how long.
- It writes Suno prompts from **your** taste profile. Real artist and song names are turned into style descriptions and never sent to Suno.
- It shows how many credits the batch will cost and **waits for your yes**.
- It generates instrumental tracks with your own Suno account and puts them in a private Suno playlist for today.
- It checks your credits again and tells you what was actually spent.

The first time, it asks about music you love and writes your profile to `~/.claude/work-music/taste-profile.md` (an example is in `skills/work-music/taste-profile.example.md`).

The work type → music mapping is a personal preference setting, not science. Tune it by copying `skills/work-music/work-types.md` to `~/.claude/work-music/work-types.md`.

## Setup

You need [Claude Code](https://code.claude.com) and a suno.com account (Suno's MCP works on all plans, including Free; Free uses the plan's default model and skips advanced controls).

```bash
claude plugin marketplace add notashhui/ash-skills
claude plugin install work-music@ash-skills
```

Then in a Claude Code session: run `/mcp`, choose the Suno server, sign in with your suno.com account, and say `/work-music:work-music deep thinking, 60 minutes`.

It uses Suno's **official MCP server** (`https://api.suno.com/mcp`). No API keys, no cookies, no third-party wrappers.

Suno MCP is in beta. My own account signed in without any early-access step, but I can't promise yours will; if sign-in asks for access, check [suno.com/mcp](https://suno.com/mcp).

Cost: one generation call makes 2 tracks (~10 minutes of music). In my first run on a Pro plan, a 30-minute batch was 3 calls and 30 credits. Your plan may differ, which is why it always asks first.

## Status

v0.1.0 · I've used it for one day so far. Timebox: until 2026-12-21; the signal I'm watching is whether I still use it 4 out of 5 workdays.

Untested so far: the Free-plan path (default model, no advanced controls), the first-run taste-profile onboarding, and a fresh install by someone other than me. If any of these breaks for you, please open an issue.

Not in v0.1 on purpose: learning from skips and likes, generating tomorrow's playlist the night before, Apple Music, a web app.

Music made on Suno's Free plan is for personal, non-commercial use under [Suno's terms](https://suno.com/terms).

## Privacy

This plugin collects nothing and runs no server of its own. Your taste profile stays on your machine. Generation requests go to Suno under your own account; see [Suno's privacy policy](https://suno.com/privacy).

Independent project, not affiliated with Suno or Anthropic.

## The story

Posts about how this was made: coming soon.
