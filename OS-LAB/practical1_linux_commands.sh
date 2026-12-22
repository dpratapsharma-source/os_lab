#!/bin/bash

echo "===== PRACTICAL 1: LINUX COMMANDS ====="

# 1. Display manual
echo "1. Manual command"
man ls

# 2. Present working directory
echo "2. Present working directory"
pwd

# 3. List files and directories
echo "3. List files"
ls
ls -l
ls -a

# 4. Change directory
echo "4. Change directory"
cd ~

# 5. Create directory
echo "5. Create directory"
mkdir -p OS_Demo
ls

# 6. Create and remove directory
echo "6. Directory operations"
mkdir EmptyFolder
rmdir EmptyFolder

# 7. Create files
echo "7. Create files"
touch file1.txt file2.txt

# 8. Copy file
echo "8. Copy file"
echo "Welcome to Operating Systems Lab" > file1.txt
cp file1.txt file2.txt

# 9. Move and rename file
echo "9. Move and rename file"
mv file2.txt renamed_file.txt

# 10. Display file contents
echo "10. Display file contents"
cat file1.txt

# 11. Display using more
echo "11. More command"
more file1.txt

# 12. Display first lines
echo "12. Head command"
head -n 2 file1.txt

# 13. Display last lines
echo "13. Tail command"
tail -n 2 file1.txt

# 14. Remove file
echo "14. Remove file"
rm renamed_file.txt

echo "===== PRACTICAL 1 TASK 1 COMPLETED ====="