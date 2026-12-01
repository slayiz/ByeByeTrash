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
echo  %C_CYN%Сканирую все 20 безопасных разделов системы, подождите 3-5 секунд...%C_RST%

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
echo   %C_WHT%ДОСТУПНО ДЛЯ БЕЗОПАСНОЙ ОЧИСТКИ ВСЕГО:%C_RST%  %C_GRN%!s21! ГБ%C_RST%
echo  %C_GRY%================================================================================%C_RST%
echo   %C_YEL%[СИСТЕМА И ОБНОВЛЕНИЯ]%C_RST%
echo   %C_CYN% 1.%C_WHT% Временные файлы пользователя (%%TEMP%%) %C_GRY%.....................%C_RST% [ %C_GRN%!s1! ГБ%C_RST% ]
echo   %C_CYN% 2.%C_WHT% Системные временные файлы (Windows\Temp) %C_GRY%..................%C_RST% [ %C_GRN%!s2! ГБ%C_RST% ]
echo   %C_CYN% 3.%C_WHT% Служебный кэш процессов SYSTEM (SystemTemp) %C_GRY%...............%C_RST% [ %C_GRN%!s3! ГБ%C_RST% ]
echo   %C_CYN% 4.%C_WHT% Скачанный кэш обновлений Windows %C_GRY%..........................%C_RST% [ %C_GRN%!s4! ГБ%C_RST% ]
echo   %C_CYN% 5.%C_WHT% Кэш оптимизации доставки Windows (Delivery Opt) %C_GRY%...........%C_RST% [ %C_GRN%!s5! ГБ%C_RST% ]
echo   %C_CYN% 6.%C_WHT% Системный веб-кэш Windows (INetCache) %C_GRY%.....................%C_RST% [ %C_GRN%!s6! ГБ%C_RST% ]
echo.
echo   %C_YEL%[БРАУЗЕРЫ — БЕЗ УДАЛЕНИЯ ПАРОЛЕЙ И ИСТОРИИ]%C_RST%
echo   %C_CYN% 7.%C_WHT% Кэш Google Chrome %C_GRY%.........................................%C_RST% [ %C_GRN%!s7! ГБ%C_RST% ]
echo   %C_CYN% 8.%C_WHT% Кэш Microsoft Edge %C_GRY%........................................%C_RST% [ %C_GRN%!s8! ГБ%C_RST% ]
echo   %C_CYN% 9.%C_WHT% Кэш Яндекс Браузера, Opera и Brave %C_GRY%........................%C_RST% [ %C_GRN%!s9! ГБ%C_RST% ]
echo   %C_CYN%10.%C_WHT% Кэш Mozilla Firefox %C_GRY%.......................................%C_RST% [ %C_GRN%!s10! ГБ%C_RST% ]
echo.
echo   %C_YEL%[ИГРЫ, ВИДЕОКАРТА И МЕССЕНДЖЕРЫ]%C_RST%
echo   %C_CYN%11.%C_WHT% Кэш шейдеров видеокарты NVIDIA (DXCache / GLCache) %C_GRY%........%C_RST% [ %C_GRN%!s11! ГБ%C_RST% ]
echo   %C_CYN%12.%C_WHT% Кэш шейдеров AMD и DirectX (D3DSCache) %C_GRY%....................%C_RST% [ %C_GRN%!s12! ГБ%C_RST% ]
echo   %C_CYN%13.%C_WHT% Веб-кэш лаунчеров Steam и Epic Games %C_GRY%......................%C_RST% [ %C_GRN%!s13! ГБ%C_RST% ]
echo   %C_CYN%14.%C_WHT% Временный медиа-кэш Discord %C_GRY%...............................%C_RST% [ %C_GRN%!s14! ГБ%C_RST% ]
echo.
echo   %C_YEL%[ОТЧЕТЫ, ЛОГИ И ПРОЧЕЕ]%C_RST%
echo   %C_CYN%15.%C_WHT% Архивы отчетов об ошибках Windows (WER) %C_GRY%...................%C_RST% [ %C_GRN%!s15! ГБ%C_RST% ]
echo   %C_CYN%16.%C_WHT% Старые дампы сбоев программ и синих экранов %C_GRY%...............%C_RST% [ %C_GRN%!s16! ГБ%C_RST% ]
echo   %C_CYN%17.%C_WHT% Логи установки компонентов (CBS и DISM) %C_GRY%...................%C_RST% [ %C_GRN%!s17! ГБ%C_RST% ]
echo   %C_CYN%18.%C_WHT% Кэш эскизов папок проводника (Thumbcache) %C_GRY%.................%C_RST% [ %C_GRN%!s18! ГБ%C_RST% ]
echo   %C_CYN%19.%C_WHT% Старые отчеты проверок Защитника Windows + DNS %C_GRY%............%C_RST% [ %C_GRN%!s19! ГБ%C_RST% ]
echo   %C_CYN%20.%C_WHT% Очистка Корзины на всех дисках %C_GRY%............................%C_RST% [ %C_GRN%!s20! ГБ%C_RST% ]
echo  %C_GRY%================================================================================%C_RST%
echo    %C_RED%A. ОЧИСТИТЬ ВСЕ 20 ПУНКТОВ (!s21! ГБ)%C_RST%    ^| %C_YEL%R. Обновить%C_RST%   ^| %C_CYN%0. Выход%C_RST%
echo  %C_GRY%================================================================================%C_RST%
set "choice="
set /p choice=" %C_YEL%Выберите номер пункта [1-20], A, R или 0:%C_RST% "

