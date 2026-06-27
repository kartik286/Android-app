# Custom Launcher (Android)

Installable Android app: launcher + app lock + network speed + lockscreen controls.

**Get the APK:** see [BUILD_APK.md](BUILD_APK.md)

A replacement home launcher for Android with:

1. **No app drawer** — all apps appear on the home screen grid
2. **Customizable quick tool bar** — pin up to 5 favorite apps at the top
3. **Lockscreen quick controls** — best-effort disable via secure settings + device admin
4. **Network speed overlay** — live upload/download speed near the status bar

## Requirements

- Android 7.0+ (API 24+)
- Android Studio Hedgehog (2023.1.1) or newer recommended

## Build

```bash
cd android
./gradlew assembleDebug
```

APK output: `app/build/outputs/apk/debug/app-debug.apk`

On Windows:

```powershell
.\gradlew.bat assembleDebug
```

## Setup (first run)

### 1. Set as default launcher (required for no app drawer)

Open the app → **Set as Default Launcher** → choose **Custom Launcher** → **Always**.

This replaces the system launcher. There is no separate app drawer; swiping up or the app list button shows your home grid instead.

### 2. Customize quick bar

Settings → **Customize Quick Bar** → tap each slot to assign an app.

### 3. Network speed in status bar area

Settings → enable **Show network speed** → grant **Display over other apps** when prompted.

The speed text is drawn in an overlay aligned with the status bar (works on stock Android, Samsung, Xiaomi, etc. without root).

### 4. Disable lockscreen quick tile bar

This is **OEM-dependent**. Android does not expose one public API for all devices.

**Option A — ADB (recommended for IT/admin setups):**

```bash
adb shell pm grant com.pwc.customlauncher android.permission.WRITE_SECURE_SETTINGS
```

Then in the app: enable **Disable lockscreen quick controls**.

**Option B — Device admin:** Settings → **Enable device admin** (optional, helps on some devices).

**Option C — Manual:** **Open system lock screen settings** and turn off quick settings / controls on the lock screen.

## Device compatibility notes

| Feature | Works on most devices? | Notes |
|--------|------------------------|-------|
| Home screen only (no drawer) | Yes | Requires setting as default launcher |
| Quick bar customization | Yes | Fully in-app |
| Network speed overlay | Yes | Needs overlay permission |
| Lockscreen QS disable | Partial | Needs `WRITE_SECURE_SETTINGS` or manual OEM settings; Samsung/Huawei may differ |

**Important:** No third-party app can guarantee 100% lockscreen system UI changes on every OEM without root or device-owner (enterprise) mode. This app uses all standard, documented approaches available to normal apps.

## Project structure

```
app/src/main/java/com/pwc/customlauncher/
├── launcher/          # Home screen + app grid
├── settings/          # Settings & quick bar editor
├── network/           # Speed overlay service
├── lockscreen/        # Lockscreen policy helpers
├── prefs/             # User preferences
└── util/              # App loading & permissions
```

## Permissions

| Permission | Purpose |
|------------|---------|
| `QUERY_ALL_PACKAGES` | List installed apps on home screen (Android 11+) |
| `SYSTEM_ALERT_WINDOW` | Draw network speed near status bar |
| `WRITE_SECURE_SETTINGS` | Optional; lockscreen controls (ADB grant) |
| `FOREGROUND_SERVICE` | Keep network monitor running |
| `RECEIVE_BOOT_COMPLETED` | Restart speed monitor after reboot |

## License

Internal / demo project — adjust `applicationId` and signing for production use.
