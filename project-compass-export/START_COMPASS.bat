@echo off
:: =============================================================================
:: Project Compass — Root Launcher (Windows)
:: Drop this at the ROOT of the drive. Double-click to boot.
:: =============================================================================
SETLOCAL EnableExtensions

SET "DRIVE=%~dp0"
SET "COMPASS=%~dp0compass"

IF NOT EXIST "%COMPASS%\00_BOOT_SYSTEM\start-windows.bat" (
    echo.
    echo [ERROR] Cannot find compass\ folder on this drive.
    echo         Expected: %COMPASS%\00_BOOT_SYSTEM\start-windows.bat
    echo.
    echo  Make sure the compass\ folder is in the same location as this file.
    echo.
    pause
    EXIT /B 1
)

call "%COMPASS%\00_BOOT_SYSTEM\start-windows.bat"
ENDLOCAL
