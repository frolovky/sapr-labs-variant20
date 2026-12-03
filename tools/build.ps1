param(
    [string]$QuartusRoot = 'D:\tmp\qweb20\tools\quartus',
    [string]$ModelSim = 'D:\altera\13.0\modelsim_ase\win32aloem\vsim.exe',
    [string]$BuildParent = 'D:\tmp',
    [switch]$Simulate
)
$ErrorActionPreference = 'Stop'
$source = Split-Path -Parent $PSScriptRoot
$stage = Join-Path $BuildParent ('sapr20-de1-' + [guid]::NewGuid().ToString('N').Substring(0, 8))
if ($stage -match '[^ -~]|\s') { throw 'Use an ASCII build path without spaces.' }

function Invoke-Logged($exe, $log, $arguments) {
    & $exe @arguments *> $log
    if ($LASTEXITCODE -ne 0) {
        Get-Content $log -Tail 25
        throw "$exe failed (exit $LASTEXITCODE). Log: $(Resolve-Path $log)"
    }
}

function Save-Results($design, $patterns) {
    $results = Join-Path $source "results\$design"
    New-Item -ItemType Directory -Force $results | Out-Null
    foreach ($pattern in $patterns) {
        Get-ChildItem -Path $pattern -ErrorAction SilentlyContinue |
            Copy-Item -Destination $results -Force
    }
}

New-Item -ItemType Directory -Force $stage | Out-Null
foreach ($design in 'lab1','lab2','lab3','lab4') {
    Copy-Item "$source\$design" -Destination $stage -Recurse
}
Write-Host "ASCII build directory: $stage"
foreach ($design in 'lab1','lab2','lab3','lab4') {
    Push-Location (Join-Path $stage $design)
    try {
        if ($design -in 'lab3','lab4') {
            if ($design -eq 'lab4') {
                Copy-Item "$source\lab3\create_system.tcl" . -Force
            }
            Copy-Item "$PSScriptRoot\nios_sim.do" . -Force
            $assembly = if ($design -eq 'lab3') { 'traffic.S' } else { 'apb_demo.S' }
            $niosBin = Join-Path (Split-Path $QuartusRoot) 'nios2eds\bin\gnu\H-i686-mingw32\bin'
            & "$PSScriptRoot/build_firmware.ps1" -Source $assembly -NiosBin $niosBin *> firmware.log
            Invoke-Logged "$QuartusRoot\sopc_builder\bin\qsys-script.exe" create.log @(
                '--search-path=.,$', '--script=create_system.tcl'
            )
            if (Select-String create.log -Pattern 'Error:') { throw "Qsys reported an error in $design." }
            $generation = @('nios_system.qsys', '--search-path=.,$', '--synthesis=VERILOG')
            if ($Simulate) { $generation += '--simulation=VERILOG' }
            Invoke-Logged "$QuartusRoot\sopc_builder\bin\qsys-generate.exe" generate.log $generation
        }

        if ($Simulate) {
            $macro = if ($design -in 'lab1','lab2') { 'sim.do' } else { 'nios_sim.do' }
            Invoke-Logged $ModelSim sim.log @('-c', '-do', $macro)
        }

        if ($design -ne 'lab2') {
            $revision = if ($design -eq 'lab1') { 'lab1' } else { 'board_top' }
            Invoke-Logged "$QuartusRoot\bin\quartus_sh.exe" compile.log @('--flow', 'compile', $revision)
            if (Test-Path "output_files\$revision.sof") {
                Invoke-Logged "$QuartusRoot\bin\quartus_cpf.exe" sof-check.log @(
                    '-c', "output_files\$revision.sof", 'validation.rbf'
                )
            }
            if ($design -eq 'lab1' -and $Simulate) {
                Invoke-Logged "$QuartusRoot\bin\quartus_eda.exe" netlist.log @(
                    '--simulation', '--tool=modelsim', '--format=verilog', $revision
                )
                Invoke-Logged $ModelSim timing.log @('-c', '-do', 'timing.do')
            }
        }

        Save-Results $design @('firmware.elf', '*.log', 'output_files\*.sof', 'output_files\*.pin',
            'output_files\*.flow.rpt', 'output_files\*.fit.rpt',
            'output_files\*.sta.rpt', 'output_files\*.summary')
        if ($design -ne 'lab2' -and !(Test-Path "output_files\$revision.sof")) {
            throw "No $revision.sof for $design. Check compile.log for license/assembler warnings."
        }
    } finally {
        Pop-Location
    }
}




