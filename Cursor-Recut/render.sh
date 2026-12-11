#!/bin/bash
# Single render entry point for the cursor recut. Raw takes are real x11grab captures with -draw_mouse 1.
set -e
cd /workspace/wyb-recut
R=raw; T=/workspace/wyb-src/Latest/Tiny-Clips-Project; O=out-render; mkdir -p $O
V="-c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p -r 30 -an"
# seg out src start end speed [zoom cx cy ramp_seconds]; ramp 0 = start already zoomed
seg(){
  local f="setpts=(PTS-STARTPTS)/$5,fps=30,scale=1920:1080"
  if [ -n "$6" ]; then
    local Z=$6 CX=$7 CY=$8 RS=$9
    local ZE="$Z"; [ "$RS" != "0" ] && ZE="if(lte(in/30,$RS),1+($Z-1)*(0.5-0.5*cos(PI*in/30/$RS)),$Z)"
    f="$f,scale=3840:2160,zoompan=z='$ZE':x='max(0,min(iw-iw/zoom,2*$CX-iw/zoom/2))':y='max(0,min(ih-ih/zoom,2*$CY-ih/zoom/2))':d=1:s=1920x1080:fps=30"
  fi
  ffmpeg -v error -y -ss $3 -to $4 -i $2 -vf "$f,format=yuv420p" $V $1; }
# 01 Opening: original artwork 0-3.5s dissolving into the real IntelliJ window
seg $O/o_b.mp4 $R/03-custom.mp4 0 3.6 1
ffmpeg -v error -y -i $T/01-Opening.mp4 -i $O/o_b.mp4 -filter_complex "[0]trim=0:3.5,setpts=PTS-STARTPTS,fps=30,format=yuv420p[a];[1]fps=30,format=yuv420p[b];[a][b]xfade=transition=fade:duration=0.5:offset=3.0,trim=0:6,setpts=PTS-STARTPTS" $V $O/s1.mp4
# 02 Fusion (11s): effort picker, prompt, inline diff with Keep All
seg $O/f1.mp4 $R/02-fusion.mp4 1.5 6.0 1
seg $O/f2.mp4 $R/02-fusion.mp4 6.0 14.0 2 1.25 1250 700 0.8
seg $O/f3.mp4 $R/02-fusion.mp4 83.5 86.0 1 1.3 700 700 0
# 03 Customizations (8s): New automation dialog, Agent Customizations to MCP Servers
seg $O/c1.mp4 $R/03-custom.mp4 27 30 1 1.4 965 560 0
seg $O/c2.mp4 $R/03b-custom.mp4 2 4 1
seg $O/c3.mp4 $R/03b-custom.mp4 20 29 3 1.4 966 560 0.6
# 04 Handoff (7.7s): IntelliJ cloud session, then the session in the Copilot app
seg $O/h1.mp4 $R/04-handoff.mp4 8.5 12.5 1
seg $O/h2.mp4 $R/04-handoff.mp4 63.5 67.2 1 1.3 700 450 0.8
# 05 Eclipse (9.0333s)
seg $O/e1.mp4 $R/05-eclipse.mp4 6 10.5 1.5 1.3 1500 500 0.8
seg $O/e2.mp4 $R/05-eclipse.mp4 49 51 1 1.3 1500 500 0
seg $O/e3.mp4 $R/05-eclipse.mp4 66 70.0333 1 1.25 1200 600 0
# 06 Xcode: James's supplied footage as used in the approved cut; 07 Closing artwork
ffmpeg -v error -y -i $T/06-Xcode.mp4 -vf "fps=30,format=yuv420p" $V $O/s6.mp4
ffmpeg -v error -y -i $T/07-Closing.mp4 -vf "fps=30,format=yuv420p" $V $O/s7.mp4
: > $O/list.txt; for s in s1 f1 f2 f3 c1 c2 c3 h1 h2 e1 e2 e3 s6 s7; do echo "file '$s.mp4'" >> $O/list.txt; done
ffmpeg -v error -y -f concat -safe 0 -i $O/list.txt -c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p -r 30 -movflags +faststart -t 60.0 Cursor-Recut/Picture-Only.mp4
ffmpeg -v error -y -i /workspace/wyb-src/Latest/Narrated.mp4 -vn -c:a pcm_s16le $O/voice.wav
ffmpeg -v error -y -i Cursor-Recut/Picture-Only.mp4 -i $O/voice.wav -map 0:v -map 1:a -c:v copy -c:a aac -b:a 192k -shortest -movflags +faststart Cursor-Recut/Narrated.mp4
for s in s1 f1 f2 f3 c1 c2 c3 h1 h2 e1 e2 e3 s6 s7; do printf "%s %s\n" $s $(ffprobe -v error -show_entries format=duration -of csv=p=0 $O/$s.mp4); done
