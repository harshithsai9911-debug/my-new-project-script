#!/bin/bash
while true; do
  echo
  echo "1) Show date"
  echo "2) List files (long)"
  echo "3) Show current directory"
  echo "4) Exit"
  read -p "Choose [1-4]: " opt
  case $opt in
    1) date ;;
    2) ls -al ;;
    3) pwd ;;
    4) echo "Goodbye"; break ;;
    *) echo "Invalid choice" ;;
  esac
done
