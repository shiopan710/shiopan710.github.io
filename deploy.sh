#!/bin/bash
set -e

SOURCE="$HOME/Desktop/devdevdev/shiopan"
TARGET="$HOME/quartz/content"

rm -rf "$TARGET"
mkdir -p "$TARGET"
rsync -av --delete --exclude ".obsidian" --exclude ".DS_Store" "$SOURCE/" "$TARGET/"

cd "$HOME/quartz"

git add .
git commit -m "Update site content" || echo "No changes to commit"
git push