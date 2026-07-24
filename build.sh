#!/bin/bash

APP_NAME="tututodo"
BUILD_DIR="build"
APP_DIR="$BUILD_DIR/$APP_NAME.app"
CONTENTS_DIR="$APP_DIR/Contents"
MACOS_DIR="$CONTENTS_DIR/MacOS"

mkdir -p "$MACOS_DIR"

echo "Compiling $APP_NAME..."
swiftc main.swift -o "$MACOS_DIR/$APP_NAME" -framework AppKit -framework Foundation

chmod +x "$MACOS_DIR/$APP_NAME"

echo "Done! Built $APP_DIR"
open "$APP_DIR"
