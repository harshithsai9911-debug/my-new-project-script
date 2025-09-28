#!/bin/bash
read -p "Enter marks (0-100): " marks
if ! [[ $marks =~ ^[0-9]+$ ]] || [ "$marks" -lt 0 ] || [ "$marks" -gt 100 ]; then
  echo "Invalid marks"
  exit 1
fi

if [ "$marks" -ge 90 ]; then
  grade="A"
elif [ "$marks" -ge 75 ]; then
  grade="B"
elif [ "$marks" -ge 50 ]; then
  grade="C"
else
  grade="Fail"
fi

echo "Marks: $marks → Grade: $grade"
