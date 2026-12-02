param(
    [Parameter(Mandatory=$true)]
    [string]$ProgramName,

    [Parameter(Mandatory=$false)]
    [ValidateScript({ Test-Path $_ -PathType Container })]
    [string]$OutputFolder = ".",

    [Parameter(Mandatory=$false)]
    [ValidateScript({ Test-Path $_ -PathType Leaf })]
    [string]$C64Disk = "D:\THEC64-drive8.d64"
)

# Fetch program from disk
c1541 $C64Disk -read `"$ProgramName`" $ProgramName".prg"

# Convert to text
petcat -2 -o $ProgramName".bas" -- $ProgramName".prg"
Move-Item -Force $ProgramName".bas" $OutputFolder
Remove-Item $ProgramName".prg"
