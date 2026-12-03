   10 open 1,8,8,"input,s,r"
   20 gosub 41
   30 print "part 2:";dist
   40 end
   41 dist=0 : p=0 : dim counts(6)
   49 rem populate counts from input
   50 get#1, a$: if st=64 goto 200
   60 gosub 400
   70 counts(idx)=counts(idx)+1
   80 goto 50
  200 close 1
  210 rem pick steps until we run out
  220 gosub 800 : rem choose
  230 if idx=-1 then return
  240 gosub 600 : rem move
  250 goto 220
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
  800 rem choose
  810 rem (in: p,counts, out: idx,counts)
  820 idx=-1
  830 if counts(p)>0 then idx=p: goto 920
  840 if p=0 goto 890
  850 for i=p-1 to 0 step -1
  860 if counts(i)>0 then idx=i: i=0
  870 next i
  880 if p=5 goto 920
  890 for i=5 to p+1 step -1
  900 if counts(i)>0 then idx=i: i=p+1
  910 next i
  920 if idx>-1 then counts(idx)=counts(idx)-1
  930 return
50000 rem test suite
50010 clr: t$="rybryb" : e=32 :gosub 60000
50020 clr: t$="vrvbvg" : e=33 :gosub 60000
50030 clr: t$="groovyyoyo" : e=55 :gosub 60000
50040 clr: t$="roygbvroygbvroygbv" : e=103 :gosub 60000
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
