# Paylas projesini GitHub'da yeni bir repoya yukler.
# Kullanim:
#   powershell -ExecutionPolicy Bypass -File .\PublishToGitHub.ps1 -Username <kullanici> -RepoName paylas-yardimlasma-app
# Token gizli sorulur (repo yetkili Personal Access Token).
param(
    [string]$RepoName = 'paylas-yardimlasma-app',
    [ValidateSet('private', 'public')]
    [string]$Visibility = 'private',
    [string]$Username
)

$ErrorActionPreference = 'Stop'
$projectRoot = $PSScriptRoot
Set-Location $projectRoot

# 1) git bul (PATH veya portable)
$git = (Get-Command git -ErrorAction SilentlyContinue).Source
if (-not $git) {
    $cand = Join-Path $env:USERPROFILE 'tools\mingit\cmd\git.exe'
    if (Test-Path $cand) { $git = $cand }
}
if (-not $git) {
    Write-Host 'Git bulunamadi. Once: powershell -ExecutionPolicy Bypass -File .\tool\setup_git.ps1' -ForegroundColor Yellow
    exit 1
}
Write-Host "Git: $git"

if (-not $Username) { $Username = Read-Host 'GitHub kullanici adiniz' }

# 2) Yerel repo hazir mi? (yoksa olustur ve commit et)
if (-not (Test-Path (Join-Path $projectRoot '.git'))) {
    & $git init -b main
    & $git config user.name $Username
    & $git config user.email "$Username@users.noreply.github.com"
    & $git add -A
    & $git commit -m 'feat: Paylas Yardimlasma Agi v1.0.0 (Flutter web + Firebase + demo modu)'
}

# 3) Token al (ekrana yazilmaz)
$secure = Read-Host 'GitHub Personal Access Token (repo yetkili) - gizli' -AsSecureString
$bstr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)
$token = [Runtime.InteropServices.Marshal]::PtrToStringAuto($bstr)
[Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr)
if (-not $token) { Write-Host 'Token gerekli.'; exit 1 }

# 4) Repo yoksa olustur (422 = zaten var)
$headers = @{
    Authorization = "Bearer $token"
    'User-Agent'  = 'paylas-publish'
    Accept        = 'application/vnd.github+json'
}
$body = @{
    name        = $RepoName
    description = 'Paylas - komsular arasi yardimlasma ve destek platformu (Flutter web + Firebase + demo modu)'
    private     = ($Visibility -eq 'private')
    auto_init   = $false
} | ConvertTo-Json

try {
    $r = Invoke-RestMethod -Uri 'https://api.github.com/user/repos' -Method Post -Headers $headers -Body $body -ContentType 'application/json'
    Write-Host "Repo olusturuldu: $($r.html_url)" -ForegroundColor Green
} catch {
    $resp = $_.Exception.Response
    if ($resp -and [int]$resp.StatusCode -eq 422) {
        Write-Host 'Repo zaten mevcut, mevcut repoya push edilecek.' -ForegroundColor Yellow
    } else {
        Write-Host "Repo olusturulamadi: $($_.Exception.Message)" -ForegroundColor Red
        exit 1
    }
}

# 5) Push et (token URL'de kullanilir, .git/config'e yazilmaz)
$pushUrl = "https://$Username`:$token@github.com/$Username/$RepoName.git"
& $git push $pushUrl 'main:main'
if ($LASTEXITCODE -ne 0) {
    Write-Host 'Push basarisiz. Token yetkisini (repo scope) ve kullanici adini kontrol edin.' -ForegroundColor Red
    exit 1
}

# 6) Temiz remote adresi kaydet
$remotes = & $git remote 2>$null
if ($remotes -contains 'origin') { & $git remote remove origin }
& $git remote add origin "https://github.com/$Username/$RepoName.git"

Write-Host "Tamamlandi: https://github.com/$Username/$RepoName" -ForegroundColor Green
