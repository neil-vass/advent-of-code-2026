# Basic's INPUT# doesn't want to fetch more than 80 char at time, so we'll split them.
# Powershell wants to use Windows CRLF line endings, which the next tool (petcat) doesn't like,
# so we'll manually put LF endings.
(Get-Content input) |
Foreach-Object {($_ -replace "^(.{78})(.+)$",  "`$1`n`$2`n")} |
Set-Content -NoNewline input_formatted.txt

#"`$1`n`$2`n"

# Change from utf8 to PETSCII encoding.
petcat -text -w2 -o input.seq -- input_formatted.txt

# Load onto C64 disk, replacing any previous "input" file.
c1541 D:\THEC64-drive8.d64 -delete "input" -write input.seq "input,s"
