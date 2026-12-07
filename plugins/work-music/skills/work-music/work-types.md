# Work types → music parameters (defaults)

> These are **preference settings, not science.** There is no solid research mapping BPM or genre to task types;
> these numbers are a starting point. Copy this file to `~/.claude/work-music/work-types.md` and change anything.
> In your copy you can also add a `Variant pool:` list per type with full style lines — the skill then uses those
> instead of composing from your taste profile.

## Common

- `instrumental: true`, `duration: 300` (one call = 2 tracks ≈ 10 min)
- `controls.style_influence: 0.75` (only on plans with advanced controls)
- Common tail added to every `style`:
  `instrumental, background music for focused work, steady energy, consistent dynamics, no climax`

## repetitive — sorting, editing, batch work, inbox

Wanted: groove, light and lively, keeps your hands moving.

- Tempo: 100–118 BPM
- Density: medium; a clear loop or riff is fine
- Melody: a short motif is OK
- weirdness: 0.3
- Avoid (add to negative): `slow ballad, ambient drone, sad`

## deep — writing, research, design, hard problems

Wanted: almost nothing that grabs attention; space; slow change.

- Tempo: 60–80 BPM, or no clear beat
- Density: sparse
- Melody: minimal, no hooks
- weirdness: 0.2
- Avoid: `catchy hook, prominent melody, drum fills, fast, bright, busy percussion`

## decision — prioritizing, important replies, trade-offs

Wanted: steady and clear-headed, a little harmonic tension, neither pushy nor sleepy.

- Tempo: 80–95 BPM
- Density: medium-sparse
- Melody: understated
- weirdness: 0.25
- Avoid: `playful, bouncy, euphoric, sentimental`
