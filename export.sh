#!/bin/bash

echo "Username" > users_export.csv

for user in harshi alice john tom

do

if id "$user" &>/dev/null

then

echo "$user" >> users_export.csv

fi

done

echo "CSV Exported"
