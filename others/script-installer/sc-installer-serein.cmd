@echo off
setlocal
rem Serein latest nightly Windows x64 installer

set "REPO=ViceVerse-cz/Serein"
set "OUT=%USERPROFILE%\Downloads\serein-%RANDOM%.exe"

echo Fetching latest Serein release...

powershell -NoProfile -Command ^
  "$api='https://api.github.com/repos/%REPO%/releases?per_page=100';" ^
  "$headers=@{'User-Agent'='Serein-Batch-Installer';'Accept'='application/vnd.github+json'};" ^
  "$releases=Invoke-RestMethod -Uri $api -Headers $headers;" ^
  "$asset=$releases | ForEach-Object { $_.assets } | Where-Object { $_.name -match 'Windows-X64-Setup\.exe$' } | Select-Object -First 1;" ^
  "if (-not $asset) { Write-Error 'Installer not found'; exit 1 };" ^
  "Write-Host ('Found: ' + $asset.name);" ^
  "curl.exe -fL --retry 3 --limit-rate 8M --output '%OUT%' $asset.browser_download_url;" ^
  "if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }"

if errorlevel 1 (
  echo Download failed.
  del /f /q "%OUT%" 2>nul
  timeout /t 3 /nobreak >nul
  exit /b 1
)

if not exist "%OUT%" (
  echo Download failed.
  exit /b 1
)

echo Installing Serein silently...
"%OUT%" /S
set "RESULT=%ERRORLEVEL%"

timeout /t 3 /nobreak >nul
del /f /q "%OUT%"

echo Done.
exit /b %RESULT%