#!/bin/sh
# Builds Usgeer.app (ad-hoc signed) without Xcode.
set -e
cd "$(dirname "$0")"
# Universal: Apple silicon and Intel.
for arch in arm64 x86_64; do swift build -c release --triple "$arch-apple-macosx13.0"; done
rm -rf Usgeer.app
mkdir -p Usgeer.app/Contents/MacOS Usgeer.app/Contents/Resources
cp AppIcon.icns Usgeer.app/Contents/Resources/
lipo -create -output Usgeer.app/Contents/MacOS/Usgeer \
    .build/arm64-apple-macosx/release/Usgeer .build/x86_64-apple-macosx/release/Usgeer
cat > Usgeer.app/Contents/Info.plist <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleIdentifier</key><string>io.github.4nand1.usgeer</string>
<key>CFBundleIconFile</key><string>AppIcon</string>
<key>CFBundleName</key><string>Usgeer</string>
<key>CFBundleExecutable</key><string>Usgeer</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>0.2.0</string>
<key>LSMinimumSystemVersion</key><string>13.0</string>
<key>LSUIElement</key><true/>
<key>NSServices</key><array><dict>
<key>NSMenuItem</key><dict><key>default</key><string>Дүнг үсгээр бичих</string></dict>
<key>NSMessage</key><string>spell</string>
<key>NSPortName</key><string>Usgeer</string>
<key>NSSendTypes</key><array><string>NSStringPboardType</string></array>
<key>NSReturnTypes</key><array><string>NSStringPboardType</string></array>
</dict></array>
</dict></plist>
PLIST
codesign --force -s - Usgeer.app
echo "Built Usgeer.app"
