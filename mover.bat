@echo off
echo === MOVE TOMCAT (WINDOWS CMD) ===

REM Target directory dari argumen
if "%~1"=="" (
    echo ERROR: Target directory belum ditentukan
    echo Contoh:
    echo   mover.bat D:\
    echo   mover.bat C:\Servers
    exit /b 1
)

set FRAMEWORK_DIR=%cd%
set TARGET_DIR=%~1

echo Framework dir : %FRAMEWORK_DIR%
echo Target tomcat : %TARGET_DIR%
echo.

REM Validasi target
if not exist "%TARGET_DIR%" (
    echo ERROR: Target directory tidak ditemukan
    exit /b 1
)

REM Move tomcat-11
if exist tomcat-11 (
    echo Memindahkan tomcat-11
    move tomcat-11 "%TARGET_DIR%\tomcat-11"
) else (
    echo tomcat-11 tidak ditemukan
)

REM Move tomcat-9
if exist tomcat-9 (
    echo Memindahkan tomcat-9
    move tomcat-9 "%TARGET_DIR%\tomcat-9"
) else (
    echo tomcat-9 tidak ditemukan
)

echo.
echo SELESAI
dir "%TARGET_DIR%" | findstr tomcat
