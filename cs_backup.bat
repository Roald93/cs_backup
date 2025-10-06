mkdir "D:\path\logs"
robocopy "C:\source\path\mapname_folder" "D:\destination\path\mapname_folder" /E /R:3 /W:5 /LOG:"D:\path\logs\mapname_backup_log.txt"