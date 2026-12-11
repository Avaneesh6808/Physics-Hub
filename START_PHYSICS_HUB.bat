@echo off
setlocal
cd /d "%~dp0"
echo ========================================
echo        PHYSICS HUB - FIRST RUN
echo ========================================
where python >nul 2>nul
if errorlevel 1 (
  echo ERROR: Python was not found. Install Python 3.12 or newer and enable Add Python to PATH.
  pause
  exit /b 1
)
if not exist ".venv\Scripts\python.exe" (
  echo [1/5] Creating virtual environment...
  python -m venv .venv
  if errorlevel 1 goto failed
)
echo [2/5] Installing project dependencies...
".venv\Scripts\python.exe" -m pip install --upgrade pip
if errorlevel 1 goto failed
".venv\Scripts\python.exe" -m pip install -r requirements.txt
if errorlevel 1 goto failed
echo [3/5] Applying database migrations...
".venv\Scripts\python.exe" manage.py migrate
if errorlevel 1 goto failed
echo [4/5] Importing the project library...
".venv\Scripts\python.exe" manage.py import_project_library
if errorlevel 1 goto failed
echo [5/5] Starting Physics Hub...
echo Open http://127.0.0.1:8000/ in your browser.
".venv\Scripts\python.exe" manage.py runserver
exit /b %errorlevel%
:failed
echo.
echo SETUP FAILED. Read the error above. Do not close this window before copying the error.
pause
exit /b 1
