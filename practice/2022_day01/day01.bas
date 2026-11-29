    1 cal=0 : highest=0
   10 open 1,8,8,"input,s,r"
   20 if st<>0 then stop
   30 input#1,a$
   40 eof=(st=64)
   50 if a$="-" then gosub 200 : goto 30
   60 cal=cal+val(a$)
   70 if eof then gosub 200 : goto 90
   80 goto 30 : rem more lines to come
   90 close 1
  100 print "highest: "; highest
  110 end
  200 rem end of elf
  210 if cal > highest then highest=cal
  220 cal=0
  230 return
