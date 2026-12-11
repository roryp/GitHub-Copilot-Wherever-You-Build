cd /workspace/wyb-recut; export DISPLAY=:5
P="python3 ptr.py"
M=raw4/C4.marks
mk(){ date +%s.%N >> $M; echo "$1" >> $M; }
bash rec4.sh C4 48 &
RP=$!
sleep 1.0
mk start
sleep 2.6
$P moveclick 3142 560; mk newauto; sleep 1.6
$P moveclick 1481 915; mk trigger; sleep 1.4
$P moveclick 1388 1133; mk weekly; sleep 3.2
$P moveclick 2411 1534; mk cancel; sleep 1.2
$P moveclick 2560 176; mk chat; sleep 1.4
$P moveclick 3612 168; mk custom; sleep 2.4
$P moveclick 1035 680; mk agent; sleep 1.8
$P moveclick 1031 740; mk skills; sleep 1.8
$P moveclick 1080 940; mk mcp; sleep 1.6
$P move 1500 1200; mk parked
wait $RP
