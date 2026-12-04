@echo off
setlocal enabledelayedexpansion
title Riot Vanguard Toggle

:: Ensure Administrator Privileges.
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

:: Configuring ANSI Colors.
for /F "delims=#" %%E in ('"prompt #$E# & for %%E in (1) do rem"') do set "ESC=%%E"

set "RESET=%ESC%[0m"
set "BOLD=%ESC%[1m"
set "RED=%ESC%[91m"
set "GREEN=%ESC%[92m"
set "YELLOW=%ESC%[93m"
set "BLUE=%ESC%[94m"
set "MAGENTA=%ESC%[95m"
set "CYAN=%ESC%[96m"
set "WHITE=%ESC%[97m"

:: Riot Vanguard Menu.
:Menu
cls
echo %CYAN%========================================================================%RESET%
echo %BOLD%%MAGENTA%                          Riot Vanguard Toggle%RESET%
echo %CYAN%========================================================================%RESET%
echo.

call :Check_Service vgc VGC_START VGC_RUN
call :Check_Service vgk VGK_START VGK_RUN
call :Check_Tray TRAY_START TRAY_RUN

set "STATE=MIXED"
if "!VGC_START!"=="NOT_FOUND" if "!VGK_START!"=="NOT_FOUND" set "STATE=NOT_FOUND"
if "!VGC_START!"=="ENABLED" if "!VGK_START!"=="ENABLED" if not "!TRAY_START!"=="DISABLED" set "STATE=ON"
if "!VGC_START!"=="DISABLED" if "!VGK_START!"=="DISABLED" if not "!TRAY_START!"=="ENABLED" set "STATE=OFF"

if "!VGC_START!"=="ENABLED"   echo %YELLOW%[*]%RESET% %BOLD%%WHITE%Vanguard Service ^(%CYAN%vgc%WHITE%^) : %GREEN%Enabled%RESET% %WHITE%^(!VGC_RUN!^)%RESET%
if "!VGC_START!"=="DISABLED"  echo %YELLOW%[*]%RESET% %BOLD%%WHITE%Vanguard Service ^(%CYAN%vgc%WHITE%^) : %RED%Disabled%RESET% %WHITE%^(!VGC_RUN!^)%RESET%
if "!VGC_START!"=="NOT_FOUND" echo %YELLOW%[*]%RESET% %BOLD%%WHITE%Vanguard Service ^(%CYAN%vgc%WHITE%^) : %RED%Not Found%RESET%

if "!VGK_START!"=="ENABLED"   echo %YELLOW%[*]%RESET% %BOLD%%WHITE%Vanguard Driver  ^(%CYAN%vgk%WHITE%^) : %GREEN%Enabled%RESET% %WHITE%^(!VGK_RUN!^)%RESET%
if "!VGK_START!"=="DISABLED"  echo %YELLOW%[*]%RESET% %BOLD%%WHITE%Vanguard Driver  ^(%CYAN%vgk%WHITE%^) : %RED%Disabled%RESET% %WHITE%^(!VGK_RUN!^)%RESET%
if "!VGK_START!"=="NOT_FOUND" echo %YELLOW%[*]%RESET% %BOLD%%WHITE%Vanguard Driver  ^(%CYAN%vgk%WHITE%^) : %RED%Not Found%RESET%

if "!TRAY_START!"=="ENABLED"   echo %YELLOW%[*]%RESET% %BOLD%%WHITE%Vanguard Tray    ^(%CYAN%app%WHITE%^) : %GREEN%Enabled%RESET% %WHITE%^(!TRAY_RUN!^)%RESET%
if "!TRAY_START!"=="DISABLED"  echo %YELLOW%[*]%RESET% %BOLD%%WHITE%Vanguard Tray    ^(%CYAN%app%WHITE%^) : %RED%Disabled%RESET% %WHITE%^(!TRAY_RUN!^)%RESET%
if "!TRAY_START!"=="NOT_FOUND" echo %YELLOW%[*]%RESET% %BOLD%%WHITE%Vanguard Tray    ^(%CYAN%app%WHITE%^) : %RED%Not Found%RESET%
echo.

set "TAG1="
set "TAG2="
if "!STATE!"=="OFF" set "TAG1=%BOLD%%GREEN%[Current]%RESET%"
if "!STATE!"=="ON"  set "TAG2=%BOLD%%GREEN%[Current]%RESET%"

