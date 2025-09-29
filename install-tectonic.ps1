# Tectonic Installation Script for Windows
# This script installs Tectonic locally in the project directory

Write-Host "Installing Tectonic for LaTeX compilation..." -ForegroundColor Green

try {
    # Check if Tectonic is already available in PATH
    $tectonicInPath = Get-Command tectonic -ErrorAction SilentlyContinue
    if ($tectonicInPath) {
        Write-Host "Tectonic is already available in PATH: $($tectonicInPath.Source)" -ForegroundColor Yellow
        Write-Host "Installation skipped." -ForegroundColor Green
        exit 0
    }

    # Check if tectonic.exe already exists in current directory
    if (Test-Path ".\tectonic.exe") {
        Write-Host "Tectonic already exists in current directory." -ForegroundColor Yellow
        Write-Host "Installation skipped." -ForegroundColor Green
        exit 0
    }

    Write-Host "Downloading Tectonic..." -ForegroundColor Blue
    
    # Download and install Tectonic
    [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
    Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://drop-ps1.fullyjustified.net'))
    
    if (Test-Path ".\tectonic.exe") {
        Write-Host "Tectonic installed successfully!" -ForegroundColor Green
        Write-Host "You can now use VS Code LaTeX Workshop for automatic compilation." -ForegroundColor Green
    } else {
        Write-Host "Installation failed. Please check your internet connection and try again." -ForegroundColor Red
        exit 1
    }
} catch {
    Write-Host "Error installing Tectonic: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "Please install Tectonic manually or check your internet connection." -ForegroundColor Yellow
    exit 1
}