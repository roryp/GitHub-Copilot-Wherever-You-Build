#!/bin/bash
# Recorded-Cut: full 60.00 s assembly (1800 frames) from live takes with the real pointer.
# Scenes are rendered with 6-frame handles so each 0.40 s dissolve is centred on the master's cut.
set -e
cd /workspace/wyb-recut
T=/workspace/wyb-src/Latest/Tiny-Clips-Project; O=/workspace/wyb-rec/out; mkdir -p $O
D=/workspace/wyb-src/Recorded-Cut
V="-c:v libx264 -preset medium -crf 16 -pix_fmt yuv420p -r 30 -an"
FR="crop=3828:1951:12:118,scale=1864:950:flags=lanczos,pad=1920:1080:24:66:color=0x050b10"
FF="scale=1920:1080:flags=lanczos"
E(){ echo "(0.5-0.5*cos(PI*($1)))"; }
# scene OUT FRAMES ZOOM AX AY TAILHOLD file:frame:a:b ...   (frame = FR or FF)
scene(){ local out=$1 nf=$2 z=$3 ax=$4 ay=$5 hold=$6; shift 6; local ins="" fc="" n=0
  for p in "$@"; do IFS=: read f k a b <<< "$p"; [ $k = FR ] && fr=$FR || fr=$FF
    ins="$ins -ss $a -to $b -i $f"; fc="$fc[$n:v]fps=30,setpts=PTS-STARTPTS,$fr[p$n];"; n=$((n+1)); done
  local cc=""; for ((i=0;i<n;i++)); do cc="$cc[p$i]"; done
  ffmpeg -v error -y $ins -filter_complex "$fc$cc concat=n=$n:v=1:a=0,tpad=stop_mode=clone:stop=$hold[c];[c]zoompan=z='$z':x='$ax*iw*(1-1/zoom)':y='$ay*ih*(1-1/zoom)':d=1:s=1920x1080:fps=30,format=yuv420p[v]" -map "[v]" $V -frames:v $nf $out
  printf "%s %s\n" $out $(ffprobe -v error -count_frames -select_streams v -show_entries stream=nb_read_frames -of csv=p=0 $out); }
# 01 Opening (180): original artwork dissolving at 3.0 s into the live IntelliJ take raw3/C (as v3)
scene $O/o_b.mp4 105 1 0 0 0 raw3/C.mp4:FF:0.5:4.0
ffmpeg -v error -y -i $T/01-Opening.mp4 -i $O/o_b.mp4 -filter_complex "[0]trim=0:3.5,setpts=PTS-STARTPTS,fps=30,format=yuv420p[a];[1]fps=30,format=yuv420p[b];[a][b]xfade=transition=fade:duration=0.5:offset=3.0,trim=0:6,setpts=PTS-STARTPTS" $V -frames:v 180 $O/s1.mp4
# 02 Fusion (330 + 6 tail; F7 ends at 150.0 s so the still last frame is held 6 frames)
t="(on/30)"
ZF="if(lt($t,0.3),1,if(lt($t,0.7),1+0.47*$(E "($t-0.3)/0.4"),if(lt($t,2.3),1.47,if(lt($t,2.7),1.47-0.47*$(E "($t-2.3)/0.4"),1))))"
scene $O/s2.mp4 336 "$ZF" 0.925 0.898 6 raw5/F7.mp4:FR:2.50:3.95 raw5/F7.mp4:FR:4.34:7.59 raw5/F7.mp4:FR:10.50:12.30 raw5/F7.mp4:FR:118.00:120.10 raw5/F7.mp4:FR:147.60:150.00
# 03 Automations dialog (162 + 6 + 6)
scene $O/s3.mp4 174 1 0 0 0 raw5/C8.mp4:FR:2.70:3.90 raw5/C8.mp4:FR:7.30:10.30 raw5/C8.mp4:FR:13.00:14.60
# 03b Agent Customizations -> MCP Servers (78 + 6 + 6); MCP Servers clicked at take 3.61 s = 23.71 s
scene $O/s3b.mp4 90 1 0 0 0 raw5/M1.mp4:FF:2.10:5.10
# 04a IntelliJ cloud-session handoff (111 + 6 + 6): v3 take raw3/H (cloud sandbox still fails live)
scene $O/s4a.mp4 123 1 0 0 0 raw3/H.mp4:FF:0.70:4.80
# 04b GitHub Copilot app (120 + 6 + 6)
scene $O/s4b.mp4 132 1 0 0 0 raw5/A7.mp4:FF:1.90:6.30
# 05 Eclipse (271 + 6 head), zoom clock locked to the nominal scene start
t="((on-6)/30)"
ZE="if(lt($t,2.8),1,if(lt($t,3.8),1+0.2*$(E "($t-2.8)/1.0"),if(lt($t,8.0),1.2,if(lt($t,9.0),1.2-0.2*$(E "($t-8.0)/1.0"),1))))"
scene $O/s5.mp4 277 "$ZE" 0.78 0.49 0 raw5/E8.mp4:FF:4.40:7.90 raw5/E8.mp4:FF:160.10:161.75 raw5/E9.mp4:FF:1.90:5.98
ffmpeg -v error -y -i $T/06-Xcode.mp4 -vf "fps=30,format=yuv420p" $V $O/s6.mp4
ffmpeg -v error -y -i $T/07-Closing.mp4 -vf "fps=30,format=yuv420p" $V $O/s7.mp4
ffmpeg -v error -y -i $O/s1.mp4 -i $O/s2.mp4 -i $O/s3.mp4 -i $O/s3b.mp4 -i $O/s4a.mp4 -i $O/s4b.mp4 -i $O/s5.mp4 -i $O/s6.mp4 -i $O/s7.mp4 -filter_complex "
[0:v]settb=AVTB[q1];[1:v]settb=AVTB[q2];[2:v]settb=AVTB[q3];[3:v]settb=AVTB[q3b];[4:v]settb=AVTB[q4a];[5:v]settb=AVTB[q4b];[6:v]settb=AVTB[q5];
[q1][q2]concat=n=2:v=1:a=0[a];
[a][q3]xfade=transition=fade:duration=0.4:offset=16.8[b];
[b][q3b]xfade=transition=fade:duration=0.4:offset=22.2[b2];
[b2][q4a]xfade=transition=fade:duration=0.4:offset=24.8[c];
[c][q4b]xfade=transition=fade:duration=0.4:offset=28.5[c2];
[c2][q5]xfade=transition=fade:duration=0.4:offset=32.5[d];
[d][7:v][8:v]concat=n=3:v=1:a=0,fps=30,format=yuv420p[v]" -map "[v]" -c:v libx264 -preset medium -crf 17 -pix_fmt yuv420p -r 30 -movflags +faststart -frames:v 1800 $D/Picture-Only.mp4
ffmpeg -v error -y -i $D/Picture-Only.mp4 -i /workspace/wyb-src/Latest/Narrated.mp4 -map 0:v -map 1:a -c:v copy -c:a copy -movflags +faststart $D/Narrated.mp4
