# 1. Create a sample file
echo "1. Creating sample file"
touch permission_demo.txt
echo "Operating Systems Lab" > permission_demo.txt

# 2. Display file permissions
echo "2. Displaying file permissions"
ls -l permission_demo.txt

# 3. Change permissions using symbolic method
echo "3. Symbolic chmod"
chmod u+x permission_demo.txt
ls -l permission_demo.txt

chmod g+w permission_demo.txt
ls -l permission_demo.txt

chmod o-r permission_demo.txt
ls -l permission_demo.txt

# 4. Change permissions using octal method
echo "4. Octal chmod"
chmod 755 permission_demo.txt
ls -l permission_demo.txt

chmod 644 permission_demo.txt
ls -l permission_demo.txt

# 5. Change ownership
echo "5. CHOWN COMMAND"
sudo chown "$USER":"$(id -gn)" permission_demo.txt
ls -l permission_demo.txt

# 6. Display default permission mask
echo "6. UMASK COMMAND"
umask

# 7. Change permission mask
echo "Changing umask to 022"
umask 022
umask

# 8. Create a file to verify default permissions
touch umask_demo.txt
ls -l umask_demo.txt

echo "===== PRACTICAL 2 TASK 1 COMPLETED ====="




#!/bin/bash