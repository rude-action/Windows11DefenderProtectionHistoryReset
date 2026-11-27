@echo off
:: Schedule Defender Protection History cleanup using schtasks
:: Requires admin rights and will run at next reboot (ONSTART trigger)

echo Checking for administrator rights...
net session >nul 2>&1
if %ERRORLEVEL% neq 0 (
    echo.
    echo [ERROR] Please run this script as Administrator.
    pause
    exit /b 1
)

echo Creating scheduled cleanup task...

schtasks /create ^
  /tn "DefenderHistoryCleanup" ^
  /sc ONSTART ^
  /ru "SYSTEM" ^
  /f ^
  /tr "cmd /c cd /d C:\ProgramData\Microsoft\Windows Defender & rd /s /q Quarantine & cd Scans & rd /s /q History\Service & del /f mpenginedb.db*"

if %ERRORLEVEL% neq 0 (
    echo.
    echo [ERROR] Failed to create scheduled task.
    exit /b 1
)

echo.
echo [OK] Task created: DefenderHistoryCleanup
echo Cleanup will run automatically at next reboot.
echo.

choice /m "Restart now to clear Defender history (y/n)?" /c YN /n
if errorlevel 1 shutdown /r /t 0