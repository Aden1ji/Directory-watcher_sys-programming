Directory Watcher – Bash Script
Overview

This project is a real time directory monitoring script built in Bash.
It tracks and logs file system events such as:

Creation of files

Modification of files

Deletion of files

Moving or renaming of files

The script uses the Linux utility inotifywait to continuously watch a selected directory and record all detected changes into a log file.

Requirements

Before running the script, ensure the following are installed:

Linux / WSL environment

inotify-tools package

Install with:

sudo apt install inotify-tools

How to Run the Script

Go to the project directory:

cd ~/directory_watcher


Make the script executable:

chmod +x directory_watcher.sh


Run the watcher:

./directory_watcher.sh <directory_to_watch> <log_file>

Example
./directory_watcher.sh ~/testfolder logfile.txt

Testing

Open another terminal window and run:

cd ~/testfolder
touch test1.txt
echo "hello" >> test1.txt
rm test1.txt


These actions will appear inside your logfile.txt as:

2025-11-26 18:29:11 CREATE test1.txt (/home/ayo/testfolder/)
2025-11-26 18:29:11 MODIFY test1.txt (/home/ayo/testfolder/)
2025-11-26 18:29:11 DELETE test1.txt (/home/ayo/testfolder/)

Files Included

directory_watcher.sh — Main script

logfile.txt — Log output file

README.md — Project documentation

Notes

The watcher runs continuously until stopped using Ctrl + C

The log file grows gradually as activity happens

Make sure the directory exists before running the script

Once you’re done pasting:

Press

CTRL + O, Enter,
then CTRL + X
