@echo off
setlocal
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
  echo Virtual environment not found. Run START_PHYSICS_HUB.bat first.
  pause
  exit /b 1
)
echo [1/4] Applying database migrations...
".venv\Scripts\python.exe" manage.py migrate
if errorlevel 1 goto failed
echo [2/4] Django system check...
".venv\Scripts\python.exe" manage.py check
if errorlevel 1 goto failed
echo [3/4] Project catalog validation...
".venv\Scripts\python.exe" manage.py import_project_library --dry-run
if errorlevel 1 goto failed
echo [4/4] Automated tests...
".venv\Scripts\python.exe" manage.py test site_app
if errorlevel 1 goto failed
echo ALL CHECKS PASSED.
pause
exit /b 0
:failed
echo CHECK FAILED. Copy the complete error shown above.
pause
exit /b 1
