<#
.SYNOPSIS
    Installs the Claude Theme for Warp Terminal.

.DESCRIPTION
    Copies claude-dark.yaml and claude-light.yaml into Warp's themes directory
    on Windows: %APPDATA%\warp\Warp\data\themes
#>

$ErrorActionPreference = "Stop"

$themeDir = Join-Path $env:APPDATA "warp\Warp\data\themes"
$scriptDir = $PSScriptRoot

$themeFiles = @("claude-dark.yaml", "claude-light.yaml")

Write-Host "Installing Claude Theme for Warp..." -ForegroundColor Cyan
Write-Host "Target directory: $themeDir" -ForegroundColor DarkGray

# Create the themes directory if it doesn't exist
if (-not (Test-Path $themeDir)) {
    New-Item -Path $themeDir -ItemType Directory -Force | Out-Null
    Write-Host "Created themes directory." -ForegroundColor Yellow
}

# Copy each theme file
$installedCount = 0
foreach ($file in $themeFiles) {
    $sourcePath = Join-Path $scriptDir $file

    if (-not (Test-Path $sourcePath)) {
        Write-Warning "Skipping '$file' - not found in $scriptDir"
        continue
    }

    Copy-Item -Path $sourcePath -Destination $themeDir -Force
    Write-Host "Installed: $file" -ForegroundColor Green
    $installedCount++
}

if ($installedCount -eq 0) {
    Write-Error "No theme files were installed. Make sure this script is run from the folder containing the .yaml theme files."
    exit 1
}

Write-Host ""
Write-Host "Done! Restart Warp (or wait a few seconds) then go to:" -ForegroundColor Cyan
Write-Host "  Settings -> Appearance -> Themes" -ForegroundColor White
Write-Host "and select 'Claude Dark' or 'Claude Light'." -ForegroundColor White