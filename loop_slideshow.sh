#!/bin/bash
# Plays every video, image and PDF in the BROADCAST folder, in order, in a loop.
DIR="$HOME/BROADCAST"
TIME_IMAGEM=10   # seconds each image stays on screen
TIME_PDF=15      # seconds each PDF stays on screen

unclutter -idle 0 &

while true; do
  find "$DIR" -type f | sort | while read -r FILE; do
    EXT="${FILE##*.}"
    EXT="${EXT,,}"
    case "$EXT" in
      mp4|mkv|avi)
        mpv --fs --really-quiet "$FILE"
        ;;
      jpg|jpeg|png)
        feh --fullscreen --auto-zoom --hide-pointer "$FILE" &
        PID=$!
        sleep "$TIME_IMAGEM"
        kill "$PID"
        ;;
      pdf)
        evince -s "$FILE" &
        PID=$!
        sleep "$TIME_PDF"
        kill "$PID"
        ;;
    esac
  done
done
