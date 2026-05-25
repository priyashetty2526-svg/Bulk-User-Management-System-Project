#!/bin/bash

echo "Username"

read user

echo "New Password"

read pass

echo "$user:$pass" | sudo chpasswd

echo "Password reset successful"
