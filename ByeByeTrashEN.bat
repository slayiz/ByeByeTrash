@echo off
chcp 65001 >nul
title Bye Bye Trash Utility
setlocal enabledelayedexpansion

net session >nul 2>&1
if %errorlevel% neq 0 (
    set "SCRIPT_PATH=%~f0"
    powershell -NoProfile -Command "Start-Process -FilePath $env:SCRIPT_PATH -Verb RunAs"
    exit /b
)

mode con: cols=88 lines=47

for /F "tokens=1,2 delims=#" %%a in ('"prompt #$H#$E# & echo on & for %%b in (1) do rem"') do set "ESC=%%b"

set "C_MAG=%ESC%[95m"
set "C_CYN=%ESC%[96m"
set "C_YEL=%ESC%[93m"
set "C_GRN=%ESC%[92m"
set "C_RED=%ESC%[91m"
set "C_WHT=%ESC%[97m"
set "C_GRY=%ESC%[90m"
set "C_RST=%ESC%[0m"

set "CONFIRM_TEXT=Bye Bye Trash"

:menu
cls
echo.
echo  %C_CYN%Scanning all 20 safe system sections, please wait 3-5 seconds...%C_RST%

set "ps_calc=%temp%\bbt_safe20.ps1"
(
echo function gs^($p^) {
echo     $s = 0
echo     foreach ^($i in $p^) {
echo         if ^(Test-Path $i^) {
echo             $x = ^(Get-ChildItem $i -Recurse -Force -File -ErrorAction SilentlyContinue ^| Measure-Object Length -Sum^).Sum
echo             if ^($x^) { $s += $x }
echo         }
echo     }
echo     return $s
echo }
echo $v = @^(^)
echo $v += gs @^($env:TEMP^)
echo $v += gs @^("$env:SystemRoot\Temp"^)
echo $v += gs @^("$env:SystemRoot\SystemTemp"^)
echo $v += gs @^("$env:SystemRoot\SoftwareDistribution\Download"^)
echo $v += gs @^("$env:SystemRoot\ServiceProfiles\NetworkService\AppData\Local\Microsoft\Windows\DeliveryOptimization\Cache"^)
echo $v += gs @^("$env:LOCALAPPDATA\Microsoft\Windows\INetCache"^)
echo $v += gs @^("$env:LOCALAPPDATA\Google\Chrome\User Data\Default\Cache\Cache_Data", "$env:LOCALAPPDATA\Google\Chrome\User Data\Default\Code Cache"^)
echo $v += gs @^("$env:LOCALAPPDATA\Microsoft\Edge\User Data\Default\Cache\Cache_Data", "$env:LOCALAPPDATA\Microsoft\Edge\User Data\Default\Code Cache"^)
echo $v += gs @^("$env:LOCALAPPDATA\Yandex\YandexBrowser\User Data\Default\Cache\Cache_Data", "$env:LOCALAPPDATA\BraveSoftware\Brave-Browser\User Data\Default\Cache\Cache_Data", "$env:LOCALAPPDATA\Opera Software\Opera Stable\Cache\Cache_Data"^)
echo $v += gs @^("$env:LOCALAPPDATA\Mozilla\Firefox\Profiles\*\cache2"^)
echo $v += gs @^("$env:LOCALAPPDATA\NVIDIA\DXCache", "$env:LOCALAPPDATA\NVIDIA\GLCache", "$env:LOCALAPPDATA\NVIDIA Corporation\NV_Cache"^)
echo $v += gs @^("$env:LOCALAPPDATA\AMD\DxCache", "$env:LOCALAPPDATA\AMD\GLCache", "$env:LOCALAPPDATA\D3DSCache"^)
echo $v += gs @^("$env:LOCALAPPDATA\Steam\htmlcache", "${env:ProgramFiles(x86)}\Steam\appcache\httpcache", "$env:LOCALAPPDATA\EpicGamesLauncher\Saved\webcache*"^)
echo $v += gs @^("$env:APPDATA\discord\Cache\Cache_Data", "$env:APPDATA\discord\Code Cache", "$env:APPDATA\discord\GPUCache"^)
echo $v += gs @^("$env:ProgramData\Microsoft\Windows\WER\ReportArchive", "$env:ProgramData\Microsoft\Windows\WER\ReportQueue", "$env:LOCALAPPDATA\Microsoft\Windows\WER"^)
echo $v += gs @^("$env:SystemRoot\Minidump", "$env:LOCALAPPDATA\CrashDumps"^)
echo $v += gs @^("$env:SystemRoot\Logs\CBS", "$env:SystemRoot\Logs\DISM"^)
echo $v += gs @^("$env:LOCALAPPDATA\Microsoft\Windows\Explorer\thumbcache_*.db"^)
echo $v += gs @^("$env:ProgramData\Microsoft\Windows Defender\Scans\History\Results"^)
echo $rb = 0
echo try { $b = ^(New-Object -ComObject Shell.Application^).NameSpace^(10^); foreach ^($it in $b.Items^(^)^) { $rb += $it.Size } } catch {}
echo $v += $rb
echo $tot = 0; foreach ^($n in $v^) { $tot += $n }
echo $out = ^($v ^| ForEach-Object { '{0:N2}' -f ^($_ / 1GB^) }^) -join '^|'
echo Write-Output ^($out + '^|' + ^('{0:N2}' -f ^($tot / 1GB^)^)^)
) > "%ps_calc%"

