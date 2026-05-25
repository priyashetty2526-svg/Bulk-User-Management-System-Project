
#!/bin/bash

echo "===== LOGIN HISTORY ====="

result=$(who)

if [ -z "$result" ]

then

echo "Current User: $(whoami)"

echo "Login Time: $(date)"

else

echo "$result"

fi
