#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Emergency Chrome Update Script for Windows
.DESCRIPTION
    Automatically updates Google Chrome to the latest secure version
#>

Write-Host "Chrome Emergency Update Tool" -ForegroundColor Red
Write-Host "==============================" -ForegroundColor Yellow

# Check if Chrome is installed
$chromePath = "${env:ProgramFiles}\Google\Chrome\Application\chrome.exe"
if (-not (Test-Path $chromePath)) {
    Write-Error "Chrome not found at $chromePath"
    exit 1
}

# Get current version
$version = (Get-Item $chromePath).VersionInfo.FileVersion
Write-Host "Current Chrome Version: $version" -ForegroundColor Yellow

# Kill Chrome processes
Write-Host "Stopping Chrome processes..." -ForegroundColor Yellow
Get-Process "chrome" -ErrorAction SilentlyContinue | Stop-Process -Force

# Update Chrome using Google Update
Write-Host "Triggering Chrome update..." -ForegroundColor Green
$googleUpdate = "${env:ProgramFiles(x86)}\Google\Update\GoogleUpdate.exe"
if (Test-Path $googleUpdate) {
    Start-Process -FilePath $googleUpdate -ArgumentList "/ua /update" -Wait
} else {
    Write-Warning "Google Update not found. Please update manually from Chrome settings."
}

Write-Host "Update process completed. Please verify your Chrome version." -ForegroundColor Green