for /f "usebackq delims=" %%L in (`powershell -NoProfile -ExecutionPolicy Bypass -File "%ps_calc%"`) do set "raw=%%L"
del /f /q "%ps_calc%" >nul 2>&1

set idx=1
for %%I in ("%raw:|=" "%") do (
    set "s!idx!=%%~I"
    set /a idx+=1
)

cls
echo.
echo %C_MAG%  ____  __   __ _____    ____  __   __ _____    %C_CYN%_____ ____      _    ____  _   _ %C_RST%
echo %C_MAG% ^| __ ) \ \ / /^| ____^|  ^| __ ) \ \ / /^| ____^|  %C_CYN%^|_   _^|  _ \    / \  / ___^|^| ^| ^| ^|%C_RST%
echo %C_MAG% ^|  _ \  \ V / ^|  _^|    ^|  _ \  \ V / ^|  _^|      %C_CYN%^| ^| ^| ^|_) ^|  / _ \ \___ \^| ^|_^| ^|%C_RST%
echo %C_MAG% ^| ^|_) ^|  ^| ^|  ^| ^|___   ^| ^|_) ^|  ^| ^|  ^| ^|___     %C_CYN%^| ^| ^|  _ ^<  / ___ \ ___) ^|  _  ^|%C_RST%
echo %C_MAG% ^|____/   ^|_^|  ^|_____^|  ^|____/   ^|_^|  ^|_____^|    %C_CYN%^|_^| ^|_^| \_\/_/   \_\____/^|_^| ^|_^|%C_RST%
echo.
echo  %C_GRY%================================================================================%C_RST%
echo   %C_WHT%TOTAL SPACE AVAILABLE FOR SAFE CLEANUP:%C_RST%  %C_GRN%!s21! GB%C_RST%
echo  %C_GRY%================================================================================%C_RST%
echo   %C_YEL%[SYSTEM AND UPDATES]%C_RST%
echo   %C_CYN% 1.%C_WHT% User Temporary Files (%%TEMP%%) %C_GRY%..............................%C_RST% [ %C_GRN%!s1! GB%C_RST% ]
echo   %C_CYN% 2.%C_WHT% System Temporary Files (Windows\Temp) %C_GRY%.....................%C_RST% [ %C_GRN%!s2! GB%C_RST% ]
echo   %C_CYN% 3.%C_WHT% SYSTEM Process Service Cache (SystemTemp) %C_GRY%.................%C_RST% [ %C_GRN%!s3! GB%C_RST% ]
echo   %C_CYN% 4.%C_WHT% Downloaded Windows Update Cache %C_GRY%...........................%C_RST% [ %C_GRN%!s4! GB%C_RST% ]
echo   %C_CYN% 5.%C_WHT% Windows Delivery Optimization Cache %C_GRY%.......................%C_RST% [ %C_GRN%!s5! GB%C_RST% ]
echo   %C_CYN% 6.%C_WHT% Windows System Web Cache (INetCache) %C_GRY%......................%C_RST% [ %C_GRN%!s6! GB%C_RST% ]
echo.
echo   %C_YEL%[BROWSERS — PASSWORDS AND HISTORY ARE NOT DELETED]%C_RST%
echo   %C_CYN% 7.%C_WHT% Google Chrome Cache %C_GRY%.......................................%C_RST% [ %C_GRN%!s7! GB%C_RST% ]
echo   %C_CYN% 8.%C_WHT% Microsoft Edge Cache %C_GRY%......................................%C_RST% [ %C_GRN%!s8! GB%C_RST% ]
echo   %C_CYN% 9.%C_WHT% Yandex Browser, Opera and Brave Cache %C_GRY%.....................%C_RST% [ %C_GRN%!s9! GB%C_RST% ]
echo   %C_CYN%10.%C_WHT% Mozilla Firefox Cache %C_GRY%.....................................%C_RST% [ %C_GRN%!s10! GB%C_RST% ]
echo.
echo   %C_YEL%[GAMES, GPU AND MESSENGERS]%C_RST%
echo   %C_CYN%11.%C_WHT% NVIDIA GPU Shader Cache (DXCache / GLCache) %C_GRY%...............%C_RST% [ %C_GRN%!s11! GB%C_RST% ]
echo   %C_CYN%12.%C_WHT% AMD and DirectX Shader Cache (D3DSCache) %C_GRY%..................%C_RST% [ %C_GRN%!s12! GB%C_RST% ]
echo   %C_CYN%13.%C_WHT% Steam and Epic Games Launchers Web Cache %C_GRY%..................%C_RST% [ %C_GRN%!s13! GB%C_RST% ]
echo   %C_CYN%14.%C_WHT% Discord Temporary Media Cache %C_GRY%.............................%C_RST% [ %C_GRN%!s14! GB%C_RST% ]
echo.
echo   %C_YEL%[REPORTS, LOGS AND OTHER]%C_RST%
echo   %C_CYN%15.%C_WHT% Windows Error Reporting Archives (WER) %C_GRY%....................%C_RST% [ %C_GRN%!s15! GB%C_RST% ]
echo   %C_CYN%16.%C_WHT% Old Application Crash and BSOD Dumps %C_GRY%......................%C_RST% [ %C_GRN%!s16! GB%C_RST% ]
echo   %C_CYN%17.%C_WHT% Component Servicing Logs (CBS and DISM) %C_GRY%...................%C_RST% [ %C_GRN%!s17! GB%C_RST% ]
echo   %C_CYN%18.%C_WHT% Explorer Folder Thumbnail Cache (Thumbcache) %C_GRY%..............%C_RST% [ %C_GRN%!s18! GB%C_RST% ]
echo   %C_CYN%19.%C_WHT% Old Windows Defender Scan Reports + DNS %C_GRY%....................%C_RST% [ %C_GRN%!s19! GB%C_RST% ]
echo   %C_CYN%20.%C_WHT% Empty Recycle Bin on All Drives %C_GRY%............................%C_RST% [ %C_GRN%!s20! GB%C_RST% ]
echo  %C_GRY%================================================================================%C_RST%
echo    %C_RED%A. CLEAN ALL 20 SECTIONS (!s21! GB)%C_RST%       ^| %C_YEL%R. Refresh%C_RST%   ^| %C_CYN%0. Exit%C_RST%
echo  %C_GRY%================================================================================%C_RST%
set "choice="
set /p choice=" %C_YEL%Select an option [1-20], A, R or 0:%C_RST% "

