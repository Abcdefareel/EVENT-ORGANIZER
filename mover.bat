@echo off
echo === SETUP JAVA FRAMEWORK STRUCTURE (WINDOWS CMD) ===

set FRAMEWORK_DIR=D:\JAVA-FRAMEWORK

if not exist %FRAMEWORK_DIR% (
    echo ERROR: JAVA-FRAMEWORK tidak ditemukan
    exit /b 1
)

cd /d %FRAMEWORK_DIR%

if exist tomcat-11 move tomcat-11 D:\tomcat-11
if exist tomcat-9  move tomcat-9  D:\tomcat-9

echo.
echo DONE!
echo Struktur akhir di D:
dir D:\ | findstr tomcat
