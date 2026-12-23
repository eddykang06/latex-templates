# new.ps1
# Makes a new LaTeX project from a template: copies templates\<template> and
# everything in common\ into one flat folder, and zips it for Overleaf
# (New Project > Upload Project).
#
#   .\new.ps1 notes cs2281-notes
#   .\new.ps1 research flowmaps-writeup -Dir ..\..\research
param(
    [Parameter(Mandatory = $true, Position = 0)][string]$Template,
    [Parameter(Mandatory = $true, Position = 1)][string]$Name,
    [string]$Dir = (Get-Location).Path,
    [switch]$NoZip
)
$ErrorActionPreference = 'Stop'

$src = Join-Path $PSScriptRoot "templates\$Template"
if (-not (Test-Path $src)) {
    $names = (Get-ChildItem -Directory (Join-Path $PSScriptRoot 'templates')).Name -join ', '
    throw "No template '$Template'. Available: $names"
}
$dst = Join-Path $Dir $Name
if (Test-Path $dst) { throw "$dst already exists" }

New-Item -ItemType Directory $dst | Out-Null
Copy-Item -Recurse (Join-Path $PSScriptRoot 'common\*') $dst
Copy-Item -Recurse (Join-Path $src '*') $dst
Write-Output "created $dst"

if (-not $NoZip) {
    $zip = "$dst.zip"
    Compress-Archive -Path (Join-Path $dst '*') -DestinationPath $zip -Force
    Write-Output "zipped  $zip  (Overleaf: New Project > Upload Project)"
}
