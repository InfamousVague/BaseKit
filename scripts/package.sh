#!/usr/bin/env bash
# Builds BaseKitGallery as a Developer-ID-signed, notarized + stapled
# BaseKit.app, then a downloadable .dmg. Mirrors the other MattsSoftware
# app packaging.
#   ./scripts/package.sh            → build + sign + notarize + dmg
#   ./scripts/package.sh --install  → also copy BaseKit.app to /Applications
set -euo pipefail

cd "$(dirname "$0")/.."
ROOT="$(pwd)"
APP_NAME="BaseKit"
BIN_NAME="BaseKitGallery"
APP="$ROOT/dist/$APP_NAME.app"
VERSION="$(tr -d ' \n' < VERSION 2>/dev/null || echo 0.1.0)"
SIGN_IDENTITY="${SIGN_IDENTITY:-0948896DC970503ADEF5B5070E0BB3E9D9047757}"
NOTARY_PROFILE="${NOTARY_PROFILE:-Notary}"
SRC_ICON="$ROOT/art-appicon.png"
DMG="$ROOT/$APP_NAME-$VERSION.dmg"

echo "▸ swift build -c release"
swift build -c release
BIN="$(swift build -c release --show-bin-path)/$BIN_NAME"

echo "▸ assembling $APP (v$VERSION)"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp "$BIN" "$APP/Contents/MacOS/$BIN_NAME"

# Icon → .icns
if [ -f "$SRC_ICON" ]; then
  ICONSET="$(mktemp -d)/AppIcon.iconset"; mkdir -p "$ICONSET"
  for spec in "16:16x16" "32:16x16@2x" "32:32x32" "64:32x32@2x" "128:128x128" \
              "256:128x128@2x" "256:256x256" "512:256x256@2x" "512:512x512" "1024:512x512@2x"; do
    px="${spec%%:*}"; name="${spec##*:}"
    sips -z "$px" "$px" "$SRC_ICON" --out "$ICONSET/icon_${name}.png" >/dev/null
  done
  iconutil -c icns "$ICONSET" -o "$APP/Contents/Resources/AppIcon.icns"
fi

cat > "$APP/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleName</key><string>$APP_NAME</string>
  <key>CFBundleDisplayName</key><string>$APP_NAME</string>
  <key>CFBundleIdentifier</key><string>com.mattssoftware.basekit</string>
  <key>CFBundleExecutable</key><string>$BIN_NAME</string>
  <key>CFBundleIconFile</key><string>AppIcon</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>$VERSION</string>
  <key>CFBundleVersion</key><string>$VERSION</string>
  <key>LSMinimumSystemVersion</key><string>14.0</string>
  <key>NSHighResolutionCapable</key><true/>
  <key>NSHumanReadableCopyright</key><string>BaseKit — a Swift port of the Base design system.</string>
</dict>
</plist>
PLIST

echo "▸ signing (Developer ID, hardened runtime)"
codesign --force --options runtime --timestamp --sign "$SIGN_IDENTITY" "$APP/Contents/MacOS/$BIN_NAME"
codesign --force --options runtime --timestamp --sign "$SIGN_IDENTITY" "$APP"
codesign --verify --strict "$APP" && echo "✓ signed"

echo "▸ notarizing (waits on Apple)…"
NZIP="$(mktemp -d)/notarize.zip"
ditto -c -k --keepParent "$APP" "$NZIP"
if xcrun notarytool submit "$NZIP" --keychain-profile "$NOTARY_PROFILE" --wait; then
  xcrun stapler staple "$APP" && xcrun stapler validate "$APP" && echo "✓ notarized + stapled"
else
  echo "⚠ notarization failed — app is signed but not notarized"
fi

echo "▸ building dmg"
STAGE="$(mktemp -d)/dmg"; mkdir -p "$STAGE"
cp -R "$APP" "$STAGE/$APP_NAME.app"
ln -s /Applications "$STAGE/Applications"
rm -f "$DMG"
hdiutil create -quiet -volname "$APP_NAME" -srcfolder "$STAGE" -ov -format UDZO "$DMG"
codesign --force --sign "$SIGN_IDENTITY" "$DMG" || true
echo "✓ built $DMG"

if [ "${1:-}" = "--install" ]; then
  rm -rf "/Applications/$APP_NAME.app"
  cp -R "$APP" "/Applications/$APP_NAME.app"
  echo "✓ installed /Applications/$APP_NAME.app"
fi
