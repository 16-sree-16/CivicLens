Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "   CivicLens: AI-Powered Civic Issue Intelligence" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host ""

$PSScriptRoot = Split-Path -Parent -Path $MyInvocation.MyCommand.Definition

Write-Host "Starting Backend on http://127.0.0.1:8000 ..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\backend'; python -m uvicorn main:app --reload --host 127.0.0.1 --port 8000"

Write-Host "Starting Frontend on http://localhost:5173 ..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\frontend'; npm.cmd run dev"

Write-Host ""
Write-Host "Servers launched!" -ForegroundColor Yellow
Write-Host "Frontend:  http://localhost:5173"
Write-Host "API & Docs: http://127.0.0.1:8000/docs"
