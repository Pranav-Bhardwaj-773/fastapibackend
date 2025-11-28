@echo off
echo ========================================
echo   Full Stack Authentication App
echo ========================================
echo.
echo Starting both Backend and Frontend...
echo.

start "FastAPI Backend" cmd /k "start-backend.bat"
timeout /t 3 /nobreak > nul

start "Next.js Frontend" cmd /k "start-frontend.bat"

echo.
echo ========================================
echo   Servers Starting...
echo ========================================
echo.
echo Backend will be at: http://localhost:8000
echo Frontend will be at: http://localhost:3000
echo API Docs: http://localhost:8000/docs
echo.
echo Press any key to close this window...
pause > nul

