    1 cal=0 : hi=0
   10 open 1,8,8,"input,s,r"
   20 input#1,a$ : eof=(st=64)
   30 if a$="-" then gosub 200 : goto 20
   40 cal=cal+val(a$)
   50 if eof then gosub 200 : goto 70
   60 goto 20 : rem more lines to come
   70 close 1
   80 print "part 1: "; hi
   90 end
  200 rem end of elf
  210 if cal > hi then hi=cal
  220 cal=0
  230 return
