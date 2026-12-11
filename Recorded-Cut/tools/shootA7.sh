cd /workspace/wyb-recut; export DISPLAY=:5
P="python3 ptr.py"
M=raw5/A7.marks; : > $M
mk(){ date +%s.%N >> $M; echo "$1" >> $M; }
bash rec5.sh A7 16 &
sleep 1.0; mk start
sleep 1.2
$P move 75 64 0.9; mk toggle
$P click; mk revealed
sleep 0.6
$P move 2400 1300 0.9; mk back
sleep 0.8
for i in 1 2 3 4 5 6; do xdotool click 5; sleep 0.25; done; mk scrolled
wait
