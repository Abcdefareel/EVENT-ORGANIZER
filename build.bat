@echo off
setlocal EnableDelayedExpansion

:: ====================================================
:: 1. SETUP ENGINE & COLORS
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
:: 2. PROJECT CONFIGURATION
:: ====================================================
set "APP_DIR=src"
set "LIB_DIR=WEB-INF\lib"
set "OUT_WEB=WEB-INF\classes\compile-web"
set "OUT_CLI=WEB-INF\classes\compile-cli"

:: Resolving Absolute Path for Tomcat
pushd ..\tomcat-11
set "TOMCAT_HOME=%CD%"
popd
set "TOMCAT_WEBAPPS=%TOMCAT_HOME%\webapps"
set "CATALINA_RUN=%TOMCAT_HOME%\bin\catalina.bat"
set "CATALINA_HOME=%TOMCAT_HOME%"

:: Robust JAVA_HOME / JAR detection
set "JAR_CMD=jar"
rem 1) If JAVA_HOME already defined and jar exists there, use it
if defined JAVA_HOME if exist "%JAVA_HOME%\bin\jar.exe" set "JAR_CMD=%JAVA_HOME%\bin\jar.exe"

rem 2) Try to extract java.home from 'java -XshowSettings:properties'
if not defined JAVA_HOME (
    for /f "usebackq tokens=2,* delims==" %%A in (`java -XshowSettings:properties -version 2^>^&1 ^| findstr /i "java.home"`) do (
        for /f "tokens=* delims= " %%X in ("%%B") do set "JAVA_HOME=%%X"
    )
)

rem 3) Fallback: if still not defined, try 'where java' and take parent of bin
if not defined JAVA_HOME (
    for /f "usebackq delims=" %%J in (`where java 2^>nul`) do (
        set "JAVA_EX=%%~fJ"
        goto :_have_java_ex
    )
)
:_have_java_ex
if not defined JAVA_HOME if defined JAVA_EX (
    for %%K in ("%JAVA_EX%\..\..") do set "JAVA_HOME=%%~fK"
)

rem 4) If JAVA_HOME found, prefer its jar.exe and set JRE_HOME if missing
if defined JAVA_HOME (
    if exist "%JAVA_HOME%\bin\jar.exe" set "JAR_CMD=%JAVA_HOME%\bin\jar.exe"
    rem Force JRE_HOME to the detected JAVA_HOME to ensure Tomcat finds a valid JRE
    set "JRE_HOME=%JAVA_HOME%"
)

rem 5) Final fallback: find jar on PATH
if "%JAR_CMD%"=="jar" (
    for /f "usebackq delims=" %%L in (`where jar 2^>nul`) do (set "JAR_CMD=%%~fL" & goto :_end_jar_detect)
)
:_end_jar_detect

:: ====================================================
:: 4. DASHBOARD MENU
:: ====================================================
:menu
cls
echo.
echo  %cB%======================================================%cX%
echo  %cW%           P A R E L   B U I L D E R              %cX%
echo  %cB%======================================================%cX%
echo  %cW%[1]%cX% %cG%PROD MODE%cX% : Build WAR + Deploy + Restart
echo  %cW%[2]%cX% %cY%CLI MODE%cX%  : Compile + Run in Console
echo  %cW%[3]%cX% %cC%DEV MODE%cX%  : Hot Reload + Instant Sync + Live
echo  %cW%[0]%cX% %cR%EXIT%cX%
echo.
echo  %cB%------------------------------------------------------%cX%
set /p "pilih= %cC%>> Choice (0-3): %cX%"

if "%pilih%"=="1" goto :web_mode
if "%pilih%"=="2" goto :cli_mode
if "%pilih%"=="3" goto :dev_mode
if "%pilih%"=="0" exit
goto :menu

:: ====================================================
:: 5. WEB MODE (PROD) - AS REQUESTED
:: ====================================================
:web_mode
echo.
call :header "STARTING PROD BUILD"

:: 1. Cleanup
echo %bINF% Cleaning classes...
if exist "%OUT_WEB%" rmdir /s /q "%OUT_WEB%"
mkdir "%OUT_WEB%"

:: 2. Classpath
set "CLASSPATH=."
for %%f in ("%LIB_DIR%\*.jar") do set "CLASSPATH=!CLASSPATH!;%%f"
set "CLASSPATH=!CLASSPATH!;%OUT_WEB%"

:: 3. Compile
echo %bINF% Compiling...
javac -version >nul 2>&1
rem Generate quoted source file list so paths with spaces are preserved for javac @file
javac -version >nul 2>&1
rem Generate quoted source file list with forward slashes so javac handles spaces reliably
(for /f "delims=" %%i in ('dir /b /s "%APP_DIR%\*.java"') do @(set "p=%%i" & echo ^"!p:\=/!^")) > sources_web.txt
javac -cp "!CLASSPATH!" -d "%OUT_WEB%" -encoding UTF-8 @sources_web.txt
if %ERRORLEVEL% NEQ 0 ( echo %bERR% Failed! & pause & goto :menu )
del sources_web.txt

