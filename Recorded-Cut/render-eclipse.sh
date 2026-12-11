#!/bin/bash
# Recorded-Cut: 05 Eclipse (master 32.700-41.733 s, 271 frames), live takes raw5/E8 + raw5/E9 with the real pointer.
set -e
cd /workspace/wyb-recut
O=/workspace/wyb-rec/out; mkdir -p $O
FR="scale=1920:1080:flags=lanczos"
# pieces file:start:end (take time): typing end + send + park; move to Allow Once + click; Chat tab click -> answer with ORD-9999
P="raw5/E8.mp4:4.60:7.90 raw5/E8.mp4:160.00:161.90 raw5/E9.mp4:1.00:4.84"
ins=""; fc=""; n=0
for p in $P; do f=${p%%:*}; r=${p#*:}; a=${r%%:*}; b=${r##*:}; ins="$ins -ss $a -to $b -i $f"; fc="$fc[$n:v]fps=30,setpts=PTS-STARTPTS,$FR[p$n];"; n=$((n+1)); done
cc=""; for ((i=0;i<n;i++)); do cc="$cc[p$i]"; done
E(){ echo "(0.5-0.5*cos(PI*($1)))"; }
t="(on/30)"
Z="if(lt($t,2.8),1,if(lt($t,3.8),1+0.2*$(E "($t-2.8)/1.0"),if(lt($t,8.0),1.2,if(lt($t,9.0),1.2-0.2*$(E "($t-8.0)/1.0"),1))))"
ffmpeg -v error -y $ins -filter_complex "$fc$cc concat=n=$n:v=1:a=0[c];[c]zoompan=z='$Z':x='0.78*iw*(1-1/zoom)':y='0.49*ih*(1-1/zoom)':d=1:s=1920x1080:fps=30,format=yuv420p[v]" -map "[v]" -c:v libx264 -preset medium -crf 16 -pix_fmt yuv420p -r 30 -frames:v 271 $O/05-Eclipse.mp4
ffprobe -v error -count_frames -select_streams v -show_entries stream=nb_read_frames -of csv=p=0 $O/05-Eclipse.mp4
