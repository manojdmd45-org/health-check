# Setup Script for Sample App Repository
# This script initializes git and pushes to your GitHub organization

param(
    [Parameter(Mandatory=$true)]
    [string]$OrgName,
    
    [Parameter(Mandatory=$false)]
    [string]$RepoName = "sample-app"
)

Write-Host "🚀 Setting up repository: $OrgName/$RepoName" -ForegroundColor Cyan
Write-Host ""

# Check if git is installed
try {
    git --version | Out-Null
} catch {
    Write-Host "❌ Git is not installed. Please install Git first." -ForegroundColor Red
    exit 1
}

# Initialize git repository
Write-Host "📦 Initializing Git repository..." -ForegroundColor Yellow
git init

# Add all files
Write-Host "📝 Adding files..." -ForegroundColor Yellow
git add .

# Create initial commit
Write-Host "💾 Creating initial commit..." -ForegroundColor Yellow
git commit -m "Initial commit: Flask app with Trivy scanning and GHCR push"

# Rename branch to main
Write-Host "🔄 Setting branch to main..." -ForegroundColor Yellow
git branch -M main

# Add remote
$remoteUrl = "https://github.com/$OrgName/$RepoName.git"
Write-Host "🔗 Adding remote: $remoteUrl" -ForegroundColor Yellow
git remote add origin $remoteUrl

Write-Host ""
Write-Host "✅ Repository initialized successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "📋 Next steps:" -ForegroundColor Cyan
Write-Host "1. Create repository on GitHub:" -ForegroundColor White
Write-Host "   https://github.com/organizations/$OrgName/repositories/new" -ForegroundColor Gray
Write-Host "   Repository name: $RepoName" -ForegroundColor Gray
Write-Host "   Visibility: Public (recommended for GHCR)" -ForegroundColor Gray
Write-Host ""
Write-Host "2. Push to GitHub:" -ForegroundColor White
Write-Host "   git push -u origin main" -ForegroundColor Gray
Write-Host ""
Write-Host "3. The GitHub Actions workflow will automatically:" -ForegroundColor White
Write-Host "   - Run on your self-hosted runner" -ForegroundColor Gray
Write-Host "   - Build the Docker image" -ForegroundColor Gray
Write-Host "   - Scan with Trivy" -ForegroundColor Gray
Write-Host "   - Push to ghcr.io/$OrgName/$RepoName" -ForegroundColor Gray
Write-Host ""
Write-Host "4. View results:" -ForegroundColor White
Write-Host "   - Actions tab: https://github.com/$OrgName/$RepoName/actions" -ForegroundColor Gray
Write-Host "   - Security tab: https://github.com/$OrgName/$RepoName/security" -ForegroundColor Gray
Write-Host "   - Packages: https://github.com/orgs/$OrgName/packages" -ForegroundColor Gray
Write-Host ""

# Pause for user to read
Write-Host "Press Enter to open GitHub in browser to create repository..." -ForegroundColor Yellow
Read-Host

# Open GitHub in browser
Start-Process "https://github.com/organizations/$OrgName/repositories/new"

Write-Host ""
Write-Host "After creating the repository on GitHub, run:" -ForegroundColor Cyan
Write-Host "  git push -u origin main" -ForegroundColor Green
Write-Host ""
