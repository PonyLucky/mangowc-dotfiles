#!/usr/bin/sh

SCREENSHOT_DIR=~/Pictures/Screenshots
mkdir -p "$SCREENSHOT_DIR"

# Take a screenshot, save it to a file, copy the file to the clipboard
FILE_NAME="$(date -u +'%Y-%m-%d_%H-%M-%S').png"
grim -g "$(slurp)" "$SCREENSHOT_DIR/$FILE_NAME"
wl-copy < "$SCREENSHOT_DIR/$FILE_NAME"

# Notify the user
notify-send "Screenshot saved as $FILE_NAME"

