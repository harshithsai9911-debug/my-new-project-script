#!/bin/bash
read -p "Enter a non-negative integer: " n
if ! [[ $n =~ ^[0-9]+$ ]]; then echo "Invalid input"; exit 1; fi
sum=0
until [ "$n" -eq 0 ]; do
  sum=$(( sum + n % 10 ))
  n=$(( n / 10 ))
done
echo "Sum of digits: $sum"
