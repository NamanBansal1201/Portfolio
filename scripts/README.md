# Shutdown-after-other-session scripts

OpenCode does not expose a direct "another session has finished" signal, so these
scripts use a **marker file** handshake instead.

## Files

| File | Purpose |
|------|---------|
| `watch-other-session-shutdown.ps1` | Runs in the session that should shut down the laptop. Polls for the marker, then runs `shutdown /s`. |
| `signal-session-done.ps1` | Runs in the **other** session when its tasks are complete. Creates the marker file. |

## How to use

1. **In the session doing the work** (the one you want to wait for), when it finishes:
   ```powershell
   .\scripts\signal-session-done.ps1
   ```
   This creates `%TEMP%\opencode\other-session-done.flag`.

2. **In the session that should power off**, start the watcher:
   ```powershell
   .\scripts\watch-other-session-shutdown.ps1
   ```
   It will check every 5 seconds. When it sees the marker, it shuts down Windows after 60 seconds.

## Customize

```powershell
# Different marker, poll every 10 seconds, shutdown after 30 seconds
.\scripts\watch-other-session-shutdown.ps1 `
    -MarkerFile C:\temp\my-done.flag `
    -PollIntervalSeconds 10 `
    -ShutdownDelaySeconds 30
```

Make sure both scripts use the same `-MarkerFile` path.

## Cancel a pending shutdown

If you change your mind after the watcher has triggered:
```cmd
shutdown /a
```

## Immediate shutdown (one-off)

If you just want to shut down right now without waiting:
```cmd
shutdown /s /t 0
```