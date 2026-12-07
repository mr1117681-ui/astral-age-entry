// Astral Age Sprint: One Minute of Star Magic
// Entry program: hands in the sheet of stills from the entry's video.
//
// The video (video.mp4) was made by the entrant's own program on the
// entrant's own machine: original generated artwork, animated with ffmpeg,
// original voiceover and synthesized ambient music. This program only
// copies the sheet (keyframes.jpg) to the output directory as entry.png
// and prints the path, per the competition rules.

import { copyFileSync, existsSync, mkdirSync, statSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const here = dirname(fileURLToPath(import.meta.url));
const source = join(here, "keyframes.jpg");

if (!existsSync(source)) {
  throw new Error("keyframes.jpg is missing from the entry repository");
}

const outDir = process.env.MAKEFUN_OUTPUT_DIR || "/output";
mkdirSync(outDir, { recursive: true });

const out = join(outDir, "entry.png");
copyFileSync(source, out);

// The gate caps entry.png at 1,048,576 bytes; fail loudly instead of
// handing in a sheet the gate would refuse.
const bytes = statSync(out).size;
if (bytes > 1_048_576) {
  throw new Error(`entry.png is ${bytes} bytes, over the 1,048,576 byte gate`);
}
console.log(out);
