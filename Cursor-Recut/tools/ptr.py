#!/usr/bin/env python3
"""Calm pointer control via XTest (no teleports). Usage:
  ptr.py move X Y [dur]      eased curved move
  ptr.py click [settle]       settle then left click (no motion)
  ptr.py moveclick X Y [dur]  move, settle 0.22 s, click
  ptr.py log OUT.csv          log pointer at 120 Hz until killed
"""
import ctypes, sys, time, math, os
X = ctypes.cdll.LoadLibrary("libX11.so.6"); T = ctypes.cdll.LoadLibrary("libXtst.so.6")
X.XOpenDisplay.restype = ctypes.c_void_p
d = X.XOpenDisplay(os.environ.get("DISPLAY", ":2").encode())
if not d: sys.exit("no display")
root = X.XDefaultRootWindow(ctypes.c_void_p(d))
def pos():
    r=ctypes.c_ulong(); c=ctypes.c_ulong(); rx=ctypes.c_int(); ry=ctypes.c_int(); wx=ctypes.c_int(); wy=ctypes.c_int(); m=ctypes.c_uint()
    X.XQueryPointer(ctypes.c_void_p(d), ctypes.c_ulong(root), ctypes.byref(r), ctypes.byref(c), ctypes.byref(rx), ctypes.byref(ry), ctypes.byref(wx), ctypes.byref(wy), ctypes.byref(m))
    return rx.value, ry.value
def warp(x,y):
    T.XTestFakeMotionEvent(ctypes.c_void_p(d), -1, int(round(x)), int(round(y)), 0); X.XFlush(ctypes.c_void_p(d))
def move(x1,y1,dur=None):
    x0,y0=pos(); dx,dy=x1-x0,y1-y0; dist=math.hypot(dx,dy)
    if dist<2: return
    if dur is None: dur=min(1.2,max(0.6,0.5+dist/1800))
    n=max(2,int(dur*120)); px,py=(-dy/dist,dx/dist) if dist else (0,0)
    bend=min(60,0.07*dist)
    t0=time.time()
    for i in range(1,n+1):
        t=i/n; e=4*t**3 if t<0.5 else 1-(-2*t+2)**3/2
        off=bend*math.sin(math.pi*e)
        warp(x0+dx*e+px*off, y0+dy*e+py*off)
        tgt=t0+dur*i/n; s=tgt-time.time()
        if s>0: time.sleep(s)
    warp(x1,y1)
def click(settle=0.22):
    time.sleep(settle); T.XTestFakeButtonEvent(ctypes.c_void_p(d),1,1,0); X.XFlush(ctypes.c_void_p(d)); time.sleep(0.07); T.XTestFakeButtonEvent(ctypes.c_void_p(d),1,0,0); X.XFlush(ctypes.c_void_p(d))
a=sys.argv
if a[1]=="move": move(int(a[2]),int(a[3]),float(a[4]) if len(a)>4 else None)
elif a[1]=="click": click(float(a[2]) if len(a)>2 else 0.22)
elif a[1]=="moveclick": move(int(a[2]),int(a[3]),float(a[4]) if len(a)>4 else None); click()
elif a[1]=="warp": warp(int(a[2]),int(a[3]))   # only for staging outside recordings
elif a[1]=="log":
    f=open(a[2],"w"); f.write("t,x,y\n")
    while True:
        x,y=pos(); f.write("%.4f,%d,%d\n"%(time.time(),x,y)); f.flush(); time.sleep(1/120)
