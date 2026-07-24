#!/bin/bash

# Create app directory structure
mkdir -p tututodo.app/Contents/MacOS

# Compile Swift code into app binary
swiftc main.swift -o tututodo.app/Contents/MacOS/tututodo -framework AppKit -framework Foundation

# Create Info.plist for macOS app bundle
cat << 'EOF' > tututodo.app/Contents/Info.plist
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key>
    <string>tututodo</string>
    <key>CFBundleIdentifier</key>
    <string>com.user.tututodo</string>
    <key>CFBundleName</key>
    <string>tututodo</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>LSUIElement</key>
    <true/>
</dict>
</plist>
EOF

chmod +x tututodo.app/Contents/MacOS/tututodo
echo "Built tututodo.app successfully!"
open tututodo.app
