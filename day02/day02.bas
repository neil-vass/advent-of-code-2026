   10 open 1,8,8,"input,s,r"
   20 gosub 41
   30 print "part 1:";dist
   40 end
   41 dist=0 : p=0
   50 get#1, a$: if st=64 goto 200
   60 gosub 400 : gosub 600
   80 goto 50
  200 close 1
  210 return
  400 rem letter to index
  410 rem (in: a$, out:idx)
  420 if a$="r" then idx=0 : return
  430 if a$="o" then idx=1 : return
  440 if a$="y" then idx=2 : return
  450 if a$="g" then idx=3 : return
  460 if a$="b" then idx=4 : return
  470 if a$="v" then idx=5 : return
  480 print "invalid colour "+a$ : stop
  600 rem move
  610 rem (in: idx,dist,p, out: dist,p)
  620 if idx=p then dist=dist+6 : return
  630 if idx>p then dist=dist+(idx-p) : p=idx : return
  640 dist=dist+6-p+idx : p=idx : return
50000 rem test suite
50010 t$="obbvb" : e=16 : gosub 60000
50020 t$="roygbv" : e=11 : gosub 60000
50030 t$="vbgyor" : e=30 : gosub 60000
50040 t$="vvvvvv" : e=35 : gosub 60000
59999 end
60000 rem test runner
60010 open 15,8,15,"s0:test input":close 15
60020 open 2,8,8,"test input,s,w"
60030 print#2, t$
60040 close 2
60050 open 1,8,8,"test input,s,r"
60060 gosub 41
60070 if dist=e then print t$+" {lgrn}S pass{lblu}" : return
60080 print t$+" {lred}V fail: got";dist;"expect";e;"{lblu}"
60090 return
