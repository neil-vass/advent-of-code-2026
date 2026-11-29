# Basic's INPUT# skips past empty lines - let's replace those with a recognizable char.
# Powershell wants to use Windows CRLF line endings, which the next tool (petcat) doesn't like,
# so we'll manually put LF endings.
(Get-Content input) |
Foreach-Object {($_ -replace "^$", "-") + "`n"} |
Set-Content -NoNewline input_formatted.txt

# Change from utf8 to PETSCII encoding.
petcat -text -w2 -o input.seq -- input_formatted.txt

# Load onto C64 disk, replacing any previous "input" file.
c1541 D:\THEC64-drive8.d64 -delete "input" -write input.seq "input,s"
