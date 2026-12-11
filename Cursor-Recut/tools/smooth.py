import csv,math,subprocess,bisect
def ease(u): return 0.5-0.5*math.cos(math.pi*u)
def FZ(t):
    if t<0.3: return 1
    if t<1.1: return 1+0.42*ease((t-0.3)/0.8)
    if t<2.3: return 1.42
    if t<3.0: return 1.42-0.42*ease((t-2.3)/0.7)
    return 1
def EZ(t):
    if t<2.8: return 1
    if t<3.8: return 1+0.2*ease((t-2.8))
    if t<8.0: return 1.2
    if t<9.0: return 1.2-0.2*ease(t-8.0)
    return 1
logs={}
def load(n):
    if n in logs: return logs[n]
    st=float(open(f"raw3/{n}.start").read()); en=float(open(f"raw3/{n}.end").read())
    dur=float(subprocess.check_output(["ffprobe","-v","error","-show_entries","format=duration","-of","csv=p=0",f"raw3/{n}.mp4"]).decode())
    L=en-st-dur; rows=[(float(r["t"])-st-L,int(r["x"]),int(r["y"])) for r in csv.DictReader(open(f"raw3/{n}.ptr.csv"))]
    logs[n]=rows; return rows
def at(rows,t):
    i=bisect.bisect_right([r[0] for r in rows],t)-1; i=max(0,i); return rows[i][1],rows[i][2]
scenes={"Opening tail (3.0-6.0 master)":(None,1,0,0,[("C",0.5,3.5)],3.0),
 "Fusion":(FZ,0.96,0.93,[("F",0.6,5.1),("F",5.1,9.1),("F",71.3,73.8)],6.0),
 "Customizations":(None,0,0,[("C2",3.9,6.9),("C2",33.5,38.5)],17.0),
 "Handoff":(None,0,0,[("H",0.9,4.9),("H2",0.7,4.4)],25.0),
 "Eclipse":(EZ,1.0,0.45,[("E",1.2,4.2),("E",40.6,43.6),("E",73.0,76.0333)],32.7)}
out=open("verify/pointer-displacement.csv","w"); out.write("scene,master_t,clip_t,piece,x_out,y_out,disp_out_px,screen_disp_px\n")
for name,v in scenes.items():
    if len(v)==6: zf,ax,ay,_,pieces,m0=v[0],0,0,0,v[4],v[5]
    else: zf,ax,ay,pieces,m0=v
    ct=0; prev=None; prevs=None; maxin=0; maxscr=0; cuts=[]; frames=0
    for pi,(n,a,b) in enumerate(pieces):
        rows=load(n); nf=round((b-a)*30)
        for k in range(nf):
            t=a+k/30; x,y=at(rows,t); z=zf(ct) if zf else 1
            xo=(x-ax*3840*(1-1/z))*z/2; yo=(y-ay*2160*(1-1/z))*z/2
            d=math.hypot(xo-prev[0],yo-prev[1]) if prev else 0
            sd=math.hypot((x-prevs[0])/2,(y-prevs[1])/2) if prevs else 0
            vis=0<=xo<1920 and 0<=yo<1080
            if not vis: print("  OUT OF FRAME",name,round(m0+ct,2))
            if k==0 and pi>0: cuts.append((round(m0+ct,2),round(d)))
            else: maxin=max(maxin,d); maxscr=max(maxscr,sd)
            out.write(f"{name},{m0+ct:.3f},{ct:.3f},{pi},{xo:.0f},{yo:.0f},{d:.1f},{sd:.1f}\n")
            prev=(xo,yo); prevs=(x,y); ct+=1/30; frames+=1
    print(f"{name}: frames={frames} max per-frame displacement in output (pointer+camera)={maxin:.1f}px, pointer-only (1080p units)={maxscr:.1f}px, jumps at cuts={cuts}")
