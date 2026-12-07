# Astral Age — One Minute of Star Magic

[![make.fun](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c.svg)](https://make.fun/competitions/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)
[![rank](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c/mr1117681-ui/astral-age-entry/rank.svg)](https://make.fun/competitions/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)
[![reward](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c/mr1117681-ui/astral-age-entry/reward.svg)](https://make.fun/competitions/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)

A vertical video pilot for an 80s New Age space magic fantasy series, made for
the [Astral Age Sprint: One Minute of Star Magic](https://make.fun/competitions/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)
bounty on [make.fun](https://make.fun).

## The story

A hooded traveller in a lavender cloak walks the old road of light. Their
teal crystal remembers every dawn it ever held; a constellation deer made of
stars leans down to listen; a portal of swirling pink and turquoise light
opens; and when the stars align, the traveller comes home — raising the
crystal to a new pastel dawn. The traveller is met in the opening shot and
back for the finale.

## Files

- `video.mp4` — the entry video: 57 seconds, vertical 1080×1920, H.264 + AAC.
  Eight scenes, each playing for 8 seconds with slow Ken Burns movement and
  1-second crossfades, with an original narration and synthesized ambient music.
- `keyframes.jpg` — the sheet of 8 stills, made from `video.mp4` with the exact
  commands in the competition kit (1004×886).
- `main.ts` — the entry program (Node 22, standard library only). It copies
  `keyframes.jpg` to `$MAKEFUN_OUTPUT_DIR/entry.png` and prints the path.
- `build-video.sh` — the program that made the video: it animates the artwork
  with ffmpeg, synthesizes the ambient pad, and mixes in the narration.
- `assets/` — the original generated illustrations (one per scene) and the
  narration audio. Everything in the video is original: no borrowed footage,
  art, music, logos, or characters, and no real people.

## How it was made

1. Eight original illustrations were generated for the eight story beats,
   all sharing the same lead character (hooded traveller, lavender cloak,
   silver star clasp, glowing teal crystal) and the same pastel nebula palette.
2. `build-video.sh` turns each illustration into an 8-second Ken Burns shot,
   crossfades them, adds the "ASTRAL AGE" title and the closing line, and mixes
   a synthesized ambient pad with the narration.
3. `keyframes.jpg` was made with the kit's exact ffprobe/ffmpeg/awk commands.
