import csv,math,subprocess,bisect,os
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
    dd="raw3" if os.path.exists(f"raw3/{n}.mp4") else "raw4"
    st=float(open(f"{dd}/{n}.start").read()); en=float(open(f"{dd}/{n}.end").read())
    dur=float(subprocess.check_output(["ffprobe","-v","error","-show_entries","format=duration","-of","csv=p=0",f"{dd}/{n}.mp4"]).decode())
    L=en-st-dur; rows=[(float(r["t"])-st-L,int(r["x"]),int(r["y"])) for r in csv.DictReader(open(f"{dd}/{n}.ptr.csv"))]
    logs[n]=rows; return rows
def at(rows,t):
    i=bisect.bisect_right([r[0] for r in rows],t)-1; i=max(0,i); return rows[i][1],rows[i][2]
# v3 nominal pieces (dissolve handles excluded; handles are checked separately below)
scenes={"Opening tail (3.0-6.0 master)":(None,1,0,0,[("C",0.5,3.5)],3.0),
 "Fusion":(FZ,0.96,0.93,[("F5",5.4,11.4),("F5",12.0,13.6),("F5",15.8,17.8),("F5",52.2,53.6)],6.0),
 "Customizations":(None,0,0,[("C4",8.0,11.0),("C4",24.2,25.9),("C4",27.2,28.9),("C4",29.8,31.4)],17.0),
 "Handoff":(None,0,0,[("H",0.9,4.9),("H4",2.6,6.3)],25.0),
 "Eclipse":(EZ,1.0,0.45,[("E4",1.2,4.2),("E4",6.8,9.866667),("E4",79.6,82.566667)],32.7)}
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

# Boundary check: pointer position and motion across each scene boundary, including the dissolve handles.
def pos(n,t): return at(load(n),t)
def moving(n,t0,t1):
    p=[pos(n,t0+i/30) for i in range(int(round((t1-t0)*30))+1)]
    return max(math.hypot(a[0]-p[0][0],a[1]-p[0][1]) for a in p)>2
B=[("Opening -> Fusion",6.0,0.0,("C",3.5),("F5",5.4)),
   ("Fusion -> Customizations",17.0,0.2,("F5",53.6),("C4",8.0)),
   ("Customizations -> Handoff",25.0,0.2,("C4",31.4),("H",0.9)),
   ("Handoff -> Eclipse",32.7,0.2,("H4",6.3),("E4",1.2)),
   ("Eclipse -> Xcode (James's footage)",41.7333,0.0,("E4",82.566667),None)]
print("Boundary checks (take-time windows include the dissolve handles):")
for name,m,h,(on,ot),inc in B:
    inn,it = inc if inc else (None,None)
    o=pos(on,ot); i=pos(inn,it) if inn else None
    om=moving(on,ot-h-0.1,ot+h); im=moving(inn,it-h,it+h+0.1) if inn else None
    print(f"  {name} at {m:.3f}s: outgoing {on} {o} moving={om}; incoming {inn} {i} moving={im}")
