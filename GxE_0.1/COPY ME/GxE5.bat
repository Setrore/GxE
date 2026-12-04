@echo off
title  Installation + Lancement Keylogger Fantôme

color 0A
cls

:MENU_PRINCIPAL
echo ========================================
echo    KEYLOGGER FANTÔME - INSTALLATION
echo ========================================
echo   
echo   Ce script va :
echo      - Mettre a jour pip (gestionnaire de paquets)
echo       -Installer pynput (inclut keyboard)
echo      - Verifier l'installation
echo     -  Lancer le keylogger fantome
echo   


:ETAPES_INSTALLATION
cls
color 0B
echo ========================================
echo    ÉTAPE 1/4 : Mise à jour de pip...
echo ========================================

python -m pip install --upgrade pip setuptools wheel

if %ERRORLEVEL% NEQ 0 (
    echo   Erreur lors de la mise à jour de pip !
    
    goto MENU_PRINCIPAL
)

color 0A
echo  Mise à jour terminée.

:ETAPES_INSTALLATION_2
cls
color 0B
echo ========================================
echo    ÉTAPE 2/4 : Installation de pynput...
echo ========================================

python -m pip install --upgrade pynput

if %ERRORLEVEL% NEQ 0 (
    echo   Erreur lors de l'installation de pynput !
   
    goto MENU_PRINCIPAL
)

color 0A
echo  Installation terminée.

:ETAPES_VERIFICATION
cls
color 0B
echo ========================================
echo    ÉTAPE 3/4 : Vérification de l'installation...
echo ========================================

python -c "import pynput; print(' pynput installé !')"
python -c "from pynput import keyboard; print(' keyboard module disponible !')"

if %ERRORLEVEL% NEQ 0 (
    echo   Erreur lors de la vérification !
    
    goto MENU_PRINCIPAL
)

color 0A
echo  Vérification réussie.

:ETAPES_LANCEMENT
cls
color 0B
echo ========================================
echo    ÉTAPE 4/4 : Lancement du Keylogger...
echo ========================================
echo   
echo    Dossier de sortie: E:\keylog_txt\
echo    Mode: Fenêtre invisible (seulement dans Gestionnaire des tâches)
echo     Début de l'enregistrement...
echo   


REM Lancer le keylogger en mode fantôme
start /B "" "pythonw" "C:\GxE\GxE6.py"

color 0A
cls
echo ========================================
echo    KEYLOGGER FANTÔME EN COURS !
echo ========================================
echo   
echo    Dossier: E:\keylog_txt\
echo    Visible dans le Gestionnaire des tâches (Ctrl+Shift+Esc)
echo     Enregistrement en cours...
echo   


REM Optionnel : Arrêter après un certain temps (décommentez pour tester)
REM timeout /t 300 /nobreak >nul