if not defined choice goto bad_input
for /f "delims=" %%c in ("!choice!") do set "choice=%%~c"
if not defined choice goto bad_input

if "!choice:~0,1!"=="0" if not "!choice!"=="0" set "choice=!choice:~1!"

if "!choice!"=="0" exit /b
if /i "!choice!"=="R" goto menu

set "valid=0"
if /i "!choice!"=="A" set "valid=A"
for /L %%N in (1,1,20) do if "!choice!"=="%%N" set "valid=%%N"

if "!valid!"=="0" goto bad_input
goto confirm_screen
:bad_input
echo.
echo  %C_RED%[!] Error: please enter a number from 1 to 20, or the letter A, R, or 0.%C_RST%
timeout /t 2 >nul
goto menu

:confirm_screen
cls
echo.
echo  %C_RED%================================================================================%C_RST%
echo   %C_RED%WARNING! CONFIRM PERMANENT FILE DELETION%C_RST%
echo  %C_RED%================================================================================%C_RST%
echo.
if /i "!valid!"=="A" (
    echo   %C_WHT%You selected:%C_RST% %C_RED%FULL CLEANUP OF ALL 20 SECTIONS [!s21! GB]%C_RST%
) else (
    call set "sel_size=%%s!valid!%%"
    echo   %C_WHT%You selected section:%C_RST% %C_CYN%Option #!valid! [!sel_size! GB]%C_RST%
)
echo.
echo   %C_YEL%All temporary files and cache in the selected section will be permanently deleted.%C_RST%
echo   %C_GRY%(Personal files, game saves, passwords, and browser history are NOT affected)%C_RST%
echo.
echo   %C_WHT%To confirm, enter the exact phrase:%C_RST% %C_GRN%%CONFIRM_TEXT%%C_RST%
echo   %C_GRY%(To cancel, enter anything else or simply press Enter)%C_RST%
echo.
set "user_confirm="
set /p user_confirm=" %C_CYN%Input >%C_RST% "

