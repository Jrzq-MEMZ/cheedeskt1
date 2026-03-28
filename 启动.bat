@echo off
chcp 65001 >nul
echo ================================================
echo   Desktop Widget Launcher
echo ================================================
echo.

cd /d "%~dp0"

REM Check if executable exists
if not exist "DesktopWidgetQt.exe" (
    echo ERROR: DesktopWidgetQt.exe not found!
    echo Please make sure you are running this script from the correct directory.
    pause
    exit /b 1
)

REM Add QT path to PATH
set PATH=%~dp0;%~dp0\plugins;%~dp0\platforms;%PATH%

echo Starting Desktop Widget...
echo.
echo Tips:
echo - Right-click for settings menu
echo - Drag to move
echo - Drag bottom-right corner to resize
echo - Double-click to show settings
echo.

start "" "DesktopWidgetQt.exe"

echo If the program doesn't start, check if all DLL files are present.
echo.
pause
