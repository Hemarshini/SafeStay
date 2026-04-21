@echo off
REM ─────────────────────────────────────────────────────────────────────────
REM SafeStay v2.3 — Windows Startup Script
REM Starts FastAPI backend (port 8000) + Streamlit frontend (port 8501)
REM ─────────────────────────────────────────────────────────────────────────

set BACKEND_PORT=8000
set FRONTEND_PORT=8501

echo.
echo   +--------------------------------------------------+
echo   ^|   SafeStay AI Privacy Shield  v2.3              ^|
echo   ^|   Starting backend + frontend...                ^|
echo   +--------------------------------------------------+
echo.

if exist .env (
    for /F "usebackq tokens=1,* delims==" %%A in (".env") do (
        if not "%%A"=="" if not "%%A:~0,1%"=="#" set %%A=%%B
    )
    echo   Loaded .env
)

set SAFESTAY_API_PORT=%BACKEND_PORT%
set PORT=%BACKEND_PORT%

REM Start backend in a new window
echo   Starting FastAPI backend on port %BACKEND_PORT% ...
start "SafeStay Backend" cmd /k "cd backend && uvicorn main:app --host 0.0.0.0 --port %BACKEND_PORT% --reload"

REM Give backend time to start
timeout /t 3 /nobreak > nul

REM Start frontend in a new window
echo   Starting Streamlit frontend on port %FRONTEND_PORT% ...
start "SafeStay Frontend" cmd /k "cd frontend && set SAFESTAY_API_PORT=%BACKEND_PORT% && streamlit run app.py --server.port %FRONTEND_PORT% --server.headless true --theme.base dark --theme.backgroundColor #0A0E1A --theme.primaryColor #2ECC71"

echo.
echo   SafeStay is starting!
echo   Dashboard  ->  http://localhost:%FRONTEND_PORT%
echo   API Docs   ->  http://localhost:%BACKEND_PORT%/docs
echo.
pause
