cd /workspace/wyb-recut; export DISPLAY=:5
P="python3 ptr.py"
M=raw4/H4.marks; : > $M
mk(){ date +%s.%N >> $M; echo "$1" >> $M; }
wmctrl -ia 0x0060000e
sleep 1
bash rec4.sh H4 16 &
RP=$!
sleep 1.0
mk start
sleep 2.5
$P move 300 760 1.3; mk sidebar
wait $RP
