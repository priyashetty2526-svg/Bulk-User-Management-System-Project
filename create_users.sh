
#!/bin/bash

FILE="users.txt"

if [ ! -f "$FILE" ]
then
echo "Users file not found"

exit 1

fi

while read username password

do

if [ ${#password} -lt 6 ]
then

echo "Weak password for $username"

continue

fi

if id "$username" &>/dev/null

then

echo "$username already exists"

else

sudo useradd -m "$username"

echo "$username:$password" | sudo chpasswd

echo "Created user: $username"

echo "$(date): User $username created" >> user_log.txt

fi

done < "$FILE"

echo "Bulk creation completed"
