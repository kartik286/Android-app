@echo off
setlocal

cd /d "%~dp0"

if not exist "local.properties" (
    echo.
    echo ERROR: local.properties not found.
    echo Copy local.properties.example to local.properties and set sdk.dir
    echo.
    exit /b 1
)

if exist "C:\Gradle\gradle-8.6\bin\gradle.bat" (
    set GRADLE=C:\Gradle\gradle-8.6\bin\gradle.bat
) else if exist "gradlew.bat" (
    set GRADLE=gradlew.bat
) else (
    echo ERROR: Gradle not found. Install Android Studio or Gradle.
    exit /b 1
)

echo Building debug APK...
call "%GRADLE%" assembleDebug --no-daemon

if %ERRORLEVEL% neq 0 (
    echo.
    echo Build failed. Try opening the project in Android Studio instead.
    exit /b 1
)

echo.
echo SUCCESS! APK ready at:
echo   app\build\outputs\apk\debug\app-debug.apk
echo.
echo Copy this file to your Android phone and install it.
echo.

endlocal
