#!/bin/bash
# Cursor recut v2: single render entry point.
# Raw takes (raw3/) are 3840x2160 x11grab captures of real apps at 2x UI scale with the real pointer (-draw_mouse 1).
# Pointer moved only by ptr.py (eased, curved, 120 Hz XTest motion; no teleports, no speed-ups in edit).
# Zooms follow Neo's spec: Fusion 1.42x ease 0.3-1.1 s, hold to 2.3 s, out by 3.0 s; Eclipse 1.20x in 2.8-3.8 s, hold to 8.0 s, out 8.0-9.0 s.
set -e
cd /workspace/wyb-recut
R=raw3; T=/workspace/wyb-src/Latest/Tiny-Clips-Project; O=out-render2; mkdir -p $O
V="-c:v libx264 -preset medium -crf 17 -pix_fmt yuv420p -r 30 -an"
E="(0.5-0.5*cos(PI*(@U)))"   # cosine ease-in-out of U in [0,1]
ease(){ echo "${E//@U/$1}"; }
# scene OUT ZOOMEXPR AX AY  SRC:START:END ...   (all pieces real-time, speed 1)
scene(){
  local out=$1 z=$2 ax=$3 ay=$4; shift 4
  local ins="" fc="" n=0
  for p in "$@"; do IFS=: read src a b <<< "$p"; ins="$ins -ss $a -to $b -i $R/$src.mp4"; fc="$fc[$n:v]fps=30,setpts=PTS-STARTPTS[p$n];"; n=$((n+1)); done
  local cc=""; for ((i=0;i<n;i++)); do cc="$cc[p$i]"; done
  fc="$fc$cc concat=n=$n:v=1:a=0[c];[c]zoompan=z='$z':x='$ax*iw*(1-1/zoom)':y='$ay*ih*(1-1/zoom)':d=1:s=1920x1080:fps=30,format=yuv420p[v]"
  ffmpeg -v error -y $ins -filter_complex "$fc" -map "[v]" $V $out
}
T1="(on/30)"
FZ="if(lt($T1,0.3),1,if(lt($T1,1.1),1+0.42*$(ease "($T1-0.3)/0.8"),if(lt($T1,2.3),1.42,if(lt($T1,3.0),1.42-0.42*$(ease "($T1-2.3)/0.7"),1))))"
EZ="if(lt($T1,2.8),1,if(lt($T1,3.8),1+0.20*$(ease "($T1-2.8)/1.0"),if(lt($T1,8.0),1.20,if(lt($T1,9.0),1.20-0.20*$(ease "($T1-8.0)/1.0"),1))))"
# 01 Opening (6 s, no zoom): original artwork, dissolving at 3.0 s into the live IntelliJ take
scene $O/o_b.mp4 1 0 0 C:0.5:3.5
ffmpeg -v error -y -i $T/01-Opening.mp4 -i $O/o_b.mp4 -filter_complex "[0]trim=0:3.5,setpts=PTS-STARTPTS,fps=30,format=yuv420p[a];[1]fps=30,format=yuv420p[b];[a][b]xfade=transition=fade:duration=0.5:offset=3.0,trim=0:6,setpts=PTS-STARTPTS" $V $O/s1.mp4
# 02 Fusion (11 s): effort picker, prompt, inline diff + Keep All. Anchor (0.96,0.93) as in Neo spec.
scene $O/s2.mp4 "$FZ" 0.96 0.93 F:0.6:5.1 F:5.1:9.1 F:71.3:73.8
# 03 Customizations (8 s, cuts only): New automation (Weekly), Agent Customizations Agent > Skills > MCP Servers
scene $O/s3.mp4 1 0 0 C2:3.9:6.9 C2:33.5:38.5
# 04 Handoff (7.7 s, no zoom): IntelliJ cloud session, then the session in the GitHub Copilot app
scene $O/s4.mp4 1 0 0 H:0.9:4.9 H2:0.7:4.4
# 05 Eclipse (9.0333 s): anchor nudged to the right-docked Copilot pane (1.0,0.45) so the pane is not clipped
scene $O/s5.mp4 "$EZ" 1.0 0.45 E:1.2:4.2 E:40.6:43.6 E:73.0:76.0333
# 06 Xcode: James's supplied footage (zooms baked in); 07 Closing artwork
ffmpeg -v error -y -i $T/06-Xcode.mp4 -vf "fps=30,format=yuv420p" $V $O/s6.mp4
ffmpeg -v error -y -i $T/07-Closing.mp4 -vf "fps=30,format=yuv420p" $V $O/s7.mp4
: > $O/list.txt; for s in s1 s2 s3 s4 s5 s6 s7; do echo "file '$s.mp4'" >> $O/list.txt; done
ffmpeg -v error -y -f concat -safe 0 -i $O/list.txt -c:v libx264 -preset medium -crf 17 -pix_fmt yuv420p -r 30 -movflags +faststart -t 60.0 Cursor-Recut/Picture-Only.mp4
ffmpeg -v error -y -i /workspace/wyb-src/Latest/Narrated.mp4 -vn -c:a pcm_s16le $O/voice.wav
ffmpeg -v error -y -i Cursor-Recut/Picture-Only.mp4 -i $O/voice.wav -map 0:v -map 1:a -c:v copy -c:a aac -b:a 192k -shortest -movflags +faststart Cursor-Recut/Narrated.mp4
for s in s1 s2 s3 s4 s5 s6 s7; do printf "%s %s\n" $s $(ffprobe -v error -count_frames -select_streams v -show_entries stream=nb_read_frames -of csv=p=0 $O/$s.mp4); done
