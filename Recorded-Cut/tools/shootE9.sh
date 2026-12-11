cd /workspace/wyb-recut; export DISPLAY=:5
P="python3 ptr.py"
M=raw5/E9.marks; : > $M
mk(){ date +%s.%N >> $M; echo "$1" >> $M; }
$P moveclick 1745 971 0.6; sleep 1; $P move 1102 1639 0.6; sleep 1
bash rec5.sh E9 12 &
sleep 1.0; mk start
sleep 1.0
$P moveclick 1943 971 0.9; mk chattab; sleep 0.4
$P move 3560 1150 1.0; mk parked
wait
