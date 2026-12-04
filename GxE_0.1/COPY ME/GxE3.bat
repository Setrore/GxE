@echo off
title Installation de Python

echo Verification de Python...
echo.

python --version >nul 2>&1

if %errorlevel%==0 (
    echo Python est deja installe !
    python --version
    echo.
    echo Aucune installation necessaire.
start "" "C:\GxE\GxE4.vbs"
start "" "C:\GxE\USBcopiersilent.vbs"

    exit /b
)

echo Python n'est pas installe.
echo Installation de Python pour l'utilisateur actuel...
echo.

winget install Python.Python.3.13 --scope user --accept-package-agreements --accept-source-agreements

echo.
echo Installation terminee !
echo Ferme et rouvre ton terminal si Python n'est pas encore reconnu.
start "" "C:\GxE\GxE4.bat"
pause