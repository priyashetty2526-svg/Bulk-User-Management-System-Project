
#!/bin/bash

echo "===== USER REPORT =====" > report.txt

echo "Generated: $(date)" >> report.txt

echo "Users in input file: $(wc -l < users.txt)" >> report.txt

echo "Log entries: $(wc -l < user_log.txt)" >> report.txt

echo "Report Generated"
