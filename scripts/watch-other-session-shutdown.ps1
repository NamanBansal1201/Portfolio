<#
.SYNOPSIS
    Watches for a completion marker from another OpenCode session, then shuts down the laptop.

.DESCRIPTION
    OpenCode does not expose a direct "another session finished" signal, so this
    script polls for a marker file. The other session should create that marker
    when its tasks are complete.

    Default marker file: %TEMP%\opencode\other-session-done.flag

.PARAMETER MarkerFile
    Path to the completion marker file.

.PARAMETER PollIntervalSeconds
    How often (in seconds) to check for the marker.

.PARAMETER ShutdownDelaySeconds
    Seconds to wait before shutting down after the marker is seen
    (gives you time to cancel with `shutdown /a`).

.EXAMPLE
    .\watch-other-session-shutdown.ps1

.EXAMPLE
    .\watch-other-session-shutdown.ps1 -MarkerFile C:\temp\done.flag -PollIntervalSeconds 10 -ShutdownDelaySeconds 30
#>
[CmdletBinding()]
param(
    [string]$MarkerFile = "$env:TEMP\opencode\other-session-done.flag",
    [int]$PollIntervalSeconds = 5,
    [int]$ShutdownDelaySeconds = 60
)

function Write-Timestamp {
    param([string]$Message)
    Write-Host ("[{0}] {1}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss"), $Message)
}

Write-Timestamp "Watching for completion marker: $MarkerFile"
Write-Timestamp "Poll interval: $PollIntervalSeconds seconds"
Write-Timestamp "Shutdown delay after detection: $ShutdownDelaySeconds seconds"
Write-Timestamp "Press Ctrl+C to abort."
Write-Timestamp ""

try {
    while ($true) {
        if (Test-Path -Path $MarkerFile -PathType Leaf) {
            Write-Timestamp "Completion marker detected."
            if ($ShutdownDelaySeconds -gt 0) {
                Write-Timestamp "Shutting down in $ShutdownDelaySeconds seconds..."
                Write-Timestamp "To cancel, open another terminal and run:  shutdown /a"
                shutdown /s /t $ShutdownDelaySeconds /c "Other OpenCode session tasks finished."
            } else {
                Write-Timestamp "Shutting down immediately..."
                shutdown /s /t 0 /c "Other OpenCode session tasks finished."
            }
            break
        }
        Start-Sleep -Seconds $PollIntervalSeconds
    }
}
catch [System.Management.Automation.ActionPreferenceStopException] {
    Write-Timestamp "Aborted by user."
    exit 130
}