if not defined choice goto bad_input
for /f "delims=" %%c in ("!choice!") do set "choice=%%~c"
if not defined choice goto bad_input

if "!choice:~0,1!"=="0" if not "!choice!"=="0" set "choice=!choice:~1!"

if "!choice!"=="0" exit /b
if /i "!choice!"=="R" goto menu
if /i "!choice!"=="К" goto menu

set "valid=0"
if /i "!choice!"=="A" set "valid=A"
if /i "!choice!"=="А" set "valid=A"
for /L %%N in (1,1,20) do if "!choice!"=="%%N" set "valid=%%N"

if "!valid!"=="0" goto bad_input
goto confirm_screen
:bad_input
echo.
echo  %C_RED%[!] Ошибка: введите число от 1 до 20, букву A, R или 0.%C_RST%
timeout /t 2 >nul
goto menu

:confirm_screen
cls
echo.
echo  %C_RED%================================================================================%C_RST%
echo   %C_RED%ВНИМАНИЕ! ПОДТВЕРЖДЕНИЕ БЕЗВОЗВРАТНОГО УДАЛЕНИЯ ФАЙЛОВ%C_RST%
echo  %C_RED%================================================================================%C_RST%
echo.
if /i "!valid!"=="A" (
    echo   %C_WHT%Вы выбрали:%C_RST% %C_RED%ПОЛНУЮ ОЧИСТКУ ВСЕХ 20 РАЗДЕЛОВ [!s21! ГБ]%C_RST%
) else (
    call set "sel_size=%%s!valid!%%"
    echo   %C_WHT%Вы выбрали раздел:%C_RST% %C_CYN%Пункт #!valid! [!sel_size! ГБ]%C_RST%
)
echo.
echo   %C_YEL%Все временные файлы и кэш в выбранном разделе будут полностью удалены.%C_RST%
echo   %C_GRY%Личные файлы, сохранения игр, пароли и история браузеров НЕ затрагиваются.%C_RST%
echo.
echo   %C_WHT%Для подтверждения введите точное словосочетание:%C_RST% %C_GRN%%CONFIRM_TEXT%%C_RST%
echo   %C_GRY%(Для отмены введите что угодно другое или просто нажмите Enter)%C_RST%
echo.
set "user_confirm="
set /p user_confirm=" %C_CYN%Ввод >%C_RST% "

if not defined user_confirm (
    echo.
    echo  %C_YEL%[Отмена] Очистка отменена. Возвращаюсь в меню...%C_RST%
    timeout /t 2 >nul
    goto menu
)
for /f "delims=" %%c in ("!user_confirm!") do set "user_confirm=%%~c"

