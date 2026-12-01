@echo off
setlocal
rem Admin priv elevator
net session >nul 2>&1 || (powershell -c "Start-Process '%~f0' -Verb RunAs" & exit /b)
rem End of admin elevator

rem readme this is for Ant Renamer Qt installer because it doesn't have winget yet

set "REPO=morfredus/ant-renamer-qt"
set "OUT=%USERPROFILE%\Downloads\ant-renamer-qt-%RANDOM%.msi"

echo Fetching latest ant-renamer-qt release...

powershell -NoProfile -Command ^
  "$api='https://api.github.com/repos/%REPO%/releases/latest';" ^
  "$asset=(Invoke-RestMethod $api).assets | Where-Object { $_.name -match '^AntRenamerQt-\d+\.\d+\.\d+-win64-setup\.exe$' } | Select-Object -First 1;" ^
  "if (-not $asset) { Write-Error 'Installer not found'; exit 1 };" ^
  "curl.exe -L --limit-rate 8M --output '%OUT%' $asset.browser_download_url"

if not exist "%OUT%" (
  echo Download failed.
  timeout /t 3 /nobreak >nul
  exit
)

echo Installing Ant Renamer Qt silently...
"%OUT%" /VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-

timeout /t 3 /nobreak >nul

del "%OUT%"
echo Done.