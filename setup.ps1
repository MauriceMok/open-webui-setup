<#
.SYNOPSIS
    Open WebUI + Ollama one-shot setup script for Windows.
.DESCRIPTION
    Checks for Docker, pulls images, asks whether you want GPU or CPU mode,
    then starts everything with docker compose.
    After startup, open http://localhost:3000 and create your admin account.
.EXAMPLE
    .\setup.ps1
#>

$ErrorActionPreference = "Stop"

# Refresh PATH so docker is found even in a fresh terminal after install
$env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path", "User")

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Open WebUI + Ollama Setup"
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 1. Check Docker
Write-Host "[1/5] Checking Docker ..." -ForegroundColor Yellow
$dockerExe = Get-Command docker -ErrorAction SilentlyContinue
if (-not $dockerExe) {
    Write-Host "ERROR: Docker is not installed." -ForegroundColor Red
    Write-Host "Install: winget install --id Docker.DockerDesktop"
    exit 1
}
$dockerVersion = & docker --version 2>&1
Write-Host "       $dockerVersion" -ForegroundColor Green

# Check if Docker daemon is running
$daemonCheck = & docker info 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Docker daemon is not running." -ForegroundColor Red
    Write-Host "       Please start Docker Desktop and wait for it to finish initializing,"
    Write-Host "       then run this script again."
    exit 1
}
Write-Host "       $dockerVersion" -ForegroundColor Green

# 2. Ask GPU vs CPU
Write-Host ""
Write-Host "[2/5] Hardware acceleration" -ForegroundColor Yellow
$gpuChoice = Read-Host "       Use NVIDIA GPU? (y/n, default: n)"
$profile = "cpu"
if ($gpuChoice -eq "y" -or $gpuChoice -eq "Y") {
    try {
        nvidia-smi | Out-Null
        $profile = "gpu"
        Write-Host "       NVIDIA GPU detected. Using GPU profile." -ForegroundColor Green
    } catch {
        Write-Host "       WARNING: nvidia-smi not found. Falling back to CPU." -ForegroundColor Yellow
    }
} else {
    Write-Host "       Using CPU profile." -ForegroundColor Green
}

# 3. Pull images
Write-Host ""
Write-Host "[3/5] Pulling Docker images ..." -ForegroundColor Yellow
docker pull ollama/ollama:latest
docker pull ghcr.io/open-webui/open-webui:main

# 4. Start services
Write-Host ""
Write-Host "[4/5] Starting services ..." -ForegroundColor Yellow
docker compose --profile $profile up -d

# 5. Wait & verify
Write-Host ""
Write-Host "[5/5] Waiting for services to be ready ..." -ForegroundColor Yellow
Start-Sleep -Seconds 8

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Setup Complete!"
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "  Open WebUI   : http://localhost:3000" -ForegroundColor Green
Write-Host "  Ollama API   : http://localhost:11434" -ForegroundColor Green
Write-Host ""
Write-Host "  Next steps:" -ForegroundColor White
Write-Host "  1. Open http://localhost:3000 and create your admin account."
Write-Host "  2. Go to Settings > Connections to verify Ollama is connected."
Write-Host "  3. Pull models from Settings > Models (e.g., llama3.2, mistral, gemma3)."
Write-Host ""
Write-Host "  To pull a model via CLI:" -ForegroundColor White
Write-Host "    docker exec -it ollama ollama pull llama3.2"
Write-Host ""
Write-Host "  To stop:" -ForegroundColor White
Write-Host "    docker compose --profile $profile down"
Write-Host ""