if not "!user_confirm!"=="%CONFIRM_TEXT%" (
    echo.
    echo  %C_YEL%[Отмена] Фраза не совпала. Очистка отменена, возвращаюсь в меню...%C_RST%
    timeout /t 2 >nul
    goto menu
)

cls
echo.
echo  %C_CYN%================================================================================%C_RST%
echo   %C_WHT%ВЫПОЛНЯЕТСЯ ОЧИСТКА... ПОЖАЛУЙСТА, НЕ ЗАКРЫВАЙТЕ ОКНО%C_RST%
echo  %C_CYN%================================================================================%C_RST%
echo.

if /i "!valid!"=="A" (
    for /L %%N in (1,1,20) do call :c%%N
) else (
    call :c!valid!
)

echo.
echo  %C_GRN%================================================================================%C_RST%
echo   %C_GRN%ГОТОВО! Очистка успешно завершена.%C_RST%
echo   %C_GRY%Примечание: 1-2%% файлов могут остаться, если они прямо сейчас заняты Windows.%C_RST%
echo  %C_GRN%================================================================================%C_RST%
echo.
pause
goto menu

:c1
echo  %C_YEL%[01/20]%C_RST% %C_WHT%Очистка временных файлов пользователя (%%TEMP%%)...%C_RST%
call :clean_dir "%temp%"
goto :eof

:c2
echo  %C_YEL%[02/20]%C_RST% %C_WHT%Очистка системного Temp (%SystemRoot%\Temp)...%C_RST%
call :clean_dir "%SystemRoot%\Temp"
goto :eof

:c3
echo  %C_YEL%[03/20]%C_RST% %C_WHT%Очистка системного кэша SystemTemp...%C_RST%
call :clean_dir "%SystemRoot%\SystemTemp"
goto :eof

:c4
echo  %C_YEL%[04/20]%C_RST% %C_WHT%Очистка кэша обновлений Windows (может занять до 30 сек)...%C_RST%
net stop wuauserv >nul 2>&1
call :clean_dir "%SystemRoot%\SoftwareDistribution\Download"
net start wuauserv >nul 2>&1
goto :eof

:c5
echo  %C_YEL%[05/20]%C_RST% %C_WHT%Очистка кэша оптимизации доставки (Delivery Optimization)...%C_RST%
net stop dosvc >nul 2>&1
call :clean_dir "%SystemRoot%\ServiceProfiles\NetworkService\AppData\Local\Microsoft\Windows\DeliveryOptimization\Cache"
net start dosvc >nul 2>&1
goto :eof

:c6
echo  %C_YEL%[06/20]%C_RST% %C_WHT%Очистка системного веб-кэша (INetCache)...%C_RST%
call :clean_dir "%LOCALAPPDATA%\Microsoft\Windows\INetCache"
goto :eof

:c7
echo  %C_YEL%[07/20]%C_RST% %C_WHT%Очистка кэша Google Chrome...%C_RST%
call :clean_dir "%LOCALAPPDATA%\Google\Chrome\User Data\Default\Cache\Cache_Data"
call :clean_dir "%LOCALAPPDATA%\Google\Chrome\User Data\Default\Code Cache"
goto :eof

:c8
echo  %C_YEL%[08/20]%C_RST% %C_WHT%Очистка кэша Microsoft Edge...%C_RST%
call :clean_dir "%LOCALAPPDATA%\Microsoft\Edge\User Data\Default\Cache\Cache_Data"
call :clean_dir "%LOCALAPPDATA%\Microsoft\Edge\User Data\Default\Code Cache"
goto :eof

:c9
echo  %C_YEL%[09/20]%C_RST% %C_WHT%Очистка кэша Яндекс Браузера, Opera и Brave...%C_RST%
call :clean_dir "%LOCALAPPDATA%\Yandex\YandexBrowser\User Data\Default\Cache\Cache_Data"
call :clean_dir "%LOCALAPPDATA%\BraveSoftware\Brave-Browser\User Data\Default\Cache\Cache_Data"
call :clean_dir "%LOCALAPPDATA%\Opera Software\Opera Stable\Cache\Cache_Data"
goto :eof

