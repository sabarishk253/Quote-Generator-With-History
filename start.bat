@echo off
setlocal
title QuoteSpace Launcher

set "ROOT_DIR=%~dp0"

echo ============================================================
echo   Starting QuoteSpace - Quote Generator with History
echo ============================================================
echo.

if not exist "%ROOT_DIR%backend\venv\Scripts\python.exe" (
    echo [Setup] Creating Python virtual environment in backend\venv...
    python -m venv "%ROOT_DIR%backend\venv"
    if errorlevel 1 (
        echo [Error] Failed to create Python virtual environment. Ensure Python 3.10+ is installed.
        pause
        exit /b 1
    )
    echo [Setup] Installing backend dependencies...
    "%ROOT_DIR%backend\venv\Scripts\python.exe" -m pip install -r "%ROOT_DIR%backend\requirements.txt"
    if errorlevel 1 (
        echo [Error] Failed to install backend requirements.
        pause
        exit /b 1
    )
)

if not exist "%ROOT_DIR%frontend\node_modules" (
    echo [Setup] Installing frontend dependencies...
    pushd "%ROOT_DIR%frontend"
    call npm install
    if errorlevel 1 (
        popd
        echo [Error] Failed to install frontend dependencies. Ensure Node.js is installed.
        pause
        exit /b 1
    )
    popd
)

echo [1/2] Launching Flask Backend API on http://localhost:5000 ...
start "QuoteSpace Backend (Flask)" cmd /k "cd /d "%ROOT_DIR%backend" && venv\Scripts\python.exe app.py"

timeout /t 2 /nobreak >nul

echo [2/2] Launching React + Vite Frontend on http://localhost:5173 ...
start "QuoteSpace Frontend (Vite)" cmd /k "cd /d "%ROOT_DIR%frontend" && npm run dev"

echo.
echo ============================================================
echo   QuoteSpace is starting up!
echo   Frontend Dashboard : http://localhost:5173
echo   Backend API        : http://localhost:5000
echo   API Health Check   : http://localhost:5000/api/health
echo ============================================================
echo.
echo Close the opened Backend/Frontend terminal windows to stop the servers.
pause
