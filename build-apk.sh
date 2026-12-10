#!/usr/bin/env bash
set -e
echo "=== 1. Installing Capacitor dependencies ==="
npm install
echo "=== 2. Preparing Android project ==="
if [ ! -d "android" ]; then
  npx cap add android
fi
npx cap sync android
echo "=== 3. Building Debug APK ==="
cd android
chmod +x gradlew
./gradlew assembleDebug
echo "=== DONE! APK ready at: android/app/build/outputs/apk/debug/app-debug.apk ==="
