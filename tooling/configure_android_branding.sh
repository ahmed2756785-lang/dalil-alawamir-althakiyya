#!/usr/bin/env bash
set -euo pipefail

RES="android/app/src/main/res"
mkdir -p "$RES/drawable" "$RES/values" "$RES/mipmap-anydpi" "$RES/mipmap-anydpi-v26"

cat > "$RES/drawable/ic_launcher_foreground.xml" <<'XML'
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp"
    android:viewportWidth="108"
    android:viewportHeight="108">
    <path android:fillColor="#00000000" android:pathData="M0,0h108v108h-108z"/>
    <path android:fillColor="#FFFFFF" android:pathData="M17,39 C27,32 39,32 52,40 L52,78 C39,70 27,70 17,77 Z"/>
    <path android:fillColor="#DBEAFE" android:pathData="M56,40 C69,32 81,32 91,39 L91,77 C81,70 69,70 56,78 Z"/>
    <path android:fillColor="#1D4ED8" android:pathData="M52,40 C39,32 27,32 17,39 L17,77 C27,70 39,70 52,78 Z"/>
    <path android:fillColor="#2563EB" android:pathData="M56,40 C69,32 81,32 91,39 L91,77 C81,70 69,70 56,78 Z"/>
    <path android:strokeColor="#FFFFFF" android:strokeWidth="2.5" android:strokeLineCap="round" android:fillColor="#00000000" android:pathData="M54,41 L54,80"/>
    <path android:strokeColor="#BFDBFE" android:strokeWidth="2" android:strokeLineCap="round" android:fillColor="#00000000" android:pathData="M26,48 C34,45 41,47 46,51 M26,58 C34,55 41,57 46,61 M62,51 C69,47 77,45 84,48 M62,61 C69,57 77,55 84,58"/>
    <path android:fillColor="#FDE68A" android:pathData="M76,12 L81,24 L93,29 L81,34 L76,46 L71,34 L59,29 L71,24 Z"/>
    <path android:fillColor="#FFFFFF" android:pathData="M29,18 L32,25 L39,28 L32,31 L29,38 L26,31 L19,28 L26,25 Z"/>
    <path android:fillColor="#93C5FD" android:pathData="M91,54 L94,61 L101,64 L94,67 L91,74 L88,67 L81,64 L88,61 Z"/>
</vector>
XML

cat > "$RES/values/ic_launcher_background.xml" <<'XML'
<resources>
    <color name="ic_launcher_background">#102A66</color>
</resources>
XML

cat > "$RES/mipmap-anydpi-v26/ic_launcher.xml" <<'XML'
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/ic_launcher_background"/>
    <foreground android:drawable="@drawable/ic_launcher_foreground"/>
</adaptive-icon>
XML

cat > "$RES/mipmap-anydpi/ic_launcher.xml" <<'XML'
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="48dp"
    android:height="48dp"
    android:viewportWidth="108"
    android:viewportHeight="108">
    <path android:fillColor="#102A66" android:pathData="M0,0h108v108h-108z"/>
    <path android:fillColor="#2563EB" android:pathData="M17,39 C27,32 39,32 52,40 L52,78 C39,70 27,70 17,77 Z"/>
    <path android:fillColor="#3B82F6" android:pathData="M56,40 C69,32 81,32 91,39 L91,77 C81,70 69,70 56,78 Z"/>
    <path android:strokeColor="#FFFFFF" android:strokeWidth="2.5" android:fillColor="#00000000" android:pathData="M54,41 L54,80"/>
    <path android:strokeColor="#DBEAFE" android:strokeWidth="2" android:strokeLineCap="round" android:fillColor="#00000000" android:pathData="M26,48 C34,45 41,47 46,51 M26,58 C34,55 41,57 46,61 M62,51 C69,47 77,45 84,48 M62,61 C69,57 77,55 84,58"/>
    <path android:fillColor="#FDE68A" android:pathData="M76,12 L81,24 L93,29 L81,34 L76,46 L71,34 L59,29 L71,24 Z"/>
    <path android:fillColor="#FFFFFF" android:pathData="M29,18 L32,25 L39,28 L32,31 L29,38 L26,31 L19,28 L26,25 Z"/>
</vector>
XML

python3 - <<'PY'
from pathlib import Path
import re
manifest = Path("android/app/src/main/AndroidManifest.xml")
if not manifest.exists():
    raise SystemExit("AndroidManifest.xml was not generated")
text = manifest.read_text(encoding="utf-8")
text, label_count = re.subn(r'android:label="[^"]+"', 'android:label="دليل الأوامر الذكية"', text, count=1)
text, icon_count = re.subn(r'android:icon="[^"]+"', 'android:icon="@mipmap/ic_launcher"', text, count=1)
if label_count != 1 or icon_count != 1:
    raise SystemExit("Could not safely update app label/icon in AndroidManifest.xml")
manifest.write_text(text, encoding="utf-8")
PY

echo "Branded Android launcher icon and Arabic app label configured."
