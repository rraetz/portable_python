@echo off
setlocal enabledelayedexpansion

REM ###########################################################
REM # Build Portable Python Environment
REM # Author:    Raphael Rätz
REM # Email:     raphael.raetz@bfh.ch
REM #
REM # Purpose:
REM #   Automates creation of a portable Python package
REM #   from the official *embeddable* Python distribution.
REM #
REM # Requirements:
REM #   - Download the official *Windows embeddable ZIP* from
REM #     https://www.python.org/downloads/windows/
REM #     (e.g. python-3.12.10-embed-amd64.zip)
REM #
REM # What it does:
REM #   1. Extracts the embeddable ZIP into a new directory
REM #   2. Enables "import site" in the _pth file
REM #   3. Installs pip into the portable environment
REM #   4. Copies Activate.ps1 into Scripts\
REM #   5. Packages the folder into a .zip archive
REM #
REM # Usage:
REM #   build_portable_python.bat python-<version>-embed-amd64.zip <outputname>
REM #
REM # Example:
REM #   build_portable_python.bat python-3.12.10-embed-amd64.zip mycourse-env
REM #       -> produces mycourse-env.zip
REM #
REM ###########################################################

REM Check arguments
if "%~1"=="" (
    echo Usage: %~nx0 python-<version>-embed-amd64.zip [basename]
    exit /b 1
)

set PYTHON_ZIP=%~1

REM Ensure file exists
if not exist "%PYTHON_ZIP%" (
    echo ERROR: File "%PYTHON_ZIP%" not found.
    exit /b 1
)

REM Determine output name
set OUTPUTNAME=%~2

REM Target directory
set TARGET_DIR=%OUTPUTNAME%
echo Building %TARGET_DIR%...

REM Fail if target directory already exists
if exist "%TARGET_DIR%" (
    echo ERROR: Output directory "%TARGET_DIR%" already exists.
    echo Please delete it or choose another name.
    exit /b 1
)

REM Clean old output if existing
if exist "%TARGET_DIR%" rmdir /S /Q "%TARGET_DIR%"

REM Unzip
echo Extracting archive...
powershell -Command "Expand-Archive -Path '%PYTHON_ZIP%' -DestinationPath '%TARGET_DIR%'" >nul

REM Fix _pth
echo Fixing ._pth files...
for %%F in ("%TARGET_DIR%\*._pth") do (
    powershell -Command "(Get-Content '%%F') -replace '#import site','import site' | Out-File -FilePath '%%F' -Encoding ASCII"
)

REM Download and install pip
set GETPIP=get-pip.py
echo Downloading %GETPIP%...
powershell -Command "(New-Object Net.WebClient).DownloadFile('https://bootstrap.pypa.io/get-pip.py','%GETPIP%')"

echo Installing pip...
"%TARGET_DIR%\python.exe" "%GETPIP%"

if exist "%GETPIP%" del "%GETPIP%"

REM Add activation script
echo Adding Activate.ps1...
if exist "%~dp0Activate.ps1" (
    copy "%~dp0Activate.ps1" "%TARGET_DIR%\Scripts\" >nul
) else (
    echo ERROR: Activate.ps1 not found in "%~dp0"
    exit /b 1
)

REM Package
set OUTPUT_ZIP=%TARGET_DIR%.zip
if exist "%OUTPUT_ZIP%" del "%OUTPUT_ZIP%"

echo Creating %OUTPUT_ZIP%...
powershell -Command "Compress-Archive -Path '%TARGET_DIR%\*' -DestinationPath '%OUTPUT_ZIP%' -Force"

REM Clean up
if exist "%TARGET_DIR%" rmdir /S /Q "%TARGET_DIR%"

echo.
echo Done! Built %OUTPUT_ZIP%
echo.

endlocal
