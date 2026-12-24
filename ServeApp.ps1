# Arka planda web sunucusunu baslatir (http://localhost:5001)
$env:Path = 'C:\Users\ajann\develop\flutter\bin;' + $env:Path
Set-Location 'C:\Users\ajann\.cline\data\workspaces\chat\mutual_aid_swap_app'

$log = 'C:\tmp\serve_app.log'
"=== ServeApp start $(Get-Date) ===" | Out-File -FilePath $log -Encoding utf8 -Append

# Eski 5001 kullanan flutter/dart surecini kapat (varsa)
Get-NetTCPConnection -LocalPort 5001 -State Listen -ErrorAction SilentlyContinue |
    Select-Object -ExpandProperty OwningProcess -Unique |
    ForEach-Object { Stop-Process -Id $_ -Force -ErrorAction SilentlyContinue }

flutter run -d web-server --web-hostname=localhost --web-port=5001 --release *>> $log
