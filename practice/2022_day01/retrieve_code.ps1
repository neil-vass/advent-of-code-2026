# Fetch program from disk
c1541 D:\THEC64-drive8.d64 -read "day01" day01.prg

# Convert to text
petcat -2 -o day01.bas -- day01.prg
rm day01.prg
