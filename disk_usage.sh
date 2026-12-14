#!/bin/bash

set -x
threshold="$1"
usage=$(df -h "$HOME" | awk 'NR==2 {print $5}' | tr -d '%')
if [  "$usage" -gt "$threshold" ]; then
   echo "high usage"
else
   echo "low usage"
fi