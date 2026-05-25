#!/bin/bash

count=0

for user in harshi alice john tom

do

if id "$user" &>/dev/null

then

count=$((count+1))

fi

done

echo "Active users: $count"
