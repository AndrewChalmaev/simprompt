Simple coloured unix-like pwsh prompt v.0.989 (c)2026 andr.ch@gmail.com

PowerShell should be run with -NoLogo parameter

Linux: remove original link /bin/pwsh, create the script /bin/pwsh containing:

  #!/bin/sh
  
  /opt/microsoft/powershell/7/pwsh -NoLogo $@
  
  
and make it executable:

  sudo chmod +x /bin/pwsh
  
Windows: to use pwsh in the SSH session, create the batch file
c:\Program Files\PowerShell\7\pwsh.bat containing:

  @echo off

  for Powershell 7.7.1 / Microsoft Store:
  
  "c:\Program Files\WindowsApps\Microsoft.PowerShell_7.7.1.0_x64__8wekyb3d8bbwe\pwsh.exe" -NoLogo %*

  PowerShell < 7.7.1 / non Microsoft Store:
  
  "c:\Program Files\PowerShell\7\pwsh.exe" -NoLogo %*

and add the following registry parameter (REG_SZ):

  HKEY_LOCAL_MACHINE\SOFTWARE\OpenSSH\DefaultShell=c:\Program Files\PowerShell\7\pwsh.bat

/functions: fish shell functions (aliases)

config.fish: fish shell greeting string

function up:

  on Linux: "sudo dnf up" or "sudo apt update -y && sudo apt upgrade -y && sudo apt autoremove"

  on Windows: "sudo get-WindowsUpdate -AcceptAll -Install -IgnoreReboot"
