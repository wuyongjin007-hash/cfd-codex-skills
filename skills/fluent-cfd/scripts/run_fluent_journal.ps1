param(
    [string]$Journal,

    [string]$WorkingDirectory = (Get-Location).Path,

    [int]$Cores = 4,

    [string]$FluentExe = "D:\Program Files\ANSYS Inc\v221\fluent\ntbin\win64\fluent.exe",

    [string]$Dimension = "3ddp",

    [switch]$Gui,

    [switch]$Help
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

if ($Help -or [string]::IsNullOrWhiteSpace($Journal)) {
    @"
Run an ANSYS Fluent journal in batch mode.

Usage:
  powershell -ExecutionPolicy Bypass -File run_fluent_journal.ps1 -Journal C:\work\case.jou [-WorkingDirectory C:\work] [-Cores 4]

Options:
  -Journal           Fluent journal file to run.
  -WorkingDirectory  Directory where Fluent should run. Defaults to current directory.
  -Cores             Fluent processor count. Defaults to 4.
  -FluentExe         Fluent executable path. Defaults to ANSYS 2022 R1 on this host.
  -Dimension         Fluent dimension/precision token. Defaults to 3ddp.
  -Gui               Omit -g and show Fluent GUI.
  -Help              Show this help.
"@
    if ($Help) { exit 0 }
    exit 2
}

function Resolve-RequiredFile {
    param([string]$Path, [string]$Label)
    $resolved = Resolve-Path -LiteralPath $Path -ErrorAction Stop
    if (-not (Test-Path -LiteralPath $resolved -PathType Leaf)) {
        throw "$Label is not a file: $Path"
    }
    return $resolved.Path
}

$fluentPath = Resolve-RequiredFile -Path $FluentExe -Label "Fluent executable"
$journalPath = Resolve-RequiredFile -Path $Journal -Label "Journal"
$workPath = Resolve-Path -LiteralPath $WorkingDirectory -ErrorAction Stop

if ($journalPath -match "[^\x00-\x7F]" -or $workPath.Path -match "[^\x00-\x7F]") {
    Write-Warning "Journal or working directory contains non-ASCII characters. Fluent journals may misread these paths. Prefer an ASCII-only workspace."
}

$graphicsArg = if ($Gui) { "" } else { "-g" }
$arguments = @($Dimension)
if ($graphicsArg) { $arguments += $graphicsArg }
$arguments += "-t$Cores"
$arguments += "-i"
$arguments += $journalPath

Write-Host "Fluent: $fluentPath"
Write-Host "Journal: $journalPath"
Write-Host "WorkingDirectory: $($workPath.Path)"
Write-Host "Args: $($arguments -join ' ')"

Push-Location -LiteralPath $workPath.Path
try {
    & $fluentPath @arguments
    exit $LASTEXITCODE
}
finally {
    Pop-Location
}
