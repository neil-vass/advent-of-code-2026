   10 dim counts(1000)
   20 open 1,8,8,"input,s,r"
   30 input#1,n
   40 eof=(st=64)
   50 counts(n)=counts(n)+1
   60 if not(eof) then 30
   70 close 1
   80 rem find top 3
   90 dim hi(3)
  100 for i=0 to 999
  110 if counts(i) > counts(hi(o)) then hi(0)=i : gosub 300
  120 next i
  130 rem multiply ids
  140 print hi(0)*hi(1)*hi(2)
  150 end
  300 rem sort list
  310 h0=counts(hi(0))
  320 h1=counts(hi(1))
  330 h2=counts(hi(2))
  340 if h0>h1 then tmp=hi(1) : hi(1)=hi(0) : hi(0)=tmp
  350 if h0>h2 then tmp=hi(2) : hi(2)=hi(1) : hi(1)=tmp
  360 return
