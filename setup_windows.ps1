$ErrorActionPreference = "Stop"

$ProjectPath = "D:\ParkinsonAI"
$Repository = "https://github.com/SrujanVN/Early-parkinson-detection.git"

function Require-Command($Name, $InstallHint) {
    if (-not (Get-Command $Name -ErrorAction SilentlyContinue)) {
        throw "$Name is required. $InstallHint"
    }
}

Require-Command git "Install Git for Windows and select Git LFS during setup."
Require-Command py "Install 64-bit Python 3.10 from python.org."
Require-Command node "Install Node.js 20 LTS."
Require-Command npm "Install Node.js 20 LTS."

if (Test-Path $ProjectPath) {
    if (Test-Path (Join-Path $ProjectPath ".git")) {
        git -C $ProjectPath pull --ff-only
        git -C $ProjectPath lfs pull
    } elseif (-not ((Test-Path (Join-Path $ProjectPath "package.json")) -and (Test-Path (Join-Path $ProjectPath "backend\app.py")))) {
        throw "$ProjectPath already exists but does not contain ParkinsonAI. Rename it and rerun this script."
    }
} else {
    git lfs install
    git clone $Repository $ProjectPath
    git -C $ProjectPath lfs pull
}

Push-Location $ProjectPath
try {
    py -3.10 -m venv .venv
    & ".\.venv\Scripts\python.exe" -m pip install --upgrade pip
    & ".\.venv\Scripts\python.exe" -m pip install -r ".\backend\requirements.txt"
    & ".\.venv\Scripts\python.exe" -m pip install scikit-image gunicorn
    npm ci

    if (-not (Test-Path ".\backend\.env") -and (Test-Path ".\backend\.env.example")) {
        Copy-Item ".\backend\.env.example" ".\backend\.env"
    }

    Write-Host ""
    Write-Host "ParkinsonAI is installed at $ProjectPath" -ForegroundColor Green
    Write-Host "Optional: add your Gemini key to D:\ParkinsonAI\backend\.env"
    Write-Host "Start it with: powershell -ExecutionPolicy Bypass -File D:\ParkinsonAI\start_windows.ps1"
} finally {
    Pop-Location
}