if not defined user_confirm (
    echo.
    echo  %C_YEL%[Cancelled] Cleanup cancelled. Returning to menu...%C_RST%
    timeout /t 2 >nul
    goto menu
)
for /f "delims=" %%c in ("!user_confirm!") do set "user_confirm=%%~c"

if not "!user_confirm!"=="%CONFIRM_TEXT%" (
    echo.
    echo  %C_YEL%[Cancelled] Phrase did not match. Cleanup cancelled, returning to menu...%C_RST%
    timeout /t 2 >nul
    goto menu
)

cls
echo.
echo  %C_CYN%================================================================================%C_RST%
echo   %C_WHT%CLEANUP IN PROGRESS... PLEASE DO NOT CLOSE THIS WINDOW%C_RST%
echo  %C_CYN%================================================================================%C_RST%
echo.

if /i "!valid!"=="A" (
    for /L %%N in (1,1,20) do call :c%%N
) else (
    call :c!valid!
)

echo.
echo  %C_GRN%================================================================================%C_RST%
echo   %C_GRN%DONE! Cleanup completed successfully.%C_RST%
echo   %C_GRY%Note: 1-2%% of files may remain if they are currently in use by Windows.%C_RST%
echo  %C_GRN%================================================================================%C_RST%
echo.
pause
goto menu

:c1
echo  %C_YEL%[01/20]%C_RST% %C_WHT%Cleaning user temporary files (%%TEMP%%)...%C_RST%
call :clean_dir "%temp%"
goto :eof

:c2
echo  %C_YEL%[02/20]%C_RST% %C_WHT%Cleaning system Temp (%SystemRoot%\Temp)...%C_RST%
call :clean_dir "%SystemRoot%\Temp"
goto :eof

:c3
echo  %C_YEL%[03/20]%C_RST% %C_WHT%Cleaning system service cache (SystemTemp)...%C_RST%
call :clean_dir "%SystemRoot%\SystemTemp"
goto :eof

:c4
echo  %C_YEL%[04/20]%C_RST% %C_WHT%Cleaning Windows Update cache (may take up to 30 sec)...%C_RST%
net stop wuauserv >nul 2>&1
call :clean_dir "%SystemRoot%\SoftwareDistribution\Download"
net start wuauserv >nul 2>&1
goto :eof

:c5
echo  %C_YEL%[05/20]%C_RST% %C_WHT%Cleaning Delivery Optimization cache...%C_RST%
net stop dosvc >nul 2>&1
call :clean_dir "%SystemRoot%\ServiceProfiles\NetworkService\AppData\Local\Microsoft\Windows\DeliveryOptimization\Cache"
net start dosvc >nul 2>&1
goto :eof

:c6
echo  %C_YEL%[06/20]%C_RST% %C_WHT%Cleaning system web cache (INetCache)...%C_RST%
call :clean_dir "%LOCALAPPDATA%\Microsoft\Windows\INetCache"
goto :eof

:c7
echo  %C_YEL%[07/20]%C_RST% %C_WHT%Cleaning Google Chrome cache...%C_RST%
call :clean_dir "%LOCALAPPDATA%\Google\Chrome\User Data\Default\Cache\Cache_Data"
call :clean_dir "%LOCALAPPDATA%\Google\Chrome\User Data\Default\Code Cache"
goto :eof

:c8
echo  %C_YEL%[08/20]%C_RST% %C_WHT%Cleaning Microsoft Edge cache...%C_RST%
call :clean_dir "%LOCALAPPDATA%\Microsoft\Edge\User Data\Default\Cache\Cache_Data"
call :clean_dir "%LOCALAPPDATA%\Microsoft\Edge\User Data\Default\Code Cache"
goto :eof

