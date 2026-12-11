#!/bin/bash
# Cursor recut v3 (reshoot): single render entry point.
# Raw takes are 3840x2160 x11grab captures of the real apps at 2x UI scale with the real pointer (-draw_mouse 1).
#   raw4/F5  Fusion (Copilot Fusion, Standard)      reshot
#   raw4/C4  Customizations                         reshot
#   raw3/H   Handoff, IntelliJ cloud session half   v2 take kept (IntelliJ cloud sandbox activation now fails)
#   raw4/H4  Handoff, GitHub Copilot app half       reshot (sidebar held; "AI for dogs and drones" not in the sidebar)
#   raw4/E4  Eclipse                                reshot
#   raw3/C   Opening tail (live IntelliJ)           v2 take kept (pointer still at its start and end)
# Pointer moved only by ptr.py (eased, curved, 120 Hz XTest motion; no teleports, no speed-ups in edit).
# Zooms follow Neo's spec: Fusion 1.42x ease 0.3-1.1 s, hold to 2.3 s, out by 3.0 s; Eclipse 1.20x in 2.8-3.8 s, hold to 8.0 s, out 8.0-9.0 s.
# Scene lengths are unchanged (Timeline.csv): 180, 330, 240, 231, 271, 368, 180 frames = 1800 frames = 60.00 s.
# Cross-dissolves (xfade fade) are centred on the scene boundary: each side is rendered with a handle of half the
# dissolve, so the boundary stays on the same frame and the total length does not change.
#   Fusion -> Customizations        frame 510  (17.000 s)  12 frames = 0.40 s
#   Customizations -> Handoff       frame 750  (25.000 s)  12 frames = 0.40 s
#   Handoff -> Eclipse              frame 981  (32.700 s)  12 frames = 0.40 s
#   Opening -> Fusion (6.000 s): hard cut, same as Latest (both sides IntelliJ; the opening tail pointer starts moving 0.08 s after its out-point).
#   Eclipse -> Xcode (41.733 s): hard cut, as in Latest. James's 06-Xcode.mp4 is exactly 368 frames with no frames before its first frame, so a centred dissolve has no incoming handle.
#   Xcode -> Closing (54.000 s): James's footage already dissolves into the closing card; unchanged.
# Audio: the narration stream is copied from Latest/Narrated.mp4 (byte-identical packets).
set -e
cd /workspace/wyb-recut
T=/workspace/wyb-src/Latest/Tiny-Clips-Project; O=out-render3; mkdir -p $O
V="-c:v libx264 -preset medium -crf 17 -pix_fmt yuv420p -r 30 -an"
E="(0.5-0.5*cos(PI*(@U)))"   # cosine ease-in-out of U in [0,1]
ease(){ echo "${E//@U/$1}"; }
# scene OUT ZOOMEXPR AX AY HEAD_FRAMES SRC:START:END ...
# pieces are real-time (speed 1); HEAD_FRAMES shifts the zoom clock so the zoom stays locked to the nominal scene start.
scene(){
  local out=$1 z=$2 ax=$3 ay=$4 head=$5; shift 5
  local ins="" fc="" n=0
  for p in "$@"; do IFS=: read src a b <<< "$p"; ins="$ins -ss $a -to $b -i $src.mp4"; fc="$fc[$n:v]fps=30,setpts=PTS-STARTPTS[p$n];"; n=$((n+1)); done
  local cc=""; for ((i=0;i<n;i++)); do cc="$cc[p$i]"; done
  fc="$fc$cc concat=n=$n:v=1:a=0[c];[c]zoompan=z='$z':x='$ax*iw*(1-1/zoom)':y='$ay*ih*(1-1/zoom)':d=1:s=1920x1080:fps=30,format=yuv420p[v]"
  ffmpeg -v error -y $ins -filter_complex "$fc" -map "[v]" $V $out
}
T1="((on-$HEAD)/30)"
zoomF(){ HEAD=$1; local t="((on-$1)/30)"; echo "if(lt($t,0.3),1,if(lt($t,1.1),1+0.42*$(ease "($t-0.3)/0.8"),if(lt($t,2.3),1.42,if(lt($t,3.0),1.42-0.42*$(ease "($t-2.3)/0.7"),1))))"; }
zoomE(){ local t="((on-$1)/30)"; echo "if(lt($t,2.8),1,if(lt($t,3.8),1+0.20*$(ease "($t-2.8)/1.0"),if(lt($t,8.0),1.20,if(lt($t,9.0),1.20-0.20*$(ease "($t-8.0)/1.0"),1))))"; }
# 01 Opening (6 s, no zoom): original artwork, dissolving at 3.0 s into the live IntelliJ take (unchanged from v2)
scene $O/o_b.mp4 1 0 0 0 raw3/C:0.5:3.5
ffmpeg -v error -y -i $T/01-Opening.mp4 -i $O/o_b.mp4 -filter_complex "[0]trim=0:3.5,setpts=PTS-STARTPTS,fps=30,format=yuv420p[a];[1]fps=30,format=yuv420p[b];[a][b]xfade=transition=fade:duration=0.5:offset=3.0,trim=0:6,setpts=PTS-STARTPTS" $V $O/s1.mp4
# 02 Fusion (11 s): F5 5.4-11.4 (picker held, Standard, menu closes), 12.0-13.6 (typing), 15.8-17.8 (typing ends, sent),
#    52.2-53.8 (inline diff + Keep All, held). Tail handle +6 frames for the dissolve into Customizations.
#    Pointer reaches the picker at take 5.18 s = master 5.78 s and is on it, still, from the scene start through master 8.8 s.
scene $O/s2.mp4 "$(zoomF 0)" 0.96 0.93 0 raw4/F5:5.4:11.4 raw4/F5:12.0:13.6 raw4/F5:15.8:17.8 raw4/F5:52.2:53.8
# 03 Customizations (8 s): C4 7.8-11.0, 24.2-25.9, 27.2-28.9, 29.8-31.6 (includes 6-frame handles on both sides)
scene $O/s3.mp4 1 0 0 0 raw4/C4:7.8:11.0 raw4/C4:24.2:25.9 raw4/C4:27.2:28.9 raw4/C4:29.8:31.6
# 04 Handoff (7.7 s): H 0.7-4.9 (IntelliJ cloud session, 6-frame head handle), H4 2.6-6.5 (Copilot app, sidebar hold, 6-frame tail handle)
scene $O/s4.mp4 1 0 0 0 raw3/H:0.7:4.9 raw4/H4:2.6:6.5
# 05 Eclipse (9.0333 s): E4 1.0-4.2 (6-frame head handle), 6.8-9.866667 (question typed and sent), 79.6-82.566667 (result held)
scene $O/s5.mp4 "$(zoomE 6)" 1.0 0.45 6 raw4/E4:1.0:4.2 raw4/E4:6.8:9.866667 raw4/E4:79.6:82.566667
# 06 Xcode: James's supplied footage (zooms baked in); 07 Closing artwork
ffmpeg -v error -y -i $T/06-Xcode.mp4 -vf "fps=30,format=yuv420p" $V $O/s6.mp4
ffmpeg -v error -y -i $T/07-Closing.mp4 -vf "fps=30,format=yuv420p" $V $O/s7.mp4
# Assemble. s2 has a 6-frame tail; s3 has 6+6; s4 has 6+6; s5 has a 6-frame head.
# xfade offset = frames already output before the dissolve starts / 30.
ffmpeg -v error -y -i $O/s1.mp4 -i $O/s2.mp4 -i $O/s3.mp4 -i $O/s4.mp4 -i $O/s5.mp4 -i $O/s6.mp4 -i $O/s7.mp4 -filter_complex "
[0:v]settb=AVTB[q1];[1:v]settb=AVTB[q2];[2:v]settb=AVTB[q3];[3:v]settb=AVTB[q4];[4:v]settb=AVTB[q5];
[q1][q2]concat=n=2:v=1:a=0[a];
[a][q3]xfade=transition=fade:duration=0.4:offset=16.8[b];
[b][q4]xfade=transition=fade:duration=0.4:offset=24.8[c];
[c][q5]xfade=transition=fade:duration=0.4:offset=32.5[d];
[d][5:v][6:v]concat=n=3:v=1:a=0,fps=30,format=yuv420p[v]" -map "[v]" -c:v libx264 -preset medium -crf 17 -pix_fmt yuv420p -r 30 -movflags +faststart -frames:v 1800 Cursor-Recut/Picture-Only.mp4
ffmpeg -v error -y -i Cursor-Recut/Picture-Only.mp4 -i /workspace/wyb-src/Latest/Narrated.mp4 -map 0:v -map 1:a -c:v copy -c:a copy -movflags +faststart Cursor-Recut/Narrated.mp4
for s in s1 s2 s3 s4 s5 s6 s7; do printf "%s %s\n" $s $(ffprobe -v error -count_frames -select_streams v -show_entries stream=nb_read_frames -of csv=p=0 $O/$s.mp4); done
