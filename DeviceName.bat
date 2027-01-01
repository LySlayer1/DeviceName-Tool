@echo off
setlocal
set "KEY=HKLM\HARDWARE\DESCRIPTION\System\BIOS"
set "STORE=HKLM\SOFTWARE\DeviceNameTool"
set "COPY=%SystemRoot%\DeviceName.bat"

fltmc >nul 2>&1
if errorlevel 1 (
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

if /i "%~1"=="apply" goto :boot

echo 1 - Set a new device name
echo 2 - Remove (original name returns after restart)
choice /c 12 /n /m "Choose 1 or 2: "
if errorlevel 2 goto :remove

:ask
powershell -NoProfile -Command "$n=([string](Read-Host 'Enter device name')).Trim(); if($n -notmatch '^[A-Za-z0-9 ._()-]{1,40}$'){exit 1}; New-Item -Path 'HKLM:\SOFTWARE\DeviceNameTool' -Force | Out-Null; Set-ItemProperty -Path 'HKLM:\SOFTWARE\DeviceNameTool' -Name Name -Value $n"
if errorlevel 1 (
    echo Invalid name. Use English letters, numbers, space . _ - ^(^) up to 40 characters.
    goto :ask
)

call :apply
if errorlevel 1 goto :fail
copy /y "%~f0" "%COPY%" >nul
if errorlevel 1 goto :fail
schtasks /create /tn "DeviceName" /tr "\"%COPY%\" apply" /sc onstart /ru SYSTEM /rl highest /f >nul
if errorlevel 1 goto :fail
del "%SystemRoot%\DeviceName_Michel.bat" >nul 2>&1
echo Done. Device name is now: "%NAME%"
echo Close Telegram completely and open it again.
pause
exit /b

:boot
call :apply
exit /b

:apply
set "NAME="
for /f "tokens=2,*" %%A in ('reg query "%STORE%" /v Name 2^>nul') do set "NAME=%%B"
if not defined NAME exit /b 1
for %%V in (SystemFamily SystemProductName BaseBoardProduct) do reg add "%KEY%" /v %%V /t REG_SZ /d "%NAME%" /f >nul
exit /b

:remove
schtasks /delete /tn "DeviceName" /f >nul 2>&1
del "%COPY%" >nul 2>&1
del "%SystemRoot%\DeviceName_Michel.bat" >nul 2>&1
reg delete "%STORE%" /f >nul 2>&1
echo Removed. Restart the PC.
pause
exit /b

:fail
echo Something went wrong. The name may not stay after restart.
pause
exit /b 1
