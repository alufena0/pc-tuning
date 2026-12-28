@echo off
timeout /t 2 /nobreak >nul
call "C:\Users\Administrator\Documents\RunAsTI.bat" "%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "C:\Users\Administrator\Documents\Set DWM Threads.ps1"
exit /b
