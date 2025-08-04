@echo off
title [MØNSTR-M1ND] Supreme Cyber Cleaner by Mr. Monsif
color 0C
mode con cols=90 lines=30

echo █▀▄▀█ ▄▀█ █▀█ █▀▄▀█ █▀▀ █▄█ █▀█ █░█ █▄░█ █▀▀
echo █░▀░█ █▀█ █▄█ █░▀░█ ██▄ ░█░ █▄█ █▄█ █░▀█ ██▄
echo --------------------------------------------------------
echo [🔍] Scanning and repairing system files...
sfc /scannow

echo --------------------------------------------------------
echo [💾] Checking and repairing disk errors...
chkdsk C: /f /r /x

echo --------------------------------------------------------
echo [🧹] Deleting temporary and suspicious leftover files...
del /f /s /q %temp%\*
del /f /s /q C:\Windows\Temp\*
del /f /s /q "%UserProfile%\Recent\*"
cleanmgr /sagerun:1

echo --------------------------------------------------------
echo [🌐] Resetting full network settings...
ipconfig /flushdns
netsh winsock reset
netsh int ip reset
netsh advfirewall reset

echo --------------------------------------------------------
echo [🛡️] Running deep Windows Defender scan...
"%ProgramFiles%\Windows Defender\MpCmdRun.exe" -Scan -ScanType 2

echo --------------------------------------------------------
echo [👁️] Showing running processes and active network connections...

echo [+] Running processes (filtered):
tasklist /v | findstr /I /C:"chrome.exe" /C:"firefox.exe" /C:"cmd.exe" /C:"powershell.exe" /C:"svchost.exe"

echo.
echo [+] Active network connections:
netstat -ano | findstr :80
netstat -ano | findstr :443

echo --------------------------------------------------------
echo [✓] All actions completed successfully.
echo [!] It's recommended to RESTART your PC now.
pause
exit
