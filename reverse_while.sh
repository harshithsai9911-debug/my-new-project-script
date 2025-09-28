#!/bin/bash
read -p "Enter a non-negative integer: " n
if ! [[ $n =~ ^[0-9]+$ ]]; then echo "Not a valid integer"; exit 1; fi
rev=0
num=$n
while [ $num -gt 0 ]; do
  digit=$(( num % 10 ))
  rev=$(( rev * 10 + digit ))
  num=$(( num / 10 ))
done
echo "Reversed: $rev"
