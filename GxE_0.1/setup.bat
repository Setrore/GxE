@echo off
setlocal

title GxE Launcher

set "DIR=%~dp0"
set "SOURCE=%DIR%GxE1.bat"
set "COPY_SOURCE=%DIR%COPY ME"
set "COPY_DEST=C:\GxE"

echo ========================================
echo          GxE - Installation
echo ========================================
echo.
echo Dossier du lanceur :
echo %DIR%
echo.

:: ========================================
:: 1 - Create C:\GxE
:: ========================================

echo [1/4] Creation de C:\GxE...

if not exist "%COPY_DEST%\" (
    mkdir "%COPY_DEST%"
    
    if errorlevel 1 (
        echo [ERREUR] Impossible de creer C:\GxE !
        pause
        exit /b
    )
    
    echo [OK] C:\GxE cree.
) else (
    echo [OK] C:\GxE existe deja.
)

echo.

:: ========================================
:: 2 - Copy contents of COPY ME
:: ========================================

echo [2/4] Copie du contenu de "COPY ME"...
echo.

if not exist "%COPY_SOURCE%\" (
    echo [ERREUR] Le dossier "COPY ME" est introuvable !
    echo Emplacement attendu :
    echo %COPY_SOURCE%
    echo.
    pause
    exit /b
)

xcopy "%COPY_SOURCE%\*" "%COPY_DEST%\" /E /I /H /Y

if errorlevel 1 (
    echo.
    echo [ERREUR] La copie de "COPY ME" a echoue !
    echo.
    pause
    exit /b
)

echo.
echo [OK] Contenu de "COPY ME" copie dans C:\GxE.
echo.

:: ========================================
:: 3 - Copy GxE1.bat to Startup
:: ========================================

echo [3/4] Installation de GxE1.bat dans shell:startup...
echo.

if not exist "%SOURCE%" (
    echo [ERREUR] GxE1.bat est introuvable !
    echo.
    pause
    exit /b
)

for /f "delims=" %%S in ('powershell -NoProfile -Command "(New-Object -ComObject WScript.Shell).SpecialFolders('Startup')"') do set "STARTUP=%%S"

if not defined STARTUP (
    echo [ERREUR] Impossible de trouver shell:startup !
    echo.
    pause
    exit /b
)

echo Startup :
echo %STARTUP%
echo.

copy /Y "%SOURCE%" "%STARTUP%\GxE1.bat"

if errorlevel 1 (
    echo.
    echo [ERREUR] Impossible de copier GxE1.bat !
    echo.
    pause
    exit /b
)

echo [OK] GxE1.bat installe dans Startup.
echo.

:: ========================================
:: 4 - Execute GxE1.bat
:: ========================================

echo [4/4] Execution de GxE1.bat...
echo.
echo ----------------------------------------

call "%SOURCE%"

echo ----------------------------------------
echo.
echo [OK] GxE1.bat termine.
echo.

echo ========================================
echo          Operation terminee
echo ========================================

pause
endlocal