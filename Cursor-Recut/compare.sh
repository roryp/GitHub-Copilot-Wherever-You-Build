#!/bin/bash
cd /workspace/wyb-recut; rm -rf verify/*.png compare; mkdir -p verify compare
N=Cursor-Recut/Narrated.mp4; OLD=/workspace/wyb-src/Latest/Narrated.mp4
declare -A S=( [1-Opening]="1.5 4.5" [2-Fusion]="6.2 7.2 8.5 9.5 12.5 16" [3-Customizations]="18.5 19.5 22 24.5" [4-Handoff]="27 31" [5-Eclipse]="34 37 40 41.6" [6-Xcode]="45 50" [7-Closing]="57" )
for k in "${!S[@]}"; do i=0; inputs=""
 for t in ${S[$k]}; do
  ffmpeg -v error -y -ss $t -i $N -frames:v 1 verify/${k}_${t}s.png
  ffmpeg -v error -y -ss $t -i $OLD -frames:v 1 -vf "scale=960:540,drawtext=text='OLD Latest/Narrated.mp4 t=${t}s':x=10:y=10:fontsize=24:fontcolor=yellow:box=1:boxcolor=black" compare/o.png
  ffmpeg -v error -y -i verify/${k}_${t}s.png -vf "scale=960:540,drawtext=text='NEW Cursor-Recut t=${t}s':x=10:y=10:fontsize=24:fontcolor=yellow:box=1:boxcolor=black" compare/n.png
  ffmpeg -v error -y -i compare/o.png -i compare/n.png -filter_complex hstack compare/row_$i.png; inputs="$inputs -i compare/row_$i.png"; i=$((i+1))
 done
 if [ $i -gt 1 ]; then ffmpeg -v error -y $inputs -filter_complex "vstack=inputs=$i" compare/scene-$k.png; else cp compare/row_0.png compare/scene-$k.png; fi
done; rm -f compare/o.png compare/n.png compare/row_*.png; ls compare verify
for f in $N $OLD; do ffmpeg -hide_banner -i $f -af volumedetect -vn -f null - 2>&1 | grep -E "mean_volume|max_volume"; done