echo %YELLOW%[1]%RESET% %BOLD%%RED%Disable%RESET% %WHITE%Riot Vanguard ^(vgc ^& vgk^)%RESET% !TAG1!
echo %YELLOW%[2]%RESET% %BOLD%%GREEN%Enable%RESET%  %WHITE%Riot Vanguard ^(vgc ^& vgk^)%RESET% !TAG2!
echo %YELLOW%[3]%RESET% %BOLD%%CYAN%Refresh%RESET% %WHITE%Service ^& Driver Status%RESET%
echo %YELLOW%[0]%RESET% %BOLD%%WHITE%Exit%RESET%
echo.
echo %CYAN%========================================================================%RESET%
echo %BOLD%%MAGENTA%                            Select an Option%RESET%
echo %CYAN%========================================================================%RESET%
echo.
echo %YELLOW%[?]%RESET% %BOLD%%WHITE%Select an option [1/2/3/0]:%RESET%
choice /c 1230 /n >nul
if errorlevel 4 goto Exit_Script
if errorlevel 3 goto Menu
if errorlevel 2 goto Pick_Enable
if errorlevel 1 goto Pick_Disable
goto Menu

:: Enable Selected.
:Pick_Enable
if "!STATE!"=="NOT_FOUND" goto Not_Installed
if "!STATE!"=="ON" goto Already_Enabled
goto Enable_Vanguard

:: Disable Selected.
:Pick_Disable
if "!STATE!"=="NOT_FOUND" goto Not_Installed
if "!STATE!"=="OFF" goto Already_Disabled
goto Disable_Vanguard

:Not_Installed
echo.
echo %YELLOW%[*]%RESET% %BOLD%%RED%Riot Vanguard ^(vgc/vgk^) is not installed on this system.%RESET%
timeout /t 2 >nul
goto Menu

:Already_Enabled
echo.
echo %YELLOW%[*]%RESET% %BOLD%%WHITE%Riot Vanguard is already enabled.%RESET%
timeout /t 2 >nul
goto Menu

:Already_Disabled
echo.
echo %YELLOW%[*]%RESET% %BOLD%%WHITE%Riot Vanguard is already disabled.%RESET%
timeout /t 2 >nul
goto Menu

:: Disabling Riot Vanguard.
:Disable_Vanguard
cls
echo %CYAN%========================================================================%RESET%
echo %BOLD%%MAGENTA%                        Disabling Riot Vanguard%RESET%
echo %CYAN%========================================================================%RESET%
echo.

echo %YELLOW%[*]%RESET% %BOLD%%WHITE%Disabling Vanguard Tray ^(vgtray.exe^).%RESET%
tasklist /fi "imagename eq vgtray.exe" 2>nul | find /i "vgtray.exe" >nul
if !errorlevel! equ 0 (
    taskkill /f /im vgtray.exe >nul 2>&1
    echo     %GREEN%[+]%RESET% %WHITE%vgtray.exe terminated.%RESET%
) else (
    echo     %YELLOW%[-]%RESET% %WHITE%vgtray.exe is not running.%RESET%
)
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run" /v "Riot Vanguard" /t REG_BINARY /d 030000000000000000000000 /f >nul 2>&1
if !errorlevel! equ 0 (
    echo     %GREEN%[+]%RESET% %WHITE%Vanguard Tray startup disabled.%RESET%
) else (
    echo     %RED%[!]%RESET% %WHITE%Failed to disable Vanguard Tray startup.%RESET%
)
echo.

echo %YELLOW%[*]%RESET% %BOLD%%WHITE%Disabling Vanguard Service ^(vgc^).%RESET%
sc config vgc start= disabled >nul 2>&1
call :Stop_If_Running vgc
echo.

echo %YELLOW%[*]%RESET% %BOLD%%WHITE%Disabling Vanguard Driver ^(vgk^).%RESET%
sc config vgk start= disabled >nul 2>&1
call :Stop_If_Running vgk
echo.

echo %CYAN%========================================================================%RESET%
echo %BOLD%%GREEN%                 [Riot Vanguard] disabled successfully%RESET%
echo %CYAN%========================================================================%RESET%
timeout /t 2 >nul
goto Reboot_Prompt

:: Enabling Riot Vanguard.
:Enable_Vanguard
cls
echo %CYAN%========================================================================%RESET%
echo %BOLD%%MAGENTA%                         Enabling Riot Vanguard%RESET%
echo %CYAN%========================================================================%RESET%
echo.

echo %YELLOW%[*]%RESET% %BOLD%%WHITE%Enabling Vanguard Tray ^(vgtray.exe^) Startup.%RESET%
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run" /v "Riot Vanguard" /t REG_BINARY /d 020000000000000000000000 /f >nul 2>&1
if !errorlevel! equ 0 (
    echo     %GREEN%[+]%RESET% %WHITE%Vanguard Tray startup enabled.%RESET%
) else (
    echo     %RED%[!]%RESET% %WHITE%Failed to enable Vanguard Tray startup.%RESET%
)
echo.

