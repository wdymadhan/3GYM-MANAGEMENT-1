@echo off
rem ============================================================
rem  Peluncur aplikasi 3D Gym (Kasir + Absensi)
rem  - Bila update-url.txt berisi alamat, versi terbaru index.html
rem    diunduh otomatis (butuh internet). Tanpa internet: pakai versi lama.
rem  - Data disimpan di: %LocalAppData%\3DGym-App
rem ============================================================
setlocal
set "APPDIR=%~dp0"
set "URL=file:///%APPDIR:\=/%index.html"
set "UPD="
if exist "%APPDIR%update-url.txt" set /p UPD=<"%APPDIR%update-url.txt"
if not defined UPD goto launch
if exist "%APPDIR%index.new" del "%APPDIR%index.new"
curl.exe -fsSL --max-time 20 -o "%APPDIR%index.new" "%UPD%" >nul 2>&1
if not exist "%APPDIR%index.new" goto launch
for %%F in ("%APPDIR%index.new") do if %%~zF GTR 500000 move /Y "%APPDIR%index.new" "%APPDIR%index.html" >nul
if exist "%APPDIR%index.new" del "%APPDIR%index.new"
:launch
set "BR="
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" set "BR=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not defined BR if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" set "BR=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not defined BR if exist "%LocalAppData%\Google\Chrome\Application\chrome.exe" set "BR=%LocalAppData%\Google\Chrome\Application\chrome.exe"
if not defined BR if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" set "BR=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not defined BR if exist "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" set "BR=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if not defined BR (
  echo Google Chrome atau Microsoft Edge tidak ditemukan di PC ini.
  echo Silakan pasang Google Chrome terlebih dahulu, lalu jalankan lagi.
  pause
  exit /b 1
)
rem --kiosk-printing : struk langsung tercetak ke printer default tanpa dialog.
start "" "%BR%" --app="%URL%" --user-data-dir="%LocalAppData%\3DGym-App" --kiosk-printing --start-maximized --no-first-run --no-default-browser-check
endlocal
