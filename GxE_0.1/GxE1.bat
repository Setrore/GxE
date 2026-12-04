@echo off

:: Folder to create
set "FOLDER=C:\GxE"

:: Create the folder only if it doesn't exist
if not exist "%FOLDER%" mkdir "%FOLDER%"

start "" "%FOLDER%\GxE2.vbs"
echo démarré à %date% %time% >> "C:\GxE\log.txt"
exit