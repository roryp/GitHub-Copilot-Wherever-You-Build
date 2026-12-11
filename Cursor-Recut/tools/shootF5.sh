cd /workspace/wyb-recut; export DISPLAY=:5
P="python3 ptr.py"
M=raw4/F5.marks; : > $M
mk(){ date +%s.%N >> $M; echo "$1" >> $M; }
bash rec4.sh F5 170 &
RP=$!
sleep 1.0
mk start
$P warp 1500 1200
sleep 3.0                      # idle head, pointer still
$P moveclick 2812 2006; mk menuopen; sleep 2.6   # open effort menu, hold it open to read
$P moveclick 2460 1805; mk standard; sleep 1.2   # choose Standard
$P moveclick 3100 1920; sleep 0.4   # input
xdotool type --delay 70 "Add a Low stock badge beside the 2 left in stock line in index.html and style it in styles.css. Don't add comments."
sleep 0.8
xdotool key Return; mk sent
wait $RP
