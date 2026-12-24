Set-Location "C:\Users\ajann\.cline\data\workspaces\chat\mutual_aid_swap_app"
$env:Path = 'C:\Users\ajann\develop\flutter\bin;' + $env:Path
flutter clean
flutter pub get
flutter run -d web-server --web-hostname=localhost --web-port=5001