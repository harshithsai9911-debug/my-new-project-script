#!/usr/bin/env bash
set -euo pipefail

# Usage: ./largest_files.sh [directory] [count]
# Examples:
#   ./largest_files.sh            -> top 5 files in current dir
#   ./largest_files.sh /var/log 3 -> top 3 files in /var/log

DIR="${1:-.}"
COUNT="${2:-5}"

if [ ! -d "$DIR" ]; then
  echo "Error: '$DIR' is not a directory" >&2
  exit 1
fi

# Find files, print "size<TAB>path", sort by size (numeric, descending),
# take top $COUNT, then convert bytes to human readable and print.
# (Uses find -printf which works on GNU find (Ubuntu).)
find "$DIR" -type f -printf '%s\t%p\n' 2>/dev/null \
  | sort -nr -k1,1 \
  | head -n "$COUNT" \
  | while IFS=$'\t' read -r bytes path; do
      human=$(numfmt --to=iec --suffix=B "$bytes" 2>/dev/null || printf "%sB" "$bytes")
      printf "%10s\t%s\n" "$human" "$path"
    done
