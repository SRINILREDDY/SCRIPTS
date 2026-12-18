#!/bin/bash

url="$1"

if ! status=$(curl -Ss --max-time 5 -o /dev/null -w "%{http_code}" "$url"); then
    echo "request failed"
    exit 1
fi

if [ "$status" = "200" ]; then
    echo "url is reachable"
    exit 0
else
    echo "url is not reachable"
    exit 2
fi