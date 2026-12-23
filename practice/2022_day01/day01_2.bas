    1 cal=0 : dim hi(3)
   10 open 1,8,8,"input,s,r"
   20 input#1,a$ : eof=(st=64)
   30 if a$="-" then gosub 200 : goto 20
   40 cal=cal+val(a$)
   50 if eof then gosub 200 : goto 70
   60 goto 20 : rem more lines to come
   70 close 1
   80 print "total: "; hi(0)+hi(1)+hi(2)
   90 end
  200 rem end of elf
  210 if cal > hi(0) then hi(0)=cal : gosub 300
  220 cal=0
  230 return
  300 rem sort list
  310 if hi(0) > hi(1) then tmp=hi(1) : hi(1)=hi(0) : hi(0)=tmp
  320 if hi(1) > hi(2) then tmp=hi(2) : hi(2)=hi(1) : hi(1)=tmp
  330 return
