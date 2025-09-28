#!/bin/bash
read -p "Enter integer (>=2): " n
if ! [[ $n =~ ^[0-9]+$ ]] || [ "$n" -lt 2 ]; then
  echo "Please enter an integer >= 2."
  exit 1
fi
isprime=1
for ((i=2; i*i<=n; i++)); do
  if (( n % i == 0 )); then
    isprime=0
    break
  fi
done
if [ $isprime -eq 1 ]; then echo "$n is prime"; else echo "$n is not prime"; fi
