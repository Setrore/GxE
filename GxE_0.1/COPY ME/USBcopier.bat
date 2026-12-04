@echo off
setlocal EnableDelayedExpansion

set "SELF=%~d0"
set "BASE=C:\GxE\Backups"

if not exist "%BASE%" mkdir "%BASE%"

set "KNOWN="

:LOOP
set "CURRENT="

:: Detect USB drives
for /f "tokens=1,2 delims=|" %%A in ('powershell -NoProfile -Command "Get-CimInstance Win32_LogicalDisk | Where-Object {$_.DriveType -eq 2} | ForEach-Object { Write-Output ($_.DeviceID + '|' + $_.VolumeSerialNumber) }"') do (

    set "DRIVE=%%A"
    set "DRIVE=!DRIVE::=!"

    set "SERIAL=%%B"

    if /i not "%%A"=="%SELF%" (

        set "CURRENT=!CURRENT! !DRIVE!"

        set "USB_!DRIVE!=%%A"
        set "SERIAL_!DRIVE!=!SERIAL!"
    )
)

echo CURRENT = !CURRENT!
echo KNOWN = !KNOWN!

:: Detect newly connected USB drives
for %%D in (!CURRENT!) do (

    echo !KNOWN! | findstr /i /r "\<%%D\>" >nul

    if errorlevel 1 (

        set "DRIVE=%%D"

        :: Retrieve serial associated with this drive
        for /f "delims=" %%S in ("!SERIAL_%%D!") do (
            set "SERIAL=%%S"
        )

        echo.
        echo ========================================
        echo USB DETECTED
        echo Drive  : !DRIVE!:
        echo Serial : !SERIAL!
        echo ========================================

        :: Folder = drive letter + serial
        set "DEST=%BASE%\!DRIVE!_!SERIAL!"

        echo Backup : !DEST!

        :: Remove previous backup
        if exist "!DEST!" (
            echo Removing previous backup...
            rmdir /S /Q "!DEST!"
        )

        :: Create new backup folder
        mkdir "!DEST!" >nul 2>&1

        :: Get source
        set "SOURCE=!USB_%%D!"

        :: Backup
        echo Copying files...
        xcopy "!SOURCE!\*" "!DEST!\" /E /H /C /I /Y

        echo.
        echo Backup finished.
        echo.
    )
)

set "KNOWN=!CURRENT!"

timeout /t 2 >nul
goto LOOP