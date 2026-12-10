@echo off
echo === 1. Installing Capacitor dependencies ===
call npm install
if errorlevel 1 exit /b 1
echo === 2. Preparing Android project ===
if not exist android (
  call npx cap add android
)
call npx cap sync android
echo === 3. Building Debug APK ===
cd android
call gradlew.bat assembleDebug
if errorlevel 1 exit /b 1
echo === DONE! APK ready at: android\app\build\outputs\apk\debug\app-debug.apk ===
pause
