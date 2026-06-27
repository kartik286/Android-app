## Build the installable APK

### Option 1 — Android Studio (recommended)

1. Install [Android Studio](https://developer.android.com/studio) if you do not have it.
2. Open this folder: `c:\Users\ktg002\OneDrive - PwC\Desktop\android`
3. Wait for **Gradle Sync** to finish.
4. Menu: **Build → Build Bundle(s) / APK(s) → Build APK(s)**
5. When done, click **locate** in the notification.

**APK file location:**

```
android\app\build\outputs\apk\debug\app-debug.apk
```

### Option 2 — Command line

1. Copy `local.properties.example` to `local.properties`
2. Edit `sdk.dir=` to your Android SDK path (Android Studio → SDK Manager shows the path)
3. Run:

```powershell
cd "c:\Users\ktg002\OneDrive - PwC\Desktop\android"
.\build-apk.bat
```

Or with installed Gradle:

```powershell
C:\Gradle\gradle-8.6\bin\gradle.bat assembleDebug
```

---

## Install on your phone

1. Copy `app-debug.apk` to the phone (USB, email, Teams, etc.)
2. On the phone: **Settings → Security → Install unknown apps** → allow your file manager/browser
3. Open the APK file and tap **Install**
4. Open **Custom Launcher** and complete setup:
   - Set as **default launcher**
   - Set **app lock PIN**
   - Enable **accessibility** + **overlay** for system-wide lock
   - Grant other permissions as prompted

---

## App name on phone

The app appears as **Custom Launcher** in the app list.

Package name: `com.pwc.customlauncher`

---

## Troubleshooting (PwC network)

If Gradle fails with `PKIX path building failed`, use **Android Studio** to build (it handles corporate certificates better), or connect outside the corporate VPN.
