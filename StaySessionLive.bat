@echo off
rem Fetches the latest StaySessionLive.ps1 from GitHub and runs it. Point Task Scheduler at this file.
powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -Command "[Net.ServicePointManager]::SecurityProtocol='Tls12'; for(;;){try{$s=irm 'https://raw.githubusercontent.com/Sumithub3/StaySessionLive/main/StaySessionLive.ps1';break}catch{sleep 30}}; iex $s"
