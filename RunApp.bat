@echo off
cd "C:\Users\ajann\.cline\data\workspaces\chat\mutual_aid_swap_app"
set PATH=C:\Users\ajann\develop\flutter\bin;%PATH%
flutter clean
flutter pub get
flutter run -d web-server --web-hostname=localhost --web-port=5001