# GTA App

GTA App combines the At VI habit tracker with the workout tracker in one offline-first web app.

## Run locally

From this folder, start a local server:

```sh
python3 -m http.server 8000
```

Open <http://localhost:8000>. Install it from a supported browser to use the cached app shell offline after the first visit.

## Android app

Build the debug APK from this folder with Java and the Android SDK installed:

```sh
./build-apk.sh
```

The signed debug package is `GTA-App-debug.apk`. Install it with `adb install -r GTA-App-debug.apk` or open the APK on an Android device. The app serves its bundled pages from an internal HTTPS origin, so Home and Health share local browser storage without requiring internet access.

## Main sections

- **Home** — At VI habits and daily tasks
- **Health** — strength workout, cardio, and focus cards
- **Records** — workout, cardio, and focus records
- **Program** — workout program import, schedule, and settings
- **Statistics**, **Manage**, and **Settings** — existing At VI views

The main navigation uses icons in a floating bottom bar, with accessible names. **Program** and **Settings** are adjacent header buttons.

Habit data and health/workout data remain in their existing separate local browser storage keys. The original standalone pages and supplied workout sources are retained alongside the combined entry point.
