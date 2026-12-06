#!/usr/bin/env bash
# Made by Lucifer
# Telegram: @LuciferXFighter
# find-duplicates
# Problem: duplicate files are silently eating your disk space.
# This script finds files with identical content (by MD5 hash) under
# a directory and prints them grouped together, with how many copies
# of each file exist. It only lists them — it never deletes anything.
#
# Usage:
#   ./find-dups.sh [directory]
#   ./find-dups.sh ~/Pictures

set -euo pipefail

DIR="${1:-.}"

if [ ! -d "$DIR" ]; then
    echo "Directory not found: $DIR"
    exit 1
fi

TMPFILE=$(mktemp)
trap 'rm -f "$TMPFILE"' EXIT

echo "Scanning $DIR for duplicate files ..."
find "$DIR" -type f -print0 2>/dev/null | xargs -0 md5sum 2>/dev/null | sort > "$TMPFILE"

COUNT=$(awk '{print $1}' "$TMPFILE" | uniq -d | wc -l)

if [ "$COUNT" -eq 0 ]; then
    echo "No duplicate files found in $DIR"
    exit 0
fi

echo
echo "Found $COUNT groups of duplicate files:"
echo
awk '{
    hash = $1
    $1 = ""
    sub(/^ /, "")
    count[hash]++
    files[hash] = files[hash] "\n  " $0
}
END {
    for (h in count) {
        if (count[h] > 1) {
            print "--- " count[h] " copies (md5 " h ") ---" files[h]
            print ""
        }
    }
}' "$TMPFILE"

echo "Review the groups above and delete the copies you do not need."
