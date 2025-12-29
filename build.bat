@echo off
setlocal EnableDelayedExpansion

:: ====================================================
:: 1. SETUP ENGINE & WARNA (ANTI-RIBET)
:: ====================================================
:: Mendapatkan karakter ESC untuk warna ANSI
for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"

:: Palette Warna
set "cR=%ESC%[91m"   &:: Merah Terang
set "cG=%ESC%[92m"   &:: Hijau Terang
set "cY=%ESC%[93m"   &:: Kuning Terang
set "cB=%ESC%[94m"   &:: Biru Terang
set "cC=%ESC%[96m"   &:: Cyan Terang
set "cW=%ESC%[97m"   &:: Putih Terang
set "cX=%ESC%[0m"    &:: Reset

:: Badge Styles
set "bERR=%ESC%[41m%cW% ERROR %cX%%cR%"
set "bOK=%ESC%[42m%cW%  OK   %cX%%cG%"
set "bINF=%ESC%[44m%cW% INFO  %cX%%cC%"
set "bWRN=%ESC%[43m%ESC%[30m WARN  %cX%%cY%"

:: ====================================================
:: 2. KONFIGURASI PROYEK
:: ====================================================
set "APP_DIR=src"
set "OUTPUT_DIR=WEB-INF\classes"
set "LIB_DIR=WEB-INF\lib"

:: ===> PENTING: SESUAIKAN PATH TOMCAT DI SINI <===
set "TOMCAT_HOME=C:\xampp\tomcat"
set "TOMCAT_WEBAPPS=%TOMCAT_HOME%\webapps"
set "TOMCAT_STOP=%TOMCAT_HOME%\bin\shutdown.bat"
set "CATALINA_RUN=%TOMCAT_HOME%\bin\catalina.bat"

:: ====================================================
:: 3. SYSTEM CHECK
:: ====================================================
cls
:: Cek apakah Java terinstall
where javac >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo %bERR% Java Development Kit [JDK] tidak terdeteksi!
    echo         Pastikan 'javac' bisa dijalankan di CMD.
    pause
    exit
)

:: ====================================================
:: 4. DASHBOARD MENU
:: ====================================================
:menu
cls
echo.
echo  %cB%======================================================%cX%
echo  %cW%           J A V A R K   B U I L D E R              %cX%
echo  %cB%======================================================%cX%
echo.
echo  %cW%[1]%cX% %cG%WEB MODE%cX% : Compile + Build WAR + Auto Deploy
echo  %cW%[2]%cX% %cY%CLI MODE%cX% : Compile + Run Main.java (Console)
echo  %cW%[0]%cX% %cR%KELUAR%cX%
echo.
echo  %cB%------------------------------------------------------%cX%
set /p "pilih= %cC%>> Pilih Menu (0-2): %cX%"

if "%pilih%"=="1" goto :web_mode
if "%pilih%"=="2" goto :cli_mode
if "%pilih%"=="0" exit
goto :menu

:: ====================================================
:: 5. CORE LOGIC
:: ====================================================

:web_mode
echo.
call :header "MEMULAI PROSES WEB BUILD"
goto :compile_process

:cli_mode
echo.
call :header "MEMULAI PROSES CLI"
goto :compile_process

:compile_process
:: 1. Clean Output
echo %bINF% Membersihkan file lama...
if exist "%OUTPUT_DIR%" (
    del /q "%OUTPUT_DIR%\*.class" >nul 2>&1
) else (
    mkdir "%OUTPUT_DIR%" >nul 2>&1
)

:: 2. Setup Classpath
echo %bINF% Membaca library jar...
set "CLASSPATH=."
if exist "%LIB_DIR%\*.jar" (
    for %%f in ("%LIB_DIR%\*.jar") do set "CLASSPATH=!CLASSPATH!;%%f"
)
set "CLASSPATH=!CLASSPATH!;%OUTPUT_DIR%"

:: 3. Find Java Files
echo %bINF% Mencari source code...
if exist sources.txt del sources.txt >nul 2>&1
if exist "%APP_DIR%" (
    dir /b /s "%APP_DIR%\*.java" > sources.txt 2>nul
) else (
    :: Fallback cari di root jika folder src tidak ada
    dir /b /s "*.java" > sources.txt 2>nul
)

:: Cek jika file java kosong
for %%A in (sources.txt) do if %%~zA==0 (
    echo %bERR% Tidak ada file .java ditemukan!
    del sources.txt >nul 2>&1
    pause
    goto :menu
)

:: 4. Compile
echo %bINF% Sedang mengkompilasi Java...
javac -cp "!CLASSPATH!" -d "%OUTPUT_DIR%" -encoding UTF-8 @sources.txt
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo %bERR% Kompilasi Gagal! Silakan cek kode Anda.
    del sources.txt >nul 2>&1
    pause
    goto :menu
)
echo %bOK%  Kompilasi Sukses.
del sources.txt >nul 2>&1

:: CABANG LOGIKA BERDASARKAN PILIHAN MENU
if "%pilih%"=="2" goto :run_cli

:: ====================================================
:: LOGIKA KHUSUS WEB (WAR & DEPLOY)
:: ====================================================
:run_web
set "WAR_NAME=app.war"

echo %bINF% Packing file WAR (%WAR_NAME%)...
if exist "%WAR_NAME%" del "%WAR_NAME%" >nul 2>&1
jar cvf "%WAR_NAME%" -C . . >nul 2>&1

if %ERRORLEVEL% NEQ 0 (
    echo %bERR% Gagal membuat WAR.
    pause
    goto :menu
)
echo %bOK%  File WAR berhasil dibuat.

echo %bINF% Deploy ke Tomcat (%TOMCAT_WEBAPPS%)...
copy /Y "%WAR_NAME%" "%TOMCAT_WEBAPPS%\" >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo %bERR% Gagal copy ke folder Tomcat. Cek permission/path.
    pause
    goto :menu
)
echo %bOK%  Deploy Berhasil.

echo.
echo %bWRN% Merestart Tomcat Server...
if exist "%TOMCAT_STOP%" call "%TOMCAT_STOP%" >nul 2>&1

:: Tunggu sebentar (5 detik)
timeout /t 5 /nobreak >nul

if exist "%CATALINA_RUN%" (
    echo %bOK%  Menjalankan Tomcat...
    echo.
    echo %cB%[ JENDELA TOMCAT AKAN TERBUKA TERPISAH ]%cX%
    call "%CATALINA_RUN%" run
) else (
    echo %bERR% File catalina.bat tidak ketemu di %CATALINA_RUN%
)
goto :end

:: ====================================================
:: LOGIKA KHUSUS CLI (RUN MAIN)
:: ====================================================
:run_cli
echo.
call :header "OUTPUT PROGRAM"
java -cp "!CLASSPATH!" Main
echo.
call :header "PROGRAM SELESAI"
pause
goto :menu

:: ====================================================
:: HELPER
:: ====================================================
:header
echo %cB%------------------------------------------------------%cX%
echo %cW%  %~1%cX%
echo %cB%------------------------------------------------------%cX%
goto :eof

:end
pause