#!/bin/bash
read -p "Enter filename: " f
if [ -e "$f" ]; then
  echo "$f exists"
  [ -r "$f" ] && echo "- readable" || echo "- not readable"
  [ -w "$f" ] && echo "- writable" || echo "- not writable"
  [ -x "$f" ] && echo "- executable" || echo "- not executable"
else
  echo "$f does not exist"
fi
