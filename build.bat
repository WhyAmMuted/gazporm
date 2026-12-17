@echo off
setlocal

set "PROJECT_DIR=%~dp0"
set "VENV_DIR=%PROJECT_DIR%.venv"
set "VENV_PYTHON=%VENV_DIR%\Scripts\python.exe"

where py >nul 2>nul
if %errorlevel% equ 0 (
    set "PYTHON=py -3"
) else (
    where python >nul 2>nul
    if errorlevel 1 (
        echo Error: Python 3.10+ was not found. Install Python and try again.
        exit /b 1
    )
    set "PYTHON=python"
)

where cargo >nul 2>nul
if errorlevel 1 (
    echo Error: Cargo was not found. Install Rust and try again.
    exit /b 1
)

cd /d "%PROJECT_DIR%"

if not exist "%VENV_PYTHON%" (
    echo Creating virtual environment: %VENV_DIR%
    %PYTHON% -m venv "%VENV_DIR%"
    if errorlevel 1 exit /b 1
)

echo [1/4] [#####---------------] Updating pip...
"%VENV_PYTHON%" -m pip install --progress-bar on --upgrade pip
if errorlevel 1 exit /b 1

echo [2/4] [##########----------] Installing Python dependencies...
echo       Pip shows download progress; Rust build output is shown below.
"%VENV_PYTHON%" -m pip install --progress-bar on --verbose -e .
if errorlevel 1 exit /b 1

echo [3/4] [###############-----] Checking Rust code...
cargo test
if errorlevel 1 exit /b 1

echo [4/4] [####################] Build completed successfully.
endlocal
