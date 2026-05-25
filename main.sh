
#!/bin/bash

GREEN='\033[0;32m'

NC='\033[0m'

while true

do

echo ""

echo -e "${GREEN}===== BULK USER MANAGEMENT SYSTEM =====${NC}"

echo "1 Create Users"

echo "2 Delete Users"

echo "3 Search User"

echo "4 View Project Users"

echo "5 Generate Report"

echo "6 Statistics"

echo "7 Export CSV"

echo "8 Reset Password"

echo "9 Login History"

echo "10 Exit"

echo ""

echo "Enter choice:"

read choice

case $choice in

1)

./create_users.sh

;;

2)

./delete_users.sh

;;

3)

./search_user.sh

;;

4)

echo "Project Users"

for user in harshi alice john tom

do

if id "$user" &>/dev/null

then

echo "$user"

fi

done

;;

5)

./report.sh

cat report.txt

;;

6)

./stats.sh

;;

7)

./export.sh

cat users_export.csv

;;

8)

./reset_password.sh

;;

9)

./login_history.sh

;;

10)

echo "Exiting..."

break

;;

*)

echo "Invalid choice"

;;

esac

done
