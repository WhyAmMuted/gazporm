@echo off
setlocal

set "PROJECT_DIR=%~dp0"
set "VENV_PYTHON=%PROJECT_DIR%.venv\Scripts\python.exe"

if not exist "%VENV_PYTHON%" (
    echo Virtual environment not found. Run build.bat first.
    exit /b 1
)

cd /d "%PROJECT_DIR%"
"%VENV_PYTHON%" -m streamlit run app.py
endlocal
