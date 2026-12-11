#!/bin/bash
# Recorded-Cut: 03 Automations (master 17.000-22.400 s, 162 frames) from raw5/C8 and
# 04b Copilot app (master 28.700-32.700 s, 120 frames) from raw5/A7. Real pointer only.
set -e
cd /workspace/wyb-recut; O=/workspace/wyb-rec/out; mkdir -p $O
V="-c:v libx264 -preset medium -crf 16 -pix_fmt yuv420p -r 30"
FR="crop=3828:1951:12:118,scale=1864:950:flags=lanczos,pad=1920:1080:24:66:color=0x050b10"
cut(){ local src=$1 fr=$2 nf=$3 out=$4; shift 4; local ins="" fc="" n=0
  for p in "$@"; do a=${p%%:*}; b=${p##*:}; ins="$ins -ss $a -to $b -i $src"; fc="$fc[$n:v]fps=30,setpts=PTS-STARTPTS,$fr[p$n];"; n=$((n+1)); done
  local cc=""; for ((i=0;i<n;i++)); do cc="$cc[p$i]"; done
  ffmpeg -v error -y $ins -filter_complex "$fc$cc concat=n=$n:v=1:a=0,format=yuv420p[v]" -map "[v]" $V -frames:v $nf $out
  printf "%s %s\n" $out $(ffprobe -v error -count_frames -select_streams v -show_entries stream=nb_read_frames -of csv=p=0 $out); }
cut raw5/C8.mp4 "$FR" 162 $O/03-Automations-dialog.mp4 2.90:3.90 7.30:10.30 13.00:14.40
cut raw5/A7.mp4 "scale=1920:1080:flags=lanczos" 120 $O/04b-Copilot-app.mp4 2.10:6.10
