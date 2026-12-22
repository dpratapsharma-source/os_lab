#!/bin/bash

echo "===== SHELL SCRIPT: FILE MANAGEMENT ====="

# 1. Create source directory
source="Source"
backup="Backup"

mkdir -p "$source"

# 2. Create sample files
touch "$source/file1.txt"
touch "$source/file2.txt"
touch "$source/file3.txt"
touch "$source/file4.csv"

echo "Sample files created in Source directory."

# 3. Initialize counter
count=0

# 4. Check and create backup directory
if [ ! -d "$backup" ]
then
    mkdir "$backup"
    echo "Backup directory created"
fi

# 5. Copy all text files using a loop
for file in "$source"/*.txt
do
    if [ -f "$file" ]
    then
        if cp "$file" "$backup/"
        then
            echo "Copied: $file"
            count=$((count + 1))
        fi
    fi
done

# 6. Display total files copied
echo "Total files copied: $count"

# 7. Display backup contents
echo "Files present in Backup directory:"
ls "$backup"

echo "===== FILE MANAGEMENT COMPLETED ====="
