   10 dim counts(1000)
   20 open 1,8,8,"input,s,r"
   30 input#1,n
   40 eof=(st=64)
   50 counts(n)=counts(n)+1
   60 if not(eof) then 30
   70 close 1
   80 rem find lowest 3
   90 dim lo(3)
   95 counts(0)=99999
  100 for i=0 to 999
  105 if counts(i)=0 then next i
  110 if counts(i) < counts(lo(0)) then lo(0)=i : gosub 300
  120 next i
  130 rem multiply ids
  140 print lo(0)*lo(1)*lo(2)
  150 end
  300 rem sort list
  310 l0=counts(lo(0))
  320 l1=counts(lo(1))
  330 l2=counts(lo(2))
  340 if l0<l1 then tmp=lo(1) : lo(1)=lo(0) : lo(0)=tmp
  350 if l0<l2 then tmp=lo(2) : lo(2)=lo(1) : lo(1)=tmp
  360 return
