# Tasinabilir (portable) MinGit indirir ve %USERPROFILE%\tools\mingit icine acar.
# Yonetici yetkisi gerektirmez.
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$toolsDir = Join-Path $env:USERPROFILE 'tools'
$target = Join-Path $toolsDir 'mingit'
$gitExe = Join-Path $target 'cmd\git.exe'

if (Test-Path $gitExe) {
    Write-Host "Git hazir: $gitExe"
    & $gitExe --version
    exit 0
}

New-Item -ItemType Directory -Force -Path $toolsDir | Out-Null
$rel = Invoke-RestMethod -Uri 'https://api.github.com/repos/git-for-windows/git/releases/latest' -Headers @{ 'User-Agent' = 'paylas-setup' }
$asset = $rel.assets | Where-Object { $_.name -match '^MinGit-[\d\.]+-64-bit\.zip$' } | Select-Object -First 1
if (-not $asset) { throw 'MinGit asset bulunamadi' }

$zip = Join-Path $toolsDir 'mingit.zip'
Write-Host "Indiriliyor: $($asset.name)"
Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $zip

if (Test-Path $target) { Remove-Item -Recurse -Force $target }
Expand-Archive -Path $zip -DestinationPath $target -Force
Remove-Item -Force $zip

& $gitExe --version
Write-Host "Git kuruldu: $gitExe"
