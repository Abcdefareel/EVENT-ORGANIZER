@echo off
echo === RESTRUCTURE FRAMEWORK (WINDOWS CMD) ===

set FRAMEWORK_DIR=%cd%
for %%I in ("%FRAMEWORK_DIR%") do set PARENT_DIR=%%~dpI

echo Framework dir : %FRAMEWORK_DIR%
echo Parent dir    : %PARENT_DIR%
echo.

REM 1. Keluarkan isi my-project
if exist my-project (
    echo Memindahkan isi my-project
    xcopy my-project\* . /E /H /C /I /Y
    rmdir /S /Q my-project
) else (
    echo my-project tidak ditemukan
)

REM 2. Pindahkan tomcat ke parent
if exist tomcat-11 (
    echo Memindahkan tomcat-11
    move tomcat-11 "%PARENT_DIR%tomcat-11"
) else (
    echo tomcat-11 tidak ditemukan
)

if exist tomcat-9 (
    echo Memindahkan tomcat-9
    move tomcat-9 "%PARENT_DIR%tomcat-9"
) else (
    echo tomcat-9 tidak ditemukan
)

echo.
echo SELESAI
dir "%PARENT_DIR%" | findstr tomcat
