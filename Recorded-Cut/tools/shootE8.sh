cd /workspace/wyb-recut; export DISPLAY=:5
P="python3 ptr.py"
M=raw5/E8.marks; : > $M
mk(){ date +%s.%N >> $M; echo "$1" >> $M; }
bash rec5.sh E8 170 &
sleep 1.0; mk start
sleep 1.2
$P moveclick 1522 1954 0.9; mk input; sleep 0.4
xdotool type --delay 20 "Check the Java order lookup in Main.java. What does an unknown order ID return? Run the existing demo if needed. Do not change any files."
sleep 0.8; xdotool key Return; mk sent
sleep 0.5
$P move 3560 1150 1.0; mk parked
wait
