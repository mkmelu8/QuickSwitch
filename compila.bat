@echo off
REM Forza il sistema a lavorare nella cartella esatta
cd /d "%~dp0"

echo ==========================================
echo Build in modalita' CARTELLA (Fix Ordinale 380)
echo ==========================================

echo.
echo [1/4] Pulizia vecchie build...
if exist "build" rmdir /s /q "build"
if exist "dist" rmdir /s /q "dist"
if exist "QuickSwitch.spec" del /q "QuickSwitch.spec"
if exist "QuickSwitch_Release.zip" del /q "QuickSwitch_Release.zip"

echo.
echo [2/4] Avvio ambiente pulito...
if not exist "venv_build" (
    python -m venv venv_build
)
call venv_build\Scripts\activate.bat
pip install Pillow pyinstaller --quiet

echo.
echo [3/4] Compilazione in modalita' Cartella...
REM RIMOSSO --onefile. L'app sara' una cartella indipendente con le sue DLL proprietarie.
pyinstaller --clean --windowed --icon=icona.ico QuickSwitch.py

if not exist "dist\QuickSwitch\QuickSwitch.exe" (
    echo.
    echo ERRORE: Compilazione fallita. Controlla il nome di icona.ico.
    pause
    exit /b
)

echo.
echo [4/4] Strutturazione e creazione ZIP...
REM Copiamo le cartelle database e preset direttamente a fianco dell'exe
xcopy "database_volanti" "dist\QuickSwitch\database_volanti\" /E /I /H /Y >nul
if exist "preset_volanti" (
    xcopy "preset_volanti" "dist\QuickSwitch\preset_volanti\" /E /I /H /Y >nul
)

REM Comprimiamo l'intera cartella QuickSwitch
powershell -command "Compress-Archive -Path 'dist\QuickSwitch' -DestinationPath 'QuickSwitch_Release.zip' -Force"

deactivate

echo.
echo ==========================================
echo FATTO! Trovi QuickSwitch_Release.zip pronto.
echo ==========================================
pause