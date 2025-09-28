# human-friendly sizes:
du -ah . 2>/dev/null | sort -hr | head -n 5

# exact byte-sizes (safe for sorting and spaces in names):
find . -type f -print0 | xargs -0 du -b 2>/dev/null | sort -nr | head -n 5
