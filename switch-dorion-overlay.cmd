@echo off

rem README
rem For dorion overlay

Title "Dorion Overaly switch"
echo Press [1] to turn on overlay
echo Press [2] to turn off overlay
echo Press [3] to exit
choice /c:123 /D:3 /T:5
if %errorlevel% == 3 goto end
if %errorlevel% == 2 goto turnoff
if %errorlevel% == 1 goto turnon

:turnoff
rem disable that thing
taskkill /IM "orbolay-x86_64-pc-windows-msvc.exe"
rem pause
goto end

:turnon
rem enable that thing
start "" "C:\Users\Ahmadsyar\local-software\orbolay-x86_64-pc-windows-msvc.exe"
rem pause
goto end
:end
exit