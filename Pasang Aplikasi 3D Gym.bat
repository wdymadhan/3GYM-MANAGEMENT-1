@echo off
rem ============================================================
rem  INSTALLER 3D Gym - klik dua kali file ini (sekali saja)
rem  1) Menyalin aplikasi ke C:\3DGym
rem  2) Membuat ikon "3D Gym Kasir" di Desktop
rem ============================================================
setlocal
set "SRC=%~dp0"
set "DST=C:\3DGym"
echo.
echo  === PEMASANGAN 3D GYM ===
echo.
if /I not "%SRC%"=="%DST%\" (
  echo  Menyalin file ke %DST% ...
  if not exist "%DST%" mkdir "%DST%"
  copy /Y "%SRC%index.html" "%DST%\" >nul
  copy /Y "%SRC%logo-3dgym.ico" "%DST%\" >nul
  copy /Y "%SRC%Buka 3D Gym.bat" "%DST%\" >nul
  if not exist "%DST%\update-url.txt" copy /Y "%SRC%update-url.txt" "%DST%\" >nul
  copy /Y "%SRC%Pasang Aplikasi 3D Gym.bat" "%DST%\" >nul
)
echo  Membuat ikon di Desktop ...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$w=New-Object -ComObject WScript.Shell; $s=$w.CreateShortcut([Environment]::GetFolderPath('Desktop')+'\3D Gym Kasir.lnk'); $s.TargetPath='C:\3DGym\Buka 3D Gym.bat'; $s.WorkingDirectory='C:\3DGym'; $s.IconLocation='C:\3DGym\logo-3dgym.ico'; $s.WindowStyle=7; $s.Description='3D Gym - Kasir dan Absensi'; $s.Save()"
echo.
echo  SELESAI. Gunakan ikon "3D Gym Kasir" di Desktop untuk membuka aplikasi.
echo  Login awal  - username: 3dgym-management   password: admin123
echo  (segera ganti password di menu Pengaturan)
echo.
choice /C YN /M "Buka aplikasi sekarang"
if errorlevel 2 goto end
start "" "C:\3DGym\Buka 3D Gym.bat"
:end
endlocal
