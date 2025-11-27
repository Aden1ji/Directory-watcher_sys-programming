Directory Watcher – Bash Script






A lightweight real time directory monitoring tool built using Bash and the Linux utility inotifywait.
This script allows you to automatically detect and log:

creation of files

modification of files

deletion of files

moving or renaming of files

Perfect for automation, debugging, system monitoring, or learning low-level file system events. :tada:

:gear: Requirements

Linux or WSL environment

inotify-tools installed

Bash shell

Install requirements with:

sudo apt install inotify-tools

:open_file_folder: File Structure
directory_watcher/
├── directory_watcher.sh
├── logfile.txt
└── README.md

:rocket: Quick Setup
Create a folder (if needed)
mkdir directory_watcher; cd directory_watcher

Make the script executable
chmod +x directory_watcher.sh

Run the watcher
./directory_watcher.sh <directory_to_watch> <log_file>

Example:
./directory_watcher.sh ~/testfolder logfile.txt

:crystal_ball: Example Usage

After running the watcher in Terminal 1:

./directory_watcher.sh ~/testfolder logfile.txt


Open a second terminal and run:

cd ~/testfolder
touch test1.txt
echo "hello" >> test1.txt
rm test1.txt


Log output will look like:

2025-11-26 18:29:11 CREATE  test1.txt (/home/ayo/testfolder/)
2025-11-26 18:29:11 MODIFY  test1.txt (/home/ayo/testfolder/)
2025-11-26 18:29:11 DELETE  test1.txt (/home/ayo/testfolder/)

:mortar_board: How It Works

The script uses:

inotifywait -m -r to continuously monitor a directory

event flags such as create, delete, modify, move

a loop that captures timestamped events and appends them to a log file

This provides an always running, real time file event tracking system.

Notes

Stop the script anytime using Ctrl + C

The log file will grow as long as the script runs

Ensure the directory you want to watch exists

License

MIT License.
Feel free to modify, improve, or extend this project.
