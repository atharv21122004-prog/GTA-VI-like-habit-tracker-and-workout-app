#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
SDK_DIR="${ANDROID_SDK_ROOT:-${ANDROID_HOME:-$HOME/Android/Sdk}}"
BUILD_TOOLS="$SDK_DIR/build-tools/36.0.0"
PLATFORM="$SDK_DIR/platforms/android-37.0"
OUT="$PROJECT_DIR/build/manual"
APP_ID="com.gtaapp.app"

mkdir -p "$OUT/classes" "$OUT/dex" "$OUT/generated"
"$BUILD_TOOLS/aapt2" compile --dir "$PROJECT_DIR/app/src/main/res" -o "$OUT/resources.zip"
"$BUILD_TOOLS/aapt2" link \
  -o "$OUT/app-unsigned.apk" \
  --manifest "$PROJECT_DIR/app/src/main/AndroidManifest.xml" \
  -I "$PLATFORM/android.jar" \
  --min-sdk-version 23 \
  --target-sdk-version 35 \
  --auto-add-overlay \
  --java "$OUT/generated" \
  -R "$OUT/resources.zip" \
  -A "$PROJECT_DIR/app/src/main/assets"

javac -source 8 -target 8 -classpath "$PLATFORM/android.jar" -d "$OUT/classes" \
  "$OUT/generated/${APP_ID//.//}/R.java" \
  "$PROJECT_DIR/app/src/main/java/${APP_ID//.//}/MainActivity.java"
"$BUILD_TOOLS/d8" --min-api 23 --lib "$PLATFORM/android.jar" \
  --output "$OUT/dex" \
  "$OUT/classes/${APP_ID//.//}/MainActivity.class" \
  "$OUT/classes/${APP_ID//.//}/MainActivity\$1.class" \
  "$OUT/classes/${APP_ID//.//}/MainActivity\$LocalAssetClient.class"
(
  cd "$OUT/dex"
  zip -q "$OUT/app-unsigned.apk" classes.dex
)
"$BUILD_TOOLS/zipalign" -f 4 "$OUT/app-unsigned.apk" "$OUT/app-aligned.apk"
if [[ ! -f "$OUT/debug.keystore" ]]; then
  keytool -genkeypair -keystore "$OUT/debug.keystore" -storepass android \
    -alias androiddebugkey -keypass android -dname "CN=Android Debug,O=Android,C=US" \
    -keyalg RSA -keysize 2048 -validity 10000 >/dev/null 2>&1
fi
"$BUILD_TOOLS/apksigner" sign --ks "$OUT/debug.keystore" \
  --ks-pass pass:android --key-pass pass:android \
  --out "$PROJECT_DIR/GTA-App-debug.apk" "$OUT/app-aligned.apk"
echo "Built $PROJECT_DIR/GTA-App-debug.apk"
