#!/bin/bash
echo "Enter 4 numbers separated by space:"
read a b c d
max=$a
for x in $b $c $d; do
  if (( x > max )); then max=$x; fi
done
echo "Largest is: $max"
