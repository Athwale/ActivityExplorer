#!/bin/bash

echo "Start"
for a in $(cat runnable.txt); do
    PKG=$(echo "$a" | awk -F"/" '{ print $1 }')
    ACT=$(echo "$a" | awk -F"/" '{ print $2 }')
    echo "Trying: $PKG - $ACT"  
    adb shell am start -n "$PKG"/"$ACT"
    read -rsn1 -p "Press n to continue..." VAR
    echo "$VAR"
    echo
done
