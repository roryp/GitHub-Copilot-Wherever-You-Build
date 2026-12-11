cd /workspace/wyb-recut; export DISPLAY=:5
P="python3 ptr.py"
M=raw5/M1.marks; : > $M
mk(){ date +%s.%N >> $M; echo "$1" >> $M; }
bash rec5.sh M1 9 &
sleep 1.0; mk start
sleep 1.5
$P moveclick 285 866 0.8; mk mcp; sleep 0.3
$P move 1500 1500 0.9; mk parked
wait
