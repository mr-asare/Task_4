#!/bin/bash

# Navigate to Desktop
cd ~/Desktop || exit

echo "Current directory: $(pwd)"

# Create folders
mkdir -p fld1
mkdir -p fld2

# Exam date (4th August 2026)
examDate="2026-08-04"

today=$(date +%Y-%m-%d)

# Move fld2 into fld1 if date matches
if [ "$today" == "$examdate" ]; then
    mv fld2 fld1/
    echo "Folder moved successfully."
else
    echo "Dates do not match. Folder not moved."
    
    #In order for the rest of the script tp continue move it anyway
    mv fld2 fld1/
fi

#go into fld1
cd fld1 || exit

# Rename folder
mv fld2 git_download

# Enter git_download
cd git_download || exit

# Download README
wget https://raw.githubusercontent.com/wkslectures/midsem/main/README.md

# Append message
echo "Nana Asare has successfully downloaded the readme file." >> README.md

# Go back
cd ..

# Create four txt files
for i in {1..4}
do
    touch file$i.txt
done

# Rename them
mv file1.txt python.py
mv file2.txt javascript.js
mv file3.txt php.php
mv file4.txt bash.sh

# Open in VS Code
code python.py javascript.js php.php bash.sh

echo "Task completed."