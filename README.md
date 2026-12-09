# GTA App

GTA App is an offline-first Android and web app that combines habit tracking with workout planning. Track daily habits, strength workouts, cardio, and focus sessions; review progress in records and statistics; and import workout programs from JSON. Data stays on your device.

## Run locally

From this folder, start a local server:

```sh
python3 -m http.server 8000
```

Open <http://localhost:8000>. Install it from a supported browser to use the cached app shell offline after the first visit.

## Android app

Build the debug APK with Java and the Android SDK installed:

```sh
./build-apk.sh
```

The signed debug package is `GTA-App-debug.apk`. Install it with `adb install -r GTA-App-debug.apk` or open it on an Android device. The app serves its bundled pages from an internal HTTPS origin so Home and Health share local browser storage without internet access.

## Main sections

- **Home** — At VI habits and daily tasks
- **Health** — strength workout, cardio, and focus
- **Records** — workout, cardio, and focus records
- **Program** — workout program import, schedule, and settings
- **Statistics**, **Manage**, and **Settings** — At VI views

The main navigation uses icons in a floating bottom bar with accessible names. Habit data and health/workout data use separate local browser storage keys. The original standalone pages and supplied workout sources are included alongside the combined app.
