# work-music

Say what kind of work you're starting; get today's instrumental playlist in your taste.

## Why I built it

I need music while I work, and recommendation feeds keep getting it wrong for what I'm actually doing. Trying new songs is a gamble, and hunting for the right ones eats the time I meant to spend working.

## What it does

### Once: it learns your taste

The first time you run it, it asks for your liked songs. Paste the list, send a screenshot, or just name 3 to 8 songs you love. It also asks what you never want to hear while working.

From that it writes a taste profile: which instruments, how fast, how busy, how warm. You read it and fix anything that's wrong. The profile is a plain text file on your computer (`~/.claude/work-music/taste-profile.md`), and [here's an example](skills/work-music/taste-profile.example.md).

It works from the titles and artists you give it. It doesn't log in to Spotify or Apple Music, and it doesn't listen to the songs.

### Every time you start work: three questions

1. **What kind of work?** Repetitive, deep thinking, or decisions.
2. **How long?** In minutes.
3. **Generate?** It shows the music it plans to make and what that will cost in Suno credits. Nothing is generated until you say yes.

Then it makes the tracks with your own Suno account and puts them in a private Suno playlist for today. All instrumental.

### What a real run looked like

My session on December 10, 2026, shortened and translated from Chinese:

```text
Me:     make today's work music
Claude: What kind of work?         → deep thinking
Claude: How long?                  → 60 minutes
Claude: 12 tracks, about 60 credits:
        slow piano trio / minimal piano and strings / quiet Nordic-style jazz
        Generate?                  → yes
Claude: Here's your playlist. 12 tracks, 58 minutes, 60 credits spent.
```

### Good to know

- Artist and song names stay in your profile. Suno only gets style descriptions like "slow piano trio, soft upright bass".
- It makes up to about 60 minutes of new music per run. For longer sessions, loop the playlist.
- Which music goes with which work is my personal preference, not science. To change it, copy `skills/work-music/work-types.md` to `~/.claude/work-music/work-types.md` and edit it.

## Setup

You need [Claude Code](https://code.claude.com) and a suno.com account (Suno's MCP works on all plans, including Free; Free uses the plan's default model and skips advanced controls).

```bash
claude plugin marketplace add notashhui/ash-skills
claude plugin install work-music@ash-skills
```

Then in a Claude Code session: run `/mcp`, choose the Suno server, sign in with your suno.com account, and say `/work-music:work-music deep thinking, 60 minutes`.

It uses Suno's **official MCP server** (`https://api.suno.com/mcp`). No API keys, no cookies, no third-party wrappers.

Suno MCP is in beta. My own account signed in without any early-access step, but I can't promise yours will; if sign-in asks for access, check [suno.com/mcp](https://suno.com/mcp).

Cost: one generation call makes 2 tracks (~10 minutes of music). On my Pro plan, a 30-minute batch cost 30 credits and a 60-minute batch cost 60. Your plan may differ, which is why it always asks first.

## Status

v0.1.3 · I've used it on two days so far, with my personal version of this skill (same steps, my own taste profile). Timebox: until 2026-12-21; the signal I'm watching is whether I still use it 4 out of 5 workdays.

Untested so far: the Free-plan path (default model, no advanced controls), the first-run taste setup (including pasting a liked-songs list or screenshot), and a fresh install by someone other than me. If any of these breaks for you, please open an issue.

Not in v0.1 on purpose: learning from skips and likes, generating tomorrow's playlist the night before, Apple Music, a web app.

Music made on Suno's Free plan is for personal, non-commercial use under [Suno's terms](https://suno.com/terms).

## Privacy

This plugin collects nothing and runs no server of its own. Your taste profile stays on your machine. Generation requests go to Suno under your own account; see [Suno's privacy policy](https://suno.com/privacy).

Independent project, not affiliated with Suno or Anthropic.

## The story

Posts about how this was made: coming soon.
