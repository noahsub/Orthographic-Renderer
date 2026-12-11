
#!/bin/bash
set -e

APP_NAME="Orthographic Renderer"
APP_VERSION="X.Y.Z"
APP_EXECUTABLE="Orthographic Renderer"
APP_BUNDLE="$APP_NAME.app"

PUBLISH_DIR="./publish"
OUTPUT_DIR="./Install/MacOS/Output"
APP_DIR="$OUTPUT_DIR/$APP_BUNDLE"

# Create directories
mkdir -p "$APP_DIR/Contents/MacOS"
mkdir -p "$APP_DIR/Contents/Resources"

# Move application files
cp -R "$PUBLISH_DIR/." "$APP_DIR/Contents/MacOS/"

# Create application info
cat > "$APP_DIR/Contents/Info.plist" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN"
"http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleName</key>
    <string>$APP_NAME</string>
    <key>CFBundleIdentifier</key>
    <string>com.noahsub.orthographicrenderer</string>
    <key>CFBundleVersion</key>
    <string>$APP_VERSION</string>
    <key>CFBundleShortVersionString</key>
    <string>$APP_VERSION</string>
    <key>CFBundleExecutable</key>
    <string>$APP_EXECUTABLE</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>LSMinimumSystemVersion</key>
    <string>12.0</string>
</dict>
</plist>
EOF

# Create DMG
mkdir -p "$OUTPUT_DIR/DMG"
cp -R "$APP_DIR" "$OUTPUT_DIR/DMG/"
ln -s /Applications "$OUTPUT_DIR/DMG/Applications"

hdiutil create \
    -volname "$APP_NAME" \
    -srcfolder "$OUTPUT_DIR/DMG" \
    -ov \
    -format UDZO \
    "$OUTPUT_DIR/orthographic-renderer-installer_${APP_VERSION}_macOS_arm64.dmg"

# Output
echo "Installer created successfully."
