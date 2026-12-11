cd /workspace/wyb-recut; export DISPLAY=:5
P="python3 ptr.py"
M=raw5/F7.marks; mkdir -p raw5; : > $M
mk(){ date +%s.%N >> $M; echo "$1" >> $M; }
bash rec5.sh F7 150 &
sleep 1.0; mk start
sleep 1.5
$P move 2990 1768 0.9; mk picker
$P click; mk menuopen
sleep 0.55
$P move 2257 1477 0.6; mk standard
$P click; mk menuclosed
sleep 0.9
$P move 2700 1670 0.6; $P click; mk input; sleep 0.4
xdotool type --delay 22 "In this local Trail Store demo only, add a short accessible shipping note below the rain jacket price in index.html and style it in styles.css. Show the changes in the inline diff. Do not commit or push."
sleep 0.6; xdotool key Return; mk sent
sleep 0.6
$P move 3150 1150 0.8; mk parked
wait
