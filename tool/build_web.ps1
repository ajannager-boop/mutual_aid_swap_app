$env:Path = 'C:\Users\ajann\develop\flutter\bin;' + $env:Path
Set-Location 'C:\Users\ajann\.cline\data\workspaces\chat\mutual_aid_swap_app'
Remove-Item 'C:\tmp\bw7.done' -ErrorAction SilentlyContinue
flutter build web --release *> 'C:\tmp\bw7.txt'
"EXIT=$LASTEXITCODE" | Out-File 'C:\tmp\bw7.done' -Encoding ascii
