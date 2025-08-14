@echo off
setlocal

REM Convert 90 minutes to seconds (90 * 60 = 5400)
set /a "delay_seconds=90 * 60"

echo System will hibernate in 90 minutes...
timeout /t %delay_seconds% /nobreak >nul

if %errorlevel% equ 0 (
    echo Hibernating now...
    shutdown /h 
) else (
    echo Hibernation was aborted.
)

endlocal
