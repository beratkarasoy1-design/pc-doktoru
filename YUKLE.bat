@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
set DEPO=beratkarasoy1-design/pc-doktoru
if "%DEPO%"=="" set /p DEPO=GitHub depo (kullanici/repo): 
if "%DEPO%"=="" (echo [HATA] Depo adi gerekli. & pause & exit /b 1)

rem --- git bul: PATH, Program Files veya Freebuff ic git ---
set "GIT="
for %%P in (git.exe) do if not "%%~$PATH:P"=="" set "GIT=%%~$PATH:P"
if not defined GIT if exist "%ProgramFiles%\Git\cmd\git.exe" set "GIT=%ProgramFiles%\Git\cmd\git.exe"
if not defined GIT if exist "%ProgramFiles(x86)%\Git\cmd\git.exe" set "GIT=%ProgramFiles(x86)%\Git\cmd\git.exe"
if not defined GIT if exist "%LOCALAPPDATA%\Programs\Git\cmd\git.exe" set "GIT=%LOCALAPPDATA%\Programs\Git\cmd\git.exe"
if not defined GIT if exist "%LOCALAPPDATA%\Programs\@codebufffreebuff-desktop\resources\git\cmd\git.exe" set "GIT=%LOCALAPPDATA%\Programs\@codebufffreebuff-desktop\resources\git\cmd\git.exe"
if "%~1"=="--kontrol" (echo git: %GIT% & pause & exit /b 0)
if not defined GIT (
  echo [HATA] Git bulunamadi. https://git-scm.com/download/win adresinden kur,
  echo ya da bu dosyayi Freebuff Desktop acikken calistir.
  pause & exit /b 1
)
echo git: %GIT%

if not exist .git (
  "%GIT%" init -b main || exit /b 1
)
"%GIT%" add -A || exit /b 1
"%GIT%" commit -m "PC Doktoru 1.6.1" || echo (degisiklik yok, devam)
"%GIT%" remote remove origin >nul 2>&1
"%GIT%" remote add origin https://github.com/%DEPO%.git || exit /b 1
echo.
echo Depoya yukleniyor... Tarayicida GitHub girisi istenebilir.
"%GIT%" push -u origin main
if errorlevel 1 (
  echo.
  echo [HATA] Yukleme basarisiz. GitHub'da depoyu olusturdun mu?
  echo https://github.com/new - ad: pc-doktoru, Public, README EKLEME.
  pause & exit /b 1
)
echo.
echo KOD YUKLENDI. Simdi surum yayinla (Release):
echo   https://github.com/%DEPO%/releases/new?tag=v1.6.1
start "" "https://github.com/%DEPO%/releases/new?tag=v1.6.1"
pause
