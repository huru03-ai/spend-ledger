#!/bin/sh
# Stamp a new app version so open apps reload to the newest screen.
cd "$(dirname "$0")"
V=$(TZ=Asia/Seoul date +%m%d.%H%M)
sed -i "s/const APPV='[^']*'/const APPV='$V'/" web/index.html
echo "$V" > web/version.txt
echo "$V"
