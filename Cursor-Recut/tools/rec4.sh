#!/bin/bash
# rec3.sh NAME SECONDS : 4K capture of :5 with the real pointer (-draw_mouse 1) + 120 Hz pointer log
cd /workspace/wyb-recut; mkdir -p raw4
export DISPLAY=:5
python3 ptr.py log raw4/$1.ptr.csv & LP=$!
date +%s.%N > raw4/$1.start
ffmpeg -v error -y -f x11grab -draw_mouse 1 -framerate 30 -video_size 3840x2160 -i :5.0 -t "$2" -c:v libx264 -preset ultrafast -crf 14 -pix_fmt yuv420p raw4/$1.mp4
date +%s.%N > raw4/$1.end
kill $LP
