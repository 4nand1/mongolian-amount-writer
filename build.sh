#!/bin/sh
# Builds Usgeer.app (ad-hoc signed) without Xcode.
set -e
cd "$(dirname "$0")"
swift build -c release
rm -rf Usgeer.app
mkdir -p Usgeer.app/Contents/MacOS
cp "$(swift build -c release --show-bin-path)/Usgeer" Usgeer.app/Contents/MacOS/Usgeer
cat > Usgeer.app/Contents/Info.plist <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleIdentifier</key><string>io.github.4nand1.usgeer</string>
<key>CFBundleName</key><string>Usgeer</string>
<key>CFBundleExecutable</key><string>Usgeer</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>0.1.0</string>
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
