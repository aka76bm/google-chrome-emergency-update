#!/usr/bin/env pwsh
# Chrome Version Detection Script for Windows

$minSecureVersion = "120.0.6099.62"

try {
    $chromePath = "${env:ProgramFiles}\Google\Chrome\Application\chrome.exe"
    if (Test-Path $chromePath) {
        $version = (Get-Item $chromePath).VersionInfo.FileVersion
        Write-Host "Chrome Version: $version"
        
        if ([System.Version]$version -ge [System.Version]$minSecureVersion) {
            Write-Host "✅ SECURE: Chrome is up to date" -ForegroundColor Green
        } else {
            Write-Host "❌ VULNERABLE: Chrome needs emergency update!" -ForegroundColor Red
            Write-Host "Required version: $minSecureVersion or higher" -ForegroundColor Yellow
        }
    } else {
        Write-Host "Chrome not found in standard location" -ForegroundColor Yellow
    }
} catch {
    Write-Error "Error checking Chrome version: $_"
}
