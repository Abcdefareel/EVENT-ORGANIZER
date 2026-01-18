@echo off
setlocal EnableDelayedExpansion

:: ====================================================
:: 1. ANSI COLOR ENGINE
:: ====================================================
for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"

set "cR=%ESC%[91m"
set "cG=%ESC%[92m"
set "cY=%ESC%[93m"
set "cB=%ESC%[94m"
set "cC=%ESC%[96m"
set "cW=%ESC%[97m"
set "cX=%ESC%[0m"

set "bERR=%ESC%[41m%cW% ERROR %cX%%cR%"
set "bOK=%ESC%[42m%cW%  OK   %cX%%cG%"
set "bINF=%ESC%[44m%cW% INFO  %cX%%cC%"
set "bWRN=%ESC%[43m%ESC%[30m WARN  %cX%%cY%"

:: ====================================================
:: 2. PROJECT CONFIG
:: ====================================================
set "APP_DIR=src"
set "OUTPUT_DIR=WEB-INF\classes"
set "LIB_DIR=WEB-INF\lib"
set "WAR_NAME=app.war"

:: === TOMCAT 11 STANDALONE (RELATIVE PATH) ===
set "ROOT_DIR=%~dp0"
set "TOMCAT_HOME=%ROOT_DIR%..\tomcat-11"

set "CATALINA_HOME=%TOMCAT_HOME%"
set "CATALINA_BASE=%TOMCAT_HOME%"
set "TOMCAT_WEBAPPS=%CATALINA_HOME%\webapps"
set "TOMCAT_START=%CATALINA_HOME%\bin\startup.bat"
set "TOMCAT_STOP=%CATALINA_HOME%\bin\shutdown.bat"

:: ====================================================
:: 3. SYSTEM CHECK
:: ====================================================
cls
where javac >nul 2>&1 || (
    echo %bERR% JDK tidak terdeteksi!
    pause
    exit
)

if not exist "%TOMCAT_START%" (
    echo %bERR% Tomcat 11 tidak ditemukan!
    echo        Path: %TOMCAT_HOME%
    pause
    exit
)

:: ====================================================
:: 4. MENU
:: ====================================================
:menu
cls
echo.
echo  %cB%======================================================%cX%
echo  %cW%           J A V A R K   B U I L D E R              %cX%
echo  %cB%======================================================%cX%
echo.
echo  %cW%[1]%cX% %cG%WEB MODE%cX% : Compile + WAR + Deploy + Run
echo  %cW%[2]%cX% %cY%CLI MODE%cX% : Compile + Run Main.java
echo  %cW%[0]%cX% %cR%KELUAR%cX%
echo.
echo  %cB%------------------------------------------------------%cX%
set /p "pilih= %cC%>> Pilih Menu (0-2): %cX%"

if "%pilih%"=="1" goto web
if "%pilih%"=="2" goto cli
if "%pilih%"=="0" exit
goto menu

:: ====================================================
:: 5. COMMON COMPILE
:: ====================================================
:web
call :header "MEMULAI WEB BUILD"
set "MODE=WEB"
goto compile

:cli
call :header "MEMULAI CLI BUILD"
set "MODE=CLI"
goto compile

:compile
echo %bINF% Membersihkan output...
if exist "%OUTPUT_DIR%" rmdir /s /q "%OUTPUT_DIR%" >nul 2>&1
if not exist "%OUTPUT_DIR%" mkdir "%OUTPUT_DIR%" >nul

echo %bINF% Membaca library...
set "CLASSPATH=."
if exist "%LIB_DIR%\*.jar" (
    for %%f in ("%LIB_DIR%\*.jar") do set "CLASSPATH=!CLASSPATH!;%%f"
)
set "CLASSPATH=!CLASSPATH!;%OUTPUT_DIR%"

echo %bINF% Mencari source code...
if exist sources.txt del sources.txt
dir /b /s "%APP_DIR%\*.java" > sources.txt 2>nul

for %%A in (sources.txt) do if %%~zA==0 (
    echo %bERR% Tidak ada file Java!
    pause
    goto menu
)

echo %bINF% Mengkompilasi Java...
javac -encoding UTF-8 -cp "!CLASSPATH!" -d "%OUTPUT_DIR%" @sources.txt
if errorlevel 1 (
    echo %bERR% Kompilasi gagal!
    pause
    goto menu
)

echo %bOK%  Kompilasi sukses.
del sources.txt

if "%MODE%"=="CLI" goto run_cli
goto build_war

:: ====================================================
:: 6. WEB MODE
:: ====================================================
:build_war
echo %bINF% Membuat WAR...
if exist "%WAR_NAME%" del "%WAR_NAME%"
jar cf "%WAR_NAME%" -C . . >nul

echo %bINF% Deploy ke Tomcat...
copy /Y "%WAR_NAME%" "%TOMCAT_WEBAPPS%\" >nul

echo %bWRN% Restart Tomcat...
call "%TOMCAT_STOP%" >nul 2>&1
cmd /c timeout /t 5 /nobreak >nul

echo %bINF% Membersihkan cache JSP (work)...
if exist "%TOMCAT_HOME%\work" rmdir /s /q "%TOMCAT_HOME%\work" >nul 2>&1

call "%TOMCAT_START%"

echo.
echo %bOK%  WEB BUILD SELESAI
pause
goto menu

:: ====================================================
:: 7. CLI MODE
:: ====================================================
:run_cli
call :header "OUTPUT PROGRAM"
java -cp "!CLASSPATH!" Main
call :header "PROGRAM SELESAI"
pause
goto menu

:: ====================================================
:: 8. HELPER
:: ====================================================
:header
echo.
echo %cB%------------------------------------------------------%cX%
echo %cW%  %~1%cX%
echo %cB%------------------------------------------------------%cX%
exit /b
