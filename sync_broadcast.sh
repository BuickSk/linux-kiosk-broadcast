#!/bin/bash
# Downloads the broadcast files from the central repository (Google Drive here).
# Change SITE to the site where this kiosk is installed.
FROM="gdrive:BROADCAST"
SITE="GB"
LOG="/var/tmp/rclone_broadcast.log"
TARGET="$HOME/BROADCAST"

# COPY MKT Folder
rclone copy "$FROM/MKT" "$TARGET" --size-only --log-file "$LOG" --log-level INFO
# COPY SHORTS Folder
rclone copy "$FROM/SHORTS" "$TARGET" --size-only --log-file "$LOG" --log-level INFO
# COPY HR Folder
rclone copy "$FROM/HR" "$TARGET" --size-only --log-file "$LOG" --log-level INFO
# COPY TD Folder
rclone copy "$FROM/TD" "$TARGET" --size-only --log-file "$LOG" --log-level INFO
# COPY SITE Folder
rclone copy "$FROM/SITES/$SITE" "$TARGET" --size-only --log-file "$LOG" --log-level INFO
