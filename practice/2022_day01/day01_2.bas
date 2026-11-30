    1 cal=0 : dim hi(3)
   10 open 1,8,8,"input,s,r"
   20 if st<>0 then stop
   30 input#1,a$
   40 eof=(st=64)
   50 if a$="-" then gosub 200 : goto 30
   60 cal=cal+val(a$)
   70 if eof then gosub 200 : goto 90
   80 goto 30 : rem more lines to come
   90 close 1
  100 print "total: "; hi(0)+hi(1)+hi(2)
  110 end
  200 rem end of elf
  210 if cal > hi(0) then hi(0)=cal : gosub 300
  220 cal=0
  230 return
  300 rem sort list
  310 if hi(0) > hi(1) then tmp=hi(1) : hi(1)=hi(0) : hi(0)=tmp
  320 if hi(1) > hi(2) then tmp=hi(2) : hi(2)=hi(1) : hi(1)=tmp
  330 return