:: 4. War
set "WAR_NAME=app.war"
set "STAGE=_war_stage"
if exist "%STAGE%" rmdir /s /q "%STAGE%"
mkdir "%STAGE%"
xcopy /Y /Q "*.jsp" "%STAGE%\" >nul 2>&1
xcopy /Y /Q /E "assets" "%STAGE%\assets\" >nul 2>&1
mkdir "%STAGE%\WEB-INF\classes"
xcopy /Y /Q /E "%OUT_WEB%" "%STAGE%\WEB-INF\classes\" >nul 2>&1
xcopy /Y /Q /E "WEB-INF" "%STAGE%\WEB-INF\" >nul 2>&1
"%JAR_CMD%" cvf "%WAR_NAME%" -C "%STAGE%" . >nul
rmdir /s /q "%STAGE%"

:: 5. Deploy
echo %bINF% Deploying WAR...
copy /Y "%WAR_NAME%" "%TOMCAT_WEBAPPS%\" >nul
echo %bWRN% Restarting Tomcat...
if exist "%TOMCAT_HOME%\bin\shutdown.bat" call "%TOMCAT_HOME%\bin\shutdown.bat" >nul 2>&1
    ping -n 3 127.0.0.1 >nul
    echo %bINF% Launching Tomcat in this console...
    call "%CATALINA_RUN%" run
    echo %bOK% Tomcat process exited (or was stopped).
pause
goto :menu

:: ====================================================
:: 6. DEV MODE (HOT RELOAD)
:: ====================================================
:dev_mode
echo.
call :header "STARTING DEV MODE (HOT RELOAD)"

:: Cleanup old processes gently
taskkill /F /FI "WindowTitle eq J-BANK-SYNC*" /T >nul 2>&1
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :8080 ^| findstr LISTENING') do (
    taskkill /F /PID %%a >nul 2>&1
)

:: 1. Initial Exploded Deploy
set "TARGET=%TOMCAT_WEBAPPS%\app"
echo %bINF% Initializing Exploded Folder at: %TARGET%
if exist "%TARGET%" rmdir /s /q "%TARGET%"
mkdir "%TARGET%"

:: Initial Compile
echo %bINF% First compile...
if exist "WEB-INF\classes\compile-web" rmdir /s /q "WEB-INF\classes\compile-web"
mkdir "WEB-INF\classes\compile-web"
set "CP=WEB-INF\lib\*;WEB-INF\classes\compile-web"
rem Generate quoted source file list for dev compile (use forward slashes)
(for /f "delims=" %%i in ('dir /b /s src\*.java') do @(set "p=%%i" & echo ^"!p:\=/!^")) > sources.tmp
javac -cp "%CP%" -d "WEB-INF\classes\compile-web" -encoding UTF-8 @sources.tmp
if %ERRORLEVEL% NEQ 0 ( echo %bERR% Compile Error! & del sources.tmp & pause & goto :menu )
del sources.tmp

:: Initial Sync
echo %bINF% Syncing files...
xcopy /Y /Q /E "assets" "%TARGET%\assets\" >nul 2>&1
xcopy /Y /Q /E "WEB-INF" "%TARGET%\WEB-INF\" >nul 2>&1
xcopy /Y /Q /E "WEB-INF\classes\compile-web" "%TARGET%\WEB-INF\classes\" >nul 2>&1
if exist "*.jsp" xcopy /Y /Q "*.jsp" "%TARGET%\" >nul 2>&1

:: Create LiveReload trigger
echo %DATE%%TIME% > "%TARGET%\reload.txt"

:: 2. Start Sync Service (PowerShell)
echo %bOK% Starting Sync Engine...
start "J-BANK-SYNC" /min powershell -ExecutionPolicy Bypass -File "./sync.ps1"

:: 3. Start Tomcat
echo %bOK% Launching Tomcat...
echo %cB%------------------------------------------------------%cX%
echo %cY%   URL: http://localhost:8080/app %cX%
echo %cY%   HOT RELOAD IS ACTIVE! %cX%
echo %cB%------------------------------------------------------%cX%
call "%CATALINA_RUN%" run
pause
goto :menu

:: ====================================================
:: 7. CLI MODE
:: ====================================================
:cli_mode
echo.
call :header "CLI MODE"
if not exist "%OUT_CLI%" mkdir "%OUT_CLI%"
set "CP=WEB-INF\lib\*;%OUT_CLI%"
javac -cp "%CP%" -d "%OUT_CLI%" -sourcepath src -encoding UTF-8 Main.java
if %ERRORLEVEL% EQU 0 ( java -cp "%CP%" Main )
pause
goto :menu

:: ====================================================
:: HELPERS
:: ====================================================
:header
echo %cB%------------------------------------------------------%cX%
echo %cW%  %~1%cX%
echo %cB%------------------------------------------------------%cX%
goto :eof