:c9
echo  %C_YEL%[09/20]%C_RST% %C_WHT%Cleaning Yandex Browser, Opera and Brave cache...%C_RST%
call :clean_dir "%LOCALAPPDATA%\Yandex\YandexBrowser\User Data\Default\Cache\Cache_Data"
call :clean_dir "%LOCALAPPDATA%\BraveSoftware\Brave-Browser\User Data\Default\Cache\Cache_Data"
call :clean_dir "%LOCALAPPDATA%\Opera Software\Opera Stable\Cache\Cache_Data"
goto :eof

:c10
echo  %C_YEL%[10/20]%C_RST% %C_WHT%Cleaning Mozilla Firefox cache...%C_RST%
for /d %%D in ("%LOCALAPPDATA%\Mozilla\Firefox\Profiles\*") do call :clean_dir "%%D\cache2"
goto :eof

:c11
echo  %C_YEL%[11/20]%C_RST% %C_WHT%Cleaning NVIDIA shader cache...%C_RST%
call :clean_dir "%LOCALAPPDATA%\NVIDIA\DXCache"
call :clean_dir "%LOCALAPPDATA%\NVIDIA\GLCache"
call :clean_dir "%LOCALAPPDATA%\NVIDIA Corporation\NV_Cache"
goto :eof

:c12
echo  %C_YEL%[12/20]%C_RST% %C_WHT%Cleaning AMD and DirectX shader cache...%C_RST%
call :clean_dir "%LOCALAPPDATA%\AMD\DxCache"
call :clean_dir "%LOCALAPPDATA%\AMD\GLCache"
call :clean_dir "%LOCALAPPDATA%\D3DSCache"
goto :eof

:c13
echo  %C_YEL%[13/20]%C_RST% %C_WHT%Cleaning Steam and Epic Games launchers web cache...%C_RST%
call :clean_dir "%LOCALAPPDATA%\Steam\htmlcache"
call :clean_dir "%ProgramFiles(x86)%\Steam\appcache\httpcache"
for /d %%D in ("%LOCALAPPDATA%\EpicGamesLauncher\Saved\webcache*") do call :clean_dir "%%D"
goto :eof

:c14
echo  %C_YEL%[14/20]%C_RST% %C_WHT%Cleaning Discord temporary media cache...%C_RST%
call :clean_dir "%APPDATA%\discord\Cache\Cache_Data"
call :clean_dir "%APPDATA%\discord\Code Cache"
call :clean_dir "%APPDATA%\discord\GPUCache"
goto :eof

:c15
echo  %C_YEL%[15/20]%C_RST% %C_WHT%Cleaning Windows Error Reporting archives (WER)...%C_RST%
call :clean_dir "%ProgramData%\Microsoft\Windows\WER\ReportArchive"
call :clean_dir "%ProgramData%\Microsoft\Windows\WER\ReportQueue"
call :clean_dir "%LOCALAPPDATA%\Microsoft\Windows\WER"
goto :eof

:c16
echo  %C_YEL%[16/20]%C_RST% %C_WHT%Cleaning crash dumps (Minidump and CrashDumps)...%C_RST%
call :clean_dir "%SystemRoot%\Minidump"
call :clean_dir "%LOCALAPPDATA%\CrashDumps"
goto :eof

:c17
echo  %C_YEL%[17/20]%C_RST% %C_WHT%Cleaning component servicing logs (CBS and DISM)...%C_RST%
call :clean_dir "%SystemRoot%\Logs\CBS"
call :clean_dir "%SystemRoot%\Logs\DISM"
goto :eof

:c18
echo  %C_YEL%[18/20]%C_RST% %C_WHT%Cleaning folder thumbnail cache (Thumbcache)...%C_RST%
del /f /s /q "%LOCALAPPDATA%\Microsoft\Windows\Explorer\thumbcache_*.db" >nul 2>&1
goto :eof

:c19
echo  %C_YEL%[19/20]%C_RST% %C_WHT%Cleaning Windows Defender scan reports and flushing DNS cache...%C_RST%
call :clean_dir "%ProgramData%\Microsoft\Windows Defender\Scans\History\Results"
ipconfig /flushdns >nul 2>&1
goto :eof

:c20
echo  %C_YEL%[20/20]%C_RST% %C_WHT%Emptying Recycle Bin on all drives...%C_RST%
powershell -NoProfile -Command "Clear-RecycleBin -Force -ErrorAction SilentlyContinue" >nul 2>&1
goto :eof

:clean_dir
if "%~1"=="" goto :eof
if exist "%~1" (
    del /f /s /q "%~1\*" >nul 2>&1
    for /d %%p in ("%~1\*") do rmdir /s /q "%%p" >nul 2>&1
)
goto :eof
