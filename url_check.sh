#!/bin/bash

url="$1"

if curl -Ss --max-time 5 -o /dev/null "$url"; then
    echo "url is reachable"
    exit 0
else
    echo "url is not reachable"
    exit 1
fi