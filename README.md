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
Add a new line to add more entries for copying files.
```bat
robocopy "C:\source\path\mapname_folder" "D:\destination\path\mapname_folder" /E /R:3 /W:5 /LOG:"D:\path\logs\mapname_backup_log.txt"
```

## 2. Task Scheduler
Run the script when logging into your computer (with a 15 minute delay so the cloud can be synced) and every following hour: 

1. Open Task Scheduler (Win + R → taskschd.msc).
2. Click Create Task…
3. Under the General tab:
    - Name your task (e.g., CS2_Backups).
    - Check Run only when user is logged on (or adjust as needed).
4. Under the Triggers tab:
    - Click New…
    - Set Begin the task: At log on
    - Delay task for: 15 minutes
    - Check Repeat task every: 1 hour (duration: Indefinitely).
5. Under the Actions tab:
- Click New…
- Action: Start a program
- Program/script: Browse to your .bat file.
- (Optional) Adjust settings under Conditions and Settings as desired (e.g., allow task to run on battery or wake the computer).
6. Click OK to save the task.