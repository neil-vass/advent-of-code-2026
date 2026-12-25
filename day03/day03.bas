    1 rem@ \byte i,limit,side: \word result
    2 rem@ \constant base: \byte x,y,xmax,ymax,xbytes: \boolean eof
    3 rem@ \byte chunk=fast,cnum,b%(
    4 rem@ \word addr=fast: \byte al=fast
    5 rem@ \fastfor
    6 rem@ \word ya(: \byte xa(,xb(
    9 if peek(514)=84 goto 50000 : rem test mode
   10 open 1,8,8,"input,s,r"
   20 fs=-1 : rem full size grid (slow!)
   30 gosub 1000
   40 print "part 1:";result
   50 end
 1000 rem main
 1001 rem (in: open file on channel 1)
 1002 rem (out: result has num squares)
 1003 poke 53265,peek(53265) and 239
 1004 x2=.:dist=.:row=.:col=.:result=.:lo=.
 1009 ti$="000000"
 1010 dim b%(7): for i=0 to 7: b%(i)=2^i: next i
 1020 base=49152 : x=0 : y=0
 1030 xmax=9: ymax=9
 1035 if fs then xmax=142:ymax=142
 1040 xbytes=int((xmax/8)+1)
 1050 dim ya(142): for i=0 to ymax: ya(i)=base+i*xbytes: next i
 1051 dim xa(142): for i=0 to xmax: xa(i)=i/8: next i
 1052 dim xb(142): for i=0 to xmax: xb(i)=b%(i and 7): next i
 1060 for addr=base to base+xbytes*ymax: poke addr,0: next addr
 1070 rem read input, find squares
 1080 input#1, a$, a2$: eof=st=64
 1085 a$=a$+a2$
 1090 chunk=0 : cnum=0 : x=0
 1095 al=len(a$)
 1100 for i=0 to 7
 1110 if x>=al goto 1150
 1120 if asc(mid$(a$,x+1,1))<>35 goto 1150
 1130 chunk=chunk or b%(i)
 1131 addr=ya(y)+cnum: poke addr, chunk
 1132 if y=0 or x=0 goto 1150
 1133 limit=y: if y>x then limit=x
 1134 for side=1 to limit
 1135 addr=ya(y)+xa(x-side)
 1136 if (peek(addr) and xb(x-side))=0 goto 1145
 1137 addr=ya(y-side)+xa(x)
 1138 if (peek(addr) and xb(x))=0 goto 1145
 1139 addr=ya(y-side)+xa(x-side)
 1140 if (peek(addr) and xb(x-side))=0 goto 1145
 1141 result=result+1 : rem square!
 1145 next side
 1150 x=x+1: next i
 1155 chunk=0 : cnum=cnum+1
 1160 if x<al goto 1100
 1170 y=y+1 : x=0
 1180 if not(eof) goto 1080
 1190 close 1
 1191 poke 53265,peek(53265) or 16
 1195 print ti$;" squares found"
 1196 return
50000 rem test suite
50005 dim td$(10)
50010 clr: tn$="single": te=1
50015 rem dim td$(10)
50020 td$(0)="#.###,"
50030 td$(1)=".##.#,"
50040 td$(2)="##.##,"
50050 td$(3)=".#.#.,"
50060 td$(4)=".##.#,"
50070 gosub 60000
50110 clr: tn$="double": te=2
50115 rem dim td$(10)
50120 td$(0)="#,...#"
50130 td$(1)=".,...."
50140 td$(2)=".,.#.#"
50150 td$(3)=".,...."
50160 td$(4)="#,.#.#"
50170 gosub 60000
50210 clr: tn$="packed": te=30
50215 rem dim td$(10)
50220 td$(0)="###,##"
50230 td$(1)="###,##"
50240 td$(2)="###,##"
50250 td$(3)="###,##"
50260 td$(4)="###,##"
50270 gosub 60000
50305 rem lines can be split for reading
50310 clr: tn$="stitch": te=2
50315 rem dim td$(10)
50320 td$(0)="#..."
50325 td$(1)="#"
50330 td$(2)="...."
50335 td$(3)="."
50340 td$(4)="..#."
50345 td$(5)="#"
50350 td$(6)="...."
50355 td$(7)="."
50360 td$(8)="#.#."
50365 td$(9)="#"
50370 gosub 60000
59999 end
60000 rem test runner
60010 open 15,8,15,"s0:test input":close 15
60020 open 2,8,8,"test input,s,w"
60030 i=0
60040 if td$(i)="" goto 60060
60050 print#2, td$(i): i=i+1: goto 60040
60060 close 2
60070 open 1,8,8,"test input,s,r"
60080 gosub 1000
60090 if result=te then print tn$+" {lgrn}S pass{lblu}": return
60100 print tn$+" {lred}V fail: got";result;"expect";te;"{lblu}"
60110 return
