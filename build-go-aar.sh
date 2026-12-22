#!/usr/bin/env bash
set -euo pipefail
command -v gomobile >/dev/null || { echo 'ติดตั้ง gomobile ก่อน: go install golang.org/x/mobile/cmd/gomobile@latest'; exit 1; }
gomobile init
gomobile bind -target=android -androidapi 23 -javapkg th.groupfinance -o app/libs/finance.aar ./mobile
echo 'สร้าง app/libs/finance.aar แล้ว เปิดโปรเจกต์ด้วย Android Studio เพื่อ Build APK'