:c10
echo  %C_YEL%[10/20]%C_RST% %C_WHT%Очистка кэша Mozilla Firefox...%C_RST%
for /d %%D in ("%LOCALAPPDATA%\Mozilla\Firefox\Profiles\*") do call :clean_dir "%%D\cache2"
goto :eof

:c11
echo  %C_YEL%[11/20]%C_RST% %C_WHT%Очистка кэша шейдеров NVIDIA...%C_RST%
call :clean_dir "%LOCALAPPDATA%\NVIDIA\DXCache"
call :clean_dir "%LOCALAPPDATA%\NVIDIA\GLCache"
call :clean_dir "%LOCALAPPDATA%\NVIDIA Corporation\NV_Cache"
goto :eof

:c12
echo  %C_YEL%[12/20]%C_RST% %C_WHT%Очистка кэша шейдеров AMD и DirectX...%C_RST%
call :clean_dir "%LOCALAPPDATA%\AMD\DxCache"
call :clean_dir "%LOCALAPPDATA%\AMD\GLCache"
call :clean_dir "%LOCALAPPDATA%\D3DSCache"
goto :eof

:c13
echo  %C_YEL%[13/20]%C_RST% %C_WHT%Очистка веб-кэша лаунчеров Steam и Epic Games...%C_RST%
call :clean_dir "%LOCALAPPDATA%\Steam\htmlcache"
call :clean_dir "%ProgramFiles(x86)%\Steam\appcache\httpcache"
for /d %%D in ("%LOCALAPPDATA%\EpicGamesLauncher\Saved\webcache*") do call :clean_dir "%%D"
goto :eof

:c14
echo  %C_YEL%[14/20]%C_RST% %C_WHT%Очистка временного медиа-кэша Discord...%C_RST%
call :clean_dir "%APPDATA%\discord\Cache\Cache_Data"
call :clean_dir "%APPDATA%\discord\Code Cache"
call :clean_dir "%APPDATA%\discord\GPUCache"
goto :eof

:c15
echo  %C_YEL%[15/20]%C_RST% %C_WHT%Очистка отчетов об ошибках Windows (WER)...%C_RST%
call :clean_dir "%ProgramData%\Microsoft\Windows\WER\ReportArchive"
call :clean_dir "%ProgramData%\Microsoft\Windows\WER\ReportQueue"
call :clean_dir "%LOCALAPPDATA%\Microsoft\Windows\WER"
goto :eof

:c16
echo  %C_YEL%[16/20]%C_RST% %C_WHT%Очистка дампов сбоев (Minidump и CrashDumps)...%C_RST%
call :clean_dir "%SystemRoot%\Minidump"
call :clean_dir "%LOCALAPPDATA%\CrashDumps"
goto :eof

:c17
echo  %C_YEL%[17/20]%C_RST% %C_WHT%Очистка логов обновления компонентов (CBS и DISM)...%C_RST%
call :clean_dir "%SystemRoot%\Logs\CBS"
call :clean_dir "%SystemRoot%\Logs\DISM"
goto :eof

:c18
echo  %C_YEL%[18/20]%C_RST% %C_WHT%Очистка кэша эскизов папок (Thumbcache)...%C_RST%
del /f /s /q "%LOCALAPPDATA%\Microsoft\Windows\Explorer\thumbcache_*.db" >nul 2>&1
goto :eof

:c19
echo  %C_YEL%[19/20]%C_RST% %C_WHT%Очистка отчетов Защитника Windows и сброс кэша DNS...%C_RST%
call :clean_dir "%ProgramData%\Microsoft\Windows Defender\Scans\History\Results"
ipconfig /flushdns >nul 2>&1
goto :eof

:c20
echo  %C_YEL%[20/20]%C_RST% %C_WHT%Очистка Корзины на всех дисках...%C_RST%
powershell -NoProfile -Command "Clear-RecycleBin -Force -ErrorAction SilentlyContinue" >nul 2>&1
goto :eof

:clean_dir
if "%~1"=="" goto :eof
if exist "%~1" (
    del /f /s /q "%~1\*" >nul 2>&1
    for /d %%p in ("%~1\*") do rmdir /s /q "%%p" >nul 2>&1
)
goto :eof
