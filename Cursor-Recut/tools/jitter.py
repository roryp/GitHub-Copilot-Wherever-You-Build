import csv,math
rows=list(csv.DictReader(open("verify/pointer-displacement.csv")))
by={}
for r in rows: by.setdefault(r["scene"],[]).append(r)
for s,rs in by.items():
    spikes=[];rev=[];idle_mid=0
    for i in range(1,len(rs)-1):
        if rs[i]["piece"]!=rs[i-1]["piece"] or rs[i+1]["piece"]!=rs[i]["piece"]: continue
        d0,d1,d2=float(rs[i-1]["disp_out_px"]),float(rs[i]["disp_out_px"]),float(rs[i+1]["disp_out_px"])
        if d1>1.6*max(d0,d2)+10: spikes.append(rs[i]["master_t"])
        ax,ay=float(rs[i]["x_out"])-float(rs[i-1]["x_out"]),float(rs[i]["y_out"])-float(rs[i-1]["y_out"])
        bx,by_=float(rs[i+1]["x_out"])-float(rs[i]["x_out"]),float(rs[i+1]["y_out"])-float(rs[i]["y_out"])
        if math.hypot(ax,ay)>4 and math.hypot(bx,by_)>4 and ax*bx+ay*by_<0: rev.append(rs[i]["master_t"])
    print(f"{s}: velocity spikes={spikes or 'none'}; direction reversals (zig-zag)={rev or 'none'}")
