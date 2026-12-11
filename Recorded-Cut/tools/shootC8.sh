cd /workspace/wyb-recut; export DISPLAY=:5
P="python3 ptr.py"
M=raw5/C8.marks; : > $M
mk(){ date +%s.%N >> $M; echo "$1" >> $M; }
bash rec5.sh C8 26 &
sleep 1.0; mk start
sleep 1.2
$P moveclick 3098 1129 0.8; mk newauto
sleep 1.0
$P moveclick 1988 469 0.8; mk name
xdotool type --delay 30 "Weekly accessibility review"; sleep 0.4
$P moveclick 1162 776 0.7; mk trigger
sleep 1.2
$P move 1000 1148 0.6; mk weeklyhover
sleep 0.5; $P click; mk weekly
sleep 1.2
$P moveclick 1875 1200 0.7; mk instr
xdotool type --delay 18 "Review keyboard accessibility in Trail Store and summarize any focus or labeling issues. Do not change files."
sleep 0.6
$P move 2300 1900 0.8; mk parked
wait
