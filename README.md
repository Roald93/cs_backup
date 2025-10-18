# CS2_Backups Automated Backup Script

This repository contains a `.bat` file that automates backing up files from your OneDrive (or any folder) to a designated backup location. It uses `robocopy` for efficient, incremental backups and logs each operation.

---

## 1. Backup Script Setup

### File: `cs_backup.bat`

The script uses `robocopy` to copy files from source to destination while preserving folder structure. It can handle multiple backup entries and logs each operation.

### Example `.bat` content:

This line creates a folder called logs to store the log files in. 
Replace the "path" to the destination where you want to store the logs.
```bat
mkdir "D:\path\logs"
```
This line copies files from a Source folder to a Destination folder and gives it 3 tries and waits 5 seconds each try and writes a log.
Replace the 'source', 'destination' and 'log' path & filenames.
Copy paste on the line on a new line to add more entries for copying files.
```bat
robocopy "C:\source\path\mapname_folder" "D:\destination\path\mapname_folder" /E /R:3 /W:5 /LOG:"D:\path\logs\mapname_backup_log.txt"
```

## 2. RunHidden.vbs
We need to adjust the path in the RunHidden.vbs file to the location of the cs_backup.bat file. 
This script will be scheduled in Task Scheduler to run the cs_backup.bat script silently on the background.

## 3. OneDrive
In case of OneDrive: Before you begin, make sure the files are available offline.
- RMB on the folder on OneDrive on your file system and "Always keep on this device". 

## 4. Task Scheduler
Run the script on repeat when logging into your computer (with a delay so the cloud can be synced).
Refer to the RunHidden.vbs script to silently call the cs_backup.bat script on the background.

1. Click Create Task…
2. Under the General tab:
    - Name your task
    - Check Run only when user is logged on (or adjust as needed).
    - Check 'Hidden' to run the script on the background
    - (Optional) Configure for: <a specific Windows version>
3. Under the Triggers tab:
    - Click New…
    - Set 'Begin the task': At log on
    - Delay task for: 15 minutes (or adjust as needed)
    - Repeat task every: 15 minutes (or adjust as needed)
        for a duration of: indefinitely
4. Under the Actions tab:
    - Click New…
    - Action: Start a program
    - Program/script: wscript.exe
    - Add arguments: path to your .vbs file
6. Click OK to save the task.    