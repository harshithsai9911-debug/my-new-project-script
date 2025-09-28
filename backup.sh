#!/bin/bash
src=~/practice_ws2
dest=~/backup_$(date +%Y%m%d_%H%M%S).tar.gz
tar -czf $dest $src
echo "Backup created at $dest"
