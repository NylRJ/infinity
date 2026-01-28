#!/usr/bin/env bash
set -e

if [ ! -d "android" ] || [ ! -d "ios" ] || [ ! -d "web" ]; then
  echo "Plataformas não encontradas. Gerando com 'flutter create .'"
  flutter create . --platforms=android,ios,web
fi

flutter pub get
echo "Pronto. Rode: flutter run -d chrome"
