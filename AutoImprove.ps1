# Auto-improvement loop for mutual_aid_swap_app
# Trigger: her 10 dakikada bir (Windows Görev Zamanlayıcı ile)
# Süre: 8 saat (480 dakika) sonra otomatik durur

$ErrorActionPreference = 'Continue'
$projectRoot = 'C:\Users\ajann\.cline\data\workspaces\chat\mutual_aid_swap_app'
$logFile = "$env:USERPROFILE\mutual_aid_swap_app_auto_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"

Set-Location $projectRoot
$env:Path = 'C:\Users\ajann\develop\flutter\bin;' + $env:Path

{
  Write-Host "[$(Get-Date)] Auto-improve started: $projectRoot" -ForegroundColor Cyan | Tee-Object -FilePath $logFile -Append

  Write-Host "[$(Get-Date)] flutter clean" -ForegroundColor Gray
  flutter clean

  Write-Host "[$(Get-Date)] flutter pub get" -ForegroundColor Gray
  flutter pub get

  Write-Host "[$(Get-Date)] flutter analyze" -ForegroundColor Gray
  flutter analyze

  Write-Host "[$(Get-Date)] flutter test" -ForegroundColor Gray
  flutter test

  Write-Host "[$(Get-Date)] flutter build web" -ForegroundColor Gray
  flutter build web

  Write-Host "[$(Get-Date)] Auto-improve completed" -ForegroundColor Green | Tee-Object -FilePath $logFile -Append
} 2>&1 | Tee-Object -FilePath $logFile -Append