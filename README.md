# StaySessionLive
Keeps your session alive by clicking and nudging the mouse 4 px right / 4 px left, one step every 10 seconds.

No installation needed (uses PowerShell, built into Windows).

- `StaySessionLive.ps1` - the main script (click + move loop).
- `StaySessionLive.bat` - downloads the latest `StaySessionLive.ps1` from this repo and runs it. Run this one, or schedule it.

## Task Scheduler
Create a task that runs `StaySessionLive.bat`, trigger "At log on", and choose **Run only when user is logged on** (mouse control needs the interactive desktop). Or in a terminal:

    schtasks /create /tn StaySessionLive /tr "C:\path\to\StaySessionLive.bat" /sc onlogon

Stop it by ending the `powershell.exe` process in Task Manager.