echo %YELLOW%[*]%RESET% %BOLD%%WHITE%Restoring Vanguard Service ^(vgc^) to Manual ^(demand^).%RESET%
sc config vgc start= demand >nul 2>&1
if !errorlevel! equ 0 (
    echo     %GREEN%[+]%RESET% %WHITE%vgc configured successfully.%RESET%
) else (
    echo     %RED%[!]%RESET% %WHITE%Failed to configure vgc.%RESET%
)
echo.

echo %YELLOW%[*]%RESET% %BOLD%%WHITE%Restoring Vanguard Driver ^(vgk^) to Boot ^(system^).%RESET%
sc config vgk start= system >nul 2>&1
if !errorlevel! equ 0 (
    echo     %GREEN%[+]%RESET% %WHITE%vgk configured successfully.%RESET%
) else (
    echo     %RED%[!]%RESET% %WHITE%Failed to configure vgk.%RESET%
)
echo.

echo %CYAN%========================================================================%RESET%
echo %BOLD%%GREEN%                  [Riot Vanguard] enabled successfully%RESET%
echo %CYAN%========================================================================%RESET%
timeout /t 2 >nul
goto Reboot_Prompt

:: Reboot Prompt.
:Reboot_Prompt
echo.
echo %YELLOW%[*]%RESET% %BOLD%%WHITE%Reboot is required to apply the changes.%RESET%
echo.
echo %YELLOW%[?]%RESET% %BOLD%%WHITE%Restart now? [Y/N]%RESET%
choice /c YN /n >nul
if errorlevel 2 goto Menu
echo.
echo %YELLOW%[*]%RESET% %BOLD%%WHITE%Restarting now...%RESET%
shutdown /r /t 0
exit /b

:: Exit.
:Exit_Script
cls
exit /b

:: Detect Service Startup Type via Registry and Runtime State via sc.
:Check_Service
set "_START=NOT_FOUND"
set "_RUN=Stopped"
for /f "tokens=3" %%A in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services\%~1" /v "Start" 2^>nul ^| find "REG_DWORD"') do (
    set "_START=ENABLED"
    if /i "%%A"=="0x4" set "_START=DISABLED"
)
if not "!_START!"=="NOT_FOUND" (
    for /f "tokens=3 delims=: " %%H in ('sc query "%~1" 2^>nul ^| findstr /i "STATE"') do (
        if /i "%%H"=="RUNNING" set "_RUN=Running"
        if /i "%%H"=="STOP_PENDING" set "_RUN=Stopping"
        if /i "%%H"=="START_PENDING" set "_RUN=Starting"
    )
)
set "%~2=!_START!"
set "%~3=!_RUN!"
exit /b

:: Detect Vanguard Tray Startup State and Runtime State.
:Check_Tray
set "_TSTART=NOT_FOUND"
set "_TRUN=Stopped"
reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v "Riot Vanguard" >nul 2>&1
if !errorlevel! equ 0 (
    set "_TSTART=ENABLED"
    set "_TBIN="
    for /f "tokens=4" %%A in ('reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run" /v "Riot Vanguard" 2^>nul ^| find "REG_BINARY"') do (
        set "_TBIN=%%A"
    )
    if defined _TBIN (
        if /i "!_TBIN:~0,2!"=="03" set "_TSTART=DISABLED"
    )
)
tasklist /fi "imagename eq vgtray.exe" 2>nul | find /i "vgtray.exe" >nul
if !errorlevel! equ 0 set "_TRUN=Running"
set "%~1=!_TSTART!"
set "%~2=!_TRUN!"
exit /b

:: Stop a Service/Driver with net stop Only if Currently Running.
:Stop_If_Running
set "_SVC=%~1"
set "_STATE="
for /f "tokens=3 delims=: " %%H in ('sc query "%_SVC%" 2^>nul ^| findstr /i "STATE"') do (
    set "_STATE=%%H"
)
if /i "!_STATE!"=="RUNNING" (
    net stop "%_SVC%" >nul 2>&1
    if !errorlevel! equ 0 (
        echo     %GREEN%[+]%RESET% %WHITE%%_SVC% stopped successfully.%RESET%
    ) else (
        echo     %RED%[!]%RESET% %WHITE%Could not stop %_SVC% ^(reboot required^).%RESET%
    )
) else if defined _STATE (
    echo     %YELLOW%[-]%RESET% %WHITE%%_SVC% is not running ^(!_STATE!^).%RESET%
) else (
    echo     %RED%[!]%RESET% %WHITE%%_SVC% not found.%RESET%
)
exit /b
