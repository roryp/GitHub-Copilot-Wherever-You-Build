#!/bin/bash
# Recorded-Cut: 02 Fusion (master 6.000-17.000 s, 330 frames), live take raw5/F7 with the real pointer.
set -e
cd /workspace/wyb-recut
R=raw5/F7.mp4; O=/workspace/wyb-rec/out; mkdir -p $O
# Framing like the master: IntelliJ client area (3828x1951 at 12,118 in the 4K capture) placed at the master's window rect (24,66 1864x950) on the master background colour.
FR="crop=3828:1951:12:118,scale=1864:950:flags=lanczos,pad=1920:1080:24:66:color=0x050b10"
# pieces (take time): A picker arrival, B menu -> Standard -> input/typing, C send + park, D1 inline diff, D2 response finished with Keep All
P="2.50:3.95 4.34:7.59 10.50:12.30 118.00:120.10 147.60:150.00"
ins=""; fc=""; n=0
for p in $P; do a=${p%%:*}; b=${p##*:}; ins="$ins -ss $a -to $b -i $R"; fc="$fc[$n:v]fps=30,setpts=PTS-STARTPTS,$FR[p$n];"; n=$((n+1)); done
cc=""; for ((i=0;i<n;i++)); do cc="$cc[p$i]"; done
E(){ echo "(0.5-0.5*cos(PI*($1)))"; }
t="(on/30)"
Z="if(lt($t,0.3),1,if(lt($t,0.7),1+0.47*$(E "($t-0.3)/0.4"),if(lt($t,2.3),1.47,if(lt($t,2.7),1.47-0.47*$(E "($t-2.3)/0.4"),1))))"
ffmpeg -v error -y $ins -filter_complex "$fc$cc concat=n=$n:v=1:a=0[c];[c]zoompan=z='$Z':x='0.925*iw*(1-1/zoom)':y='0.898*ih*(1-1/zoom)':d=1:s=1920x1080:fps=30,format=yuv420p[v]" -map "[v]" -c:v libx264 -preset medium -crf 16 -pix_fmt yuv420p -r 30 -frames:v 330 $O/02-Fusion.mp4
ffprobe -v error -count_frames -select_streams v -show_entries stream=nb_read_frames -of csv=p=0 $O/02-Fusion.mp4
