@echo off
@chcp 65001 >nul 2>nul

REM DiskCleaner launcher. Works both in the portable bundle folder
REM (DiskCleaner.exe beside this script) and in the repo dist folder
REM (bundle in .\DiskCleaner\). Everything ships in the same folder.

set "APP_DIR=%~dp0"
if not exist "%APP_DIR%DiskCleaner.exe" (
    if exist "%~dp0DiskCleaner\DiskCleaner.exe" (
        set "APP_DIR=%~dp0DiskCleaner\"
    ) else (
        echo.
        echo   [ERROR] DiskCleaner.exe not found.
        echo   Expected beside this script or in .\DiskCleaner\
        echo   Please build the portable bundle first: dist\build_portable.bat
        echo.
        pause
        exit /b 1
    )
)

echo.
echo   ============================================
echo     DiskCleaner - Portable Edition
echo   ============================================
echo.

REM ── Start Everything (safe to call even if already running) ──
set "EVERYTHING=%APP_DIR%Everything\Everything.exe"
if exist "%EVERYTHING%" (
    echo   Starting Everything for fast scanning...
    start "" /MIN "%EVERYTHING%" -startup
    echo.
) else (
    echo   [WARN] Everything\Everything.exe not found beside DiskCleaner.
    echo   DiskCleaner will report this and ask you to fix it.
    echo.
)

echo   Starting DiskCleaner...
start "" "%APP_DIR%DiskCleaner.exe"
