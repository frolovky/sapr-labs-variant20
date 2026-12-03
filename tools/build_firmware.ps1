param(
    [Parameter(Mandatory=$true)][string]$Source,
    [Parameter(Mandatory=$true)][string]$NiosBin
)
$ErrorActionPreference = 'Stop'
foreach($step in @(
    @('nios2-elf-as.exe','-o','firmware.o',$Source),
    @('nios2-elf-ld.exe','-Ttext=0','-e','0','-o','firmware.elf','firmware.o'),
    @('nios2-elf-objcopy.exe','-O','binary','-j','.text','firmware.elf','firmware.bin')
)){
    $exe=Join-Path $NiosBin $step[0]
    & $exe @($step[1..($step.Count-1)])
    if($LASTEXITCODE){throw "Firmware tool failed: $exe"}
}
$binary=[IO.File]::ReadAllBytes((Join-Path (Get-Location) 'firmware.bin'))
if($binary.Length -gt 16384 -or $binary.Length % 4){throw 'Firmware size is invalid'}
$records=for($address=0;$address -lt 4096;$address++){
    $offset=$address*4
    $word=if($offset -lt $binary.Length){[BitConverter]::ToUInt32($binary,$offset)}else{0}
    $bytes=@(4,($address -shr 8),($address -band 255),0,
        (($word -shr 24) -band 255),(($word -shr 16) -band 255),
        (($word -shr 8) -band 255),($word -band 255))
    $checksum=(-($bytes | Measure-Object -Sum).Sum) -band 255
    ':' + (($bytes + @($checksum) | ForEach-Object { '{0:X2}' -f [int]$_ }) -join '')
}
[IO.File]::WriteAllLines((Join-Path (Get-Location) 'firmware.hex'),
    @($records)+@(':00000001FF'),[Text.Encoding]::ASCII)
Write-Output "GNU Nios II firmware assembled: $($binary.Length) bytes"
