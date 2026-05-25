#!/bin/bash

echo "Enter username"

read user

if id "$user" &>/dev/null
then

echo "User exists"

id "$user"

else

echo "User not found"

fi
