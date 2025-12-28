# Quick activation script for CRFR virtual environment
Write-Host "Activating CRFR virtual environment..." -ForegroundColor Green
& "$PSScriptRoot\.venv\Scripts\Activate.ps1"
Write-Host "Virtual environment activated!" -ForegroundColor Green
Write-Host "GPU: NVIDIA GeForce RTX 5060 Ti (CUDA 12.8)" -ForegroundColor Cyan
Write-Host ""
Write-Host "Ready to run CRFR training commands." -ForegroundColor Yellow
Write-Host "Example: python run.py --pre_train True" -ForegroundColor Gray
