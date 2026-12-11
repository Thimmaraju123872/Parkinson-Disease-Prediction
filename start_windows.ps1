$ErrorActionPreference = "Stop"
$ProjectPath = "D:\ParkinsonAI"

if (-not (Test-Path "$ProjectPath\.venv\Scripts\python.exe")) {
    throw "Python environment not found. Run D:\ParkinsonAI\setup_windows.ps1 first."
}

$Backend = Start-Process powershell -PassThru -ArgumentList @(
    "-NoExit", "-Command",
    "Set-Location '$ProjectPath\backend'; & '$ProjectPath\.venv\Scripts\python.exe' app.py"
)

$Frontend = Start-Process powershell -PassThru -ArgumentList @(
    "-NoExit", "-Command",
    "Set-Location '$ProjectPath'; npm run dev"
)

Write-Host "Backend process: $($Backend.Id) - http://localhost:5000/health"
Write-Host "Frontend process: $($Frontend.Id) - http://localhost:5173"
Start-Sleep -Seconds 3
Start-Process "http://localhost:5173"
