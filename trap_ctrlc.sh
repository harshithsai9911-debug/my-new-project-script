#!/bin/bash
trap 'echo -e "\nTermination not allowed, press q to quit."' SIGINT
while true; do
  read -p "Type q to quit: " ans
  if [ "$ans" = "q" ]; then echo "Exiting..."; break; fi
done
