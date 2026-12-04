[CmdletBinding()]
param(
    [switch]$ReplaceModelsFile
)

$ErrorActionPreference = 'Stop'
$source = Join-Path $PSScriptRoot 'models.yml'
$agentDir = Join-Path $env:USERPROFILE '.omp\agent'
$target = Join-Path $agentDir 'models.yml'

if (-not (Test-Path -LiteralPath $source -PathType Leaf)) {
    throw "Template file was not found: $source"
}

New-Item -ItemType Directory -Path $agentDir -Force | Out-Null

if (Test-Path -LiteralPath $target -PathType Leaf) {
    if (-not $ReplaceModelsFile) {
        throw @"
An OMP models.yml already exists at:
  $target

To preserve its other provider entries, merge the `strata130k` provider from this repository's models.yml into that file.
If you intend to replace it, rerun: & .\setup.ps1 -ReplaceModelsFile
"@
    }

    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
    $backup = "$target.bak-$stamp"
    Copy-Item -LiteralPath $target -Destination $backup
    Write-Host "Backed up existing models.yml to $backup"
}

Copy-Item -LiteralPath $source -Destination $target -Force
Write-Host "Installed the Strata provider config to $target"
Write-Host 'The project .omp/config.yml and its skills/agent load automatically when you start OMP from this repository.'
