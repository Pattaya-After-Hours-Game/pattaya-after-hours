#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

version="$(cat .godot-version).stable"
template="${XDG_DATA_HOME:-$HOME/.local/share}/godot/export_templates/$version/android_source.zip"
if [[ ! -f android/.build_version || "$(cat android/.build_version)" != "$version" || ! -f android/build/gradlew ]]; then
  mkdir -p android/build
  unzip -oq "$template" -d android/build
  touch android/build/.gdignore
  printf '%s\n' "$version" > android/.build_version
fi

source_dir=android/build/src/main
destination="$source_dir/java/io/github/rknell/pattayaafterhours"
mkdir -p "$destination"
cp tools/android/AfkNotice.java "$destination/"
manifest="$source_dir/AndroidManifest.xml"
if ! grep -Fq 'org.godotengine.plugin.v2.AfkNotice' "$manifest"; then
  sed -i '/^        <profileable/i\        <meta-data android:name="org.godotengine.plugin.v2.AfkNotice" android:value="io.github.rknell.pattayaafterhours.AfkNotice" />\n        <receiver android:name="io.github.rknell.pattayaafterhours.AfkNotice$Receiver" android:exported="false" />' "$manifest"
fi
grep -Fq 'AfkNotice$Receiver' "$manifest"
