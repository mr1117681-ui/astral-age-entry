#!/usr/bin/env bash
# build-video.sh — makes video.mp4 for the Astral Age entry.
#
# Sources (all original, made for this entry):
#   assets/scene1..8.webp — original generated illustrations of the hooded
#     traveller (lavender cloak, silver star clasp, teal crystal) in an 80s
#     New Age space-magic world. No borrowed art, no real people.
#   assets/voiceover.mp3 — original narration, synthesized for this entry.
#   Music — synthesized live by ffmpeg below (layered sine pads); no
#     copyrighted or stock music.
#
# Each scene plays 8 seconds with a slow Ken Burns zoom and 1-second
# crossfades between scenes: 8*8 - 7*1 = 57 seconds total, 1080x1920.
set -euo pipefail
cd "$(dirname "$0")"

FONT=/usr/share/fonts/truetype/noto/NotoSerifDisplay-Regular.ttf
SERIF=/usr/share/fonts/truetype/noto/NotoSerifDisplay-Regular.ttf

# Ken Burns: even scenes zoom in, odd scenes zoom out, centred.
zb() { # $1 = scene number (1-8)
  if [ $(( $1 % 2 )) -eq 1 ]; then
    echo "zoompan=z='1.0+0.12*on/239':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=240:s=1080x1920:fps=30"
  else
    echo "zoompan=z='1.12-0.12*on/239':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=240:s=1080x1920:fps=30"
  fi
}

V=""
for i in 1 2 3 4 5 6 7 8; do
  V="$V[$((i-1)):v]scale=1296:2304,$(zb $i),setpts=PTS-STARTPTS,format=yuv420p[v$i];"
done

# 1-second crossfades: offsets 7,14,21,28,35,42,49
V="${V}[v1][v2]xfade=transition=fade:duration=1:offset=7[x1];"
V="${V}[x1][v3]xfade=transition=fade:duration=1:offset=14[x2];"
V="${V}[x2][v4]xfade=transition=fade:duration=1:offset=21[x3];"
V="${V}[x3][v5]xfade=transition=fade:duration=1:offset=28[x4];"
V="${V}[x4][v6]xfade=transition=fade:duration=1:offset=35[x5];"
V="${V}[x5][v7]xfade=transition=fade:duration=1:offset=42[x6];"
V="${V}[x6][v8]xfade=transition=fade:duration=1:offset=49[x7];"

# Title card on the opening shot, closing line on the finale.
TITLE="drawtext=fontfile=$FONT:text='ASTRAL AGE':fontsize=120:fontcolor=white:borderw=2:bordercolor=black@0.6:x=(w-text_w)/2:y=h*0.36:alpha='if(lt(t,1.5),0,if(lt(t,2.5),(t-1.5),if(lt(t,5),1,if(lt(t,6),6-t,0))))'"
SUB="drawtext=fontfile=$SERIF:text='A ONE-MINUTE PILOT':fontsize=44:fontcolor=white:borderw=2:bordercolor=black@0.6:x=(w-text_w)/2:y=h*0.36+150:alpha='if(lt(t,2),0,if(lt(t,3),(t-2),if(lt(t,5),1,if(lt(t,6),6-t,0))))'"
END="drawtext=fontfile=$SERIF:text='The stars are calling.':fontsize=56:fontcolor=white:borderw=2:bordercolor=black@0.6:x=(w-text_w)/2:y=h*0.80:alpha='if(lt(t,52),0,if(lt(t,53),(t-52),if(lt(t,55.5),1,if(lt(t,56.5),56.5-t,0))))'"

# Synthesized ambient pad: a warm A-major-ish chord, slow tremolo, echo.
MUSIC="sine=frequency=110:duration=57,volume=0.10,tremolo=f=0.10:d=0.4[m0];"
MUSIC="${MUSIC}sine=frequency=164.81:duration=57,volume=0.08,tremolo=f=0.12:d=0.4[m1];"
MUSIC="${MUSIC}sine=frequency=220:duration=57,volume=0.07,tremolo=f=0.15:d=0.4[m2];"
MUSIC="${MUSIC}sine=frequency=329.63:duration=57,volume=0.05,tremolo=f=0.18:d=0.4[m3];"
MUSIC="${MUSIC}sine=frequency=440:duration=57,volume=0.03,tremolo=f=0.20:d=0.4[m4];"
MUSIC="${MUSIC}[m0][m1][m2][m3][m4]amix=inputs=5:normalize=0,aecho=0.8:0.7:120:0.25,lowpass=f=2400,volume=0.9,apad=whole_dur=57[pad];"
MUSIC="${MUSIC}[8:a]adelay=8000|8000,volume=1.0[vo];"
MUSIC="${MUSIC}[pad][vo]amix=inputs=2:normalize=0,afade=t=out:st=54:d=3,volume=0.95[aout]"

ffmpeg -v error -y \
  -i assets/scene1.webp -i assets/scene2.webp -i assets/scene3.webp \
  -i assets/scene4.webp -i assets/scene5.webp -i assets/scene6.webp \
  -i assets/scene7.webp -i assets/scene8.webp -i assets/voiceover.mp3 \
  -filter_complex "${V}[x7]$TITLE,$SUB,$END,format=yuv420p[vout];${MUSIC}" \
  -map "[vout]" -map "[aout]" \
  -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p \
  -c:a aac -b:a 128k -movflags +faststart -t 57 video.mp4

ffprobe -v error -show_entries format=duration,size -show_entries stream=codec_type,codec_name,width,height -of default=noprint_wrappers=1 video.mp4
ls -la video.mp4
