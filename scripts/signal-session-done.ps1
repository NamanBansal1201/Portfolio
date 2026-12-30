<#
.SYNOPSIS
    Creates the completion marker file so the watcher knows this session is finished.

.DESCRIPTION
    Run this in the OTHER OpenCode session when its tasks are complete.
    It creates the marker file that watch-other-session-shutdown.ps1 is waiting for.

.PARAMETER MarkerFile
    Path to the completion marker file (must match the watcher's MarkerFile).
#>
[CmdletBinding()]
param(
    [string]$MarkerFile = "$env:TEMP\opencode\other-session-done.flag"
)

$dir = Split-Path -Parent $MarkerFile
if (-not (Test-Path -Path $dir)) {
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
}

Set-Content -Path $MarkerFile -Value ((Get-Date).ToString("o"))
Write-Host "Marker created: $MarkerFile"