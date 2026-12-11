cd /workspace/wyb-recut; export DISPLAY=:5
P="python3 ptr.py"
M=raw4/E4.marks; : > $M
mk(){ date +%s.%N >> $M; echo "$1" >> $M; }
bash rec4.sh E4 110 &
RP=$!
sleep 1.0
mk start
$P warp 2300 760
sleep 2.6
$P moveclick 3450 1500; mk input; sleep 0.6
xdotool type --delay 60 "What does an unknown order ID return? Run Main.java to check. Don't change files."
sleep 1.0
xdotool key Return; mk sent
wait $RP
