@echo off
echo ==========================================================
echo        CivicLens: AI-Powered Civic Issue Intelligence
echo ==========================================================
echo.
echo Starting FastAPI Backend on http://127.0.0.1:8000 ...
start "CivicLens Backend" cmd /k "cd /d %~dp0backend && python -m uvicorn main:app --reload --host 127.0.0.1 --port 8000"

echo Starting Vite React Frontend on http://localhost:5173 ...
start "CivicLens Frontend" cmd /k "cd /d %~dp0frontend && npm.cmd run dev"

echo.
echo Both servers have been launched in separate windows!
echo - Frontend: http://localhost:5173
echo - Backend API: http://127.0.0.1:8000
echo - Swagger Docs: http://127.0.0.1:8000/docs
echo.
pause
