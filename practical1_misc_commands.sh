#!/bin/bash

echo "===== PRACTICAL 1: MISCELLANEOUS COMMANDS ====="

# 1. Display date
echo "1. DATE COMMAND"
date

# 2. Display calendar
echo "2. CALENDAR COMMAND"
if command -v cal >/dev/null 2>&1
then
    cal
else
    echo "cal command is not installed"
fi

# 3. Display logged-in users
echo "3. WHO COMMAND"
who

# 4. Display current username
echo "4. WHOAMI COMMAND"
whoami

# 5. Display messages
echo "5. ECHO COMMAND"
echo "Welcome to Operating Systems Lab"

# 6. Clear screen
echo "6. CLEAR COMMAND"
echo "Clear command clears the terminal screen."
# Run clear separately in the terminal

# 7. Display command history
echo "7. HISTORY COMMAND"
history

# 8. Create sample files
echo "8. CREATING SAMPLE FILES"
echo -e "Mango\nApple\nOrange\nBanana\nApple" > fruits.txt

echo -e "Ravi CSE\nPriya AIML\nRahul CSE\nAnjali ECE\nKiran AIML" > students.txt

# 9. Word count
echo "9. WC COMMAND"
wc fruits.txt
wc -l fruits.txt
wc -w fruits.txt
wc -c fruits.txt

# 10. Sorting
echo "10. SORT COMMAND"
sort fruits.txt

echo "Descending order:"
sort -r fruits.txt

echo "Unique values:"
sort -u fruits.txt

# 11. Searching using grep
echo "11. GREP COMMAND"
grep "CSE" students.txt

echo "With line numbers:"
grep -n "CSE" students.txt

echo "Count matching lines:"
grep -c "CSE" students.txt

# 12. Finding files
echo "12. FIND COMMAND"
find . -name "*.txt"

# 13. Output redirection
echo "13. OUTPUT REDIRECTION"
date > output.txt
whoami >> output.txt
pwd >> output.txt
cat output.txt

# 14. Pipes
echo "14. PIPE COMMAND"
ls | wc -l

echo "Sorted fruit names:"
cat fruits.txt | sort

echo "CSE students:"
cat students.txt | grep "CSE"

# 15. Multiple pipes
echo "15. MULTIPLE PIPES"
cat fruits.txt | sort -u | head -n 3

# 16. Pipe with output redirection
echo "16. PIPE WITH REDIRECTION"
cat students.txt | grep "CSE" > cse_students.txt
cat cse_students.txt

echo "===== PRACTICAL 1 TASK 2 COMPLETED ====="