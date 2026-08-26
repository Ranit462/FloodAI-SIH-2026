@echo off
title JalPrahari AI - SIH 2026 Launcher
echo ==============================================================================
echo       JalPrahari AI (जल प्रहरी) - Smart India Hackathon 2026 Prototype
echo  AI/ML-Based Heavy Rainfall Early Warning & Inundation Prediction System
echo ==============================================================================
echo.

echo [1/3] Checking environment dependencies...
where python >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Python is not installed or not in PATH! Please install Python 3.10+.
    pause
    exit /b 1
)

where npm >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Node.js/npm is not installed or not in PATH! Please install Node.js 18+.
    pause
    exit /b 1
)

echo [2/3] Launching FastAPI Backend on http://127.0.0.1:8000 ...
start "JalPrahari AI Backend" cmd /k "cd backend && python run.py"

echo [3/3] Launching React GIS Frontend on http://localhost:5173 ...
start "JalPrahari AI Frontend" cmd /k "cd frontend && npm run dev"

echo.
echo ==============================================================================
echo JalPrahari AI is booting up!
echo - Web Dashboard: http://localhost:5173
echo - Backend API Docs: http://127.0.0.1:8000/docs
echo ==============================================================================
echo.
pause
