#Requires -Version 5.1
<#
.SYNOPSIS
  Create a session trace from templates/trace.md.
.EXAMPLE
  ./scripts/new-trace.ps1 -Topic orders-incremental -Harness copilot
#>
param(
    [Parameter(Mandatory = $true)][ValidatePattern('^[a-z0-9][a-z0-9-]*$')][string]$Topic,
    [string]$Harness = 'copilot'
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$now = Get-Date
$file = Join-Path $root ("traces\{0}_{1}_{2}.md" -f $now.ToString('yyyy-MM-dd'), $Harness, $Topic)
if (Test-Path $file) { Write-Host "Trace exists: $file"; exit 0 }
$stamp = $now.ToString('yyyy-MM-dd HH:mm:ss (zzz)')
(Get-Content (Join-Path $root 'templates\trace.md') -Raw) `
    -replace '<topic>', $Topic `
    -replace '- Date: YYYY-MM-DD', "- Date: $($now.ToString('yyyy-MM-dd'))" `
    -replace '- Session start: .*', "- Session start: $stamp" `
    -replace '- Harness / model: .*', "- Harness / model: $Harness" |
    Set-Content -Path $file -Encoding utf8
Write-Host "Created $file"
