
#!/bin/bash

echo "===== DELETE MENU ====="

echo "1. Delete single user"
echo "2. Delete multiple users"
echo "3. Delete users by starting letter"

read choice

case $choice in

1)

echo "Enter username"

read user

echo "$user" >> delete_backup.txt

sudo userdel -r "$user"

echo "$user deleted"

;;

2)

echo "Enter file name"

read file

while read user
do

echo "$user" >> delete_backup.txt

sudo userdel -r "$user"

echo "$user deleted"

done < "$file"

;;

3)

echo "Enter starting letter"

read letter

for user in $(cut -d: -f1 /etc/passwd)

do

if [[ $user == $letter* ]]
then

sudo userdel -r "$user"

echo "$user deleted"

fi

done

;;

*)

echo "Invalid"

;;

esac
