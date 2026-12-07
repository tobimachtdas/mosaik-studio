#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/../.."

work_dir="$(mktemp -d "${TMPDIR:-/tmp}/mosaik-macos.XXXXXX")"
stage="$work_dir/stage"
app="$stage/Mosaik Studio.app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources" dist
cp launcher/macos/Info.plist "$app/Contents/Info.plist"
cp "app/Mosaik Studio.html" "$app/Contents/Resources/"
cp LICENSE THIRD_PARTY_NOTICES.md "$app/Contents/Resources/"

sdk="$(xcrun --sdk macosx --show-sdk-path)"
for architecture in x86_64 arm64; do
    xcrun swiftc -O -sdk "$sdk" -target "$architecture-apple-macos11.0" \
        -framework AppKit launcher/macos/Launcher.swift -o "$work_dir/$architecture"
done
xcrun lipo -create "$work_dir/x86_64" "$work_dir/arm64" -output "$app/Contents/MacOS/MosaikStudio"
xcrun lipo -verify_arch x86_64 arm64 "$app/Contents/MacOS/MosaikStudio"
plutil -lint "$app/Contents/Info.plist"
codesign --force --sign - "$app"
codesign --verify --deep --strict --verbose=2 "$app"
"$app/Contents/MacOS/MosaikStudio" --self-test
cmp "app/Mosaik Studio.html" "$app/Contents/Resources/Mosaik Studio.html"
file "$app/Contents/MacOS/MosaikStudio"

ln -s /Applications "$stage/Applications"
cp LICENSE THIRD_PARTY_NOTICES.md "$stage/"
cat > "$stage/Bitte zuerst lesen.txt" <<'NOTES'
Mosaik Studio für Mac (Intel und Apple Silicon)

1. Ziehe Mosaik Studio.app in den Programme-Ordner.
2. Öffne Mosaik Studio. Die App startet die eingebettete lokale HTML-App
   in Google Chrome oder Microsoft Edge. Einer dieser Browser muss installiert sein.
3. Deine Fotos werden nicht hochgeladen.

Diese App ist nur ad-hoc signiert, nicht mit einer Apple Developer ID signiert
und nicht von Apple notarisiert. macOS Gatekeeper kann den ersten Start blockieren.
Falls du dem Download vertraust, lässt sich die Freigabe je nach macOS-Version
unter Systemeinstellungen > Datenschutz & Sicherheit vornehmen.
Alternativ ist Mosaik-Studio-Mac.zip mit derselben HTML-App verfügbar.

Der Starter wurde für Intel und Apple Silicon gebaut. Die Build-Prüfungen
ersetzen keinen vollständigen Fotobuch-Test auf deinem persönlichen Mac.
NOTES

dmg="dist/Mosaik-Studio-Mac-Universal.dmg"
hdiutil create -volname "Mosaik Studio" -srcfolder "$stage" -ov -format UDZO "$dmg"
hdiutil verify "$dmg"
mount_point="$work_dir/mounted"
mkdir -p "$mount_point"
hdiutil attach "$dmg" -readonly -nobrowse -mountpoint "$mount_point"
trap 'hdiutil detach "$mount_point" >/dev/null 2>&1 || true' EXIT
codesign --verify --deep --strict "$mount_point/Mosaik Studio.app"
cmp "app/Mosaik Studio.html" "$mount_point/Mosaik Studio.app/Contents/Resources/Mosaik Studio.html"
"$mount_point/Mosaik Studio.app/Contents/MacOS/MosaikStudio" --self-test
test -L "$mount_point/Applications"
hdiutil detach "$mount_point"
trap - EXIT
shasum -a 256 "$dmg" | tee "$dmg.sha256"
