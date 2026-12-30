@echo off
title ACCD Setup
echo Installing ACCD...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$url='https://muse.ai/s/accd-cxe79xkcxoxf6bg/ZWB6aDtrW6NKQICIz9lu26P3ZtZ8UkyTlUCauiOBxYw'; $chrome='C:\Program Files\Google\Chrome\Application\chrome.exe'; if(-not (Test-Path $chrome)){$chrome='C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe'}; $ws=New-Object -ComObject WScript.Shell; foreach($d in @([Environment]::GetFolderPath('Desktop'),'C:\Users\Public\Desktop')){ try{ if(-not (Test-Path $d)){New-Item -ItemType Directory -Path $d -Force | Out-Null}; $lnk=$ws.CreateShortcut((Join-Path $d 'ACCD.lnk')); $lnk.TargetPath=$chrome; $lnk.Arguments='--app='+$url; $lnk.Description='ACCD - Multiplayer 3D Horror'; $lnk.Save(); break }catch{} }; Start-Process $chrome ('--app='+$url)"
echo Done! ACCD shortcut is on your desktop.
pause
