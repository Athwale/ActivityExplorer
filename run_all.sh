#!/bin/bash

echo "Start"
for a in $(cat activity_report.txt); do
    PKG=$(echo "$a" | awk -F":" '{ print $1 }')
    ACT=$(echo "$a" | awk -F":" '{ print $2 }')
    echo "Trying: $PKG - $ACT"  
    adb shell am start -n "$PKG"/"$ACT"
    read -rsn1 -p "Press y to mark, n to continue..." VAR
    echo "$VAR"
    if [ $VAR == "y" ]; then
        echo "$PKG/$ACT" >> runnable.txt
    else
        echo "$PKG/$ACT" >> not_useful.txt 
    fi
    echo
done
