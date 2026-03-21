#!/bin/bash
set -e

SOURCE="$HOME/Desktop/devdevdev/shiopan"
TARGET="$HOME/quartz/content"

rm -rf "$TARGET"
mkdir -p "$TARGET"
rsync -av --delete "$SOURCE/" "$TARGET/"

npx quartz sync