# Simple coloured unix-like pwsh prompt v.0.989 (c)2026 andr.ch@gmail.com
#
# PowerShell should be run with -NoLogo parameter
# Linux: remove original link /bin/pwsh, create the script /bin/pwsh containing:
#   #!/bin/sh
#   /opt/microsoft/powershell/7/pwsh -NoLogo $@
# and make it executable:
#   sudo chmod +x /bin/pwsh

# Windows: to use pwsh in the SSH session, create the batch file
# c:\Program Files\PowerShell\7\pwsh.bat containing:
#   @echo off
#   for Powershell 7.7.1 / Microsoft Store:
#   "c:\Program Files\WindowsApps\Microsoft.PowerShell_7.7.1.0_x64__8wekyb3d8bbwe\pwsh.exe" -NoLogo %*
#   PowerShell < 7.7.1 / non Microsoft Store:
#   "c:\Program Files\PowerShell\7\pwsh.exe" -NoLogo %*
# and add the following registry parameter (REG_SZ):
#   HKEY_LOCAL_MACHINE\SOFTWARE\OpenSSH\DefaultShell=c:\Program Files\PowerShell\7\pwsh.bat
#

# Check if shell is interactive
#$non_interactive = '-command', '-c', '-encodedcommand', '-e', '-ec', '-file', '-f'
#if ([Environment]::GetCommandLineArgs() | Where-Object -FilterScript {$PSItem -in $non_interactive}) {
# commands for non-interactive use
#  exit
#}

# 0. Aliases
New-Alias -Name   ll -Value Get-ChildItem
New-Alias -Name   s  -Value Start-Process

if ($([Environment]::OSVersion.Platform) -eq "Unix") {

# Linux aliases
  New-Alias -Name control -Value systemsettings
  function        down      {shutdown now}
  function        excel     {$Env:QT_QPA_PLATFORM="xcb"; kstart -- libreoffice --calc --nologo}
  function        ping      {grc ping $args}
  function        tb        {nc termbin.com 9999 | xsel -b}
  function        up        {if (which dnf) {sudo dnf up --refresh -y}
                            else {sudo apt update -y && sudo apt upgrade -y && sudo apt autoremove -y}}
  function        word      {$Env:QT_QPA_PLATFORM="xcb"; kstart -- libreoffice --writer --nologo}
  function        vb        {sudo chown andrew:andrew /dev/sd*
                            ls -l /dev/sd*
                            kstart VirtualBox $args 2>/dev/null}
  function        xs        {xsel -b}
} else {

# Windows aliases
  Remove-Item Alias:ps
  New-Alias -Name df -Value Get-PSDrive
  function        down      {shutdown -s -t 0}
  function        excel     {(New-Object -ComObject excel.application).Visible = $True}
  function        ps        {Get-Process -IncludeUserName}
  function        reboot    {shutdown -r -t 0}
  function        up        {sudo get-WindowsUpdate -AcceptAll -Install -IgnoreReboot}
  function        word      {(New-Object -ComObject word.application).Visible = $True}
  New-Alias -Name xs -Value Set-Clipboard
}

# 1. Greeting at the start of session
$D=(Get-Date)
$S=(pwsh --version)

if ($([Environment]::OSVersion.Platform) -eq "Unix") {
  $C="Green"
  $O=(uname -sr)
  $M=(free --mega | tail -n 2 | head -n 1 | awk '{print $7}')
} else {
  $C="Cyan"
  $O="$(cmd /c ver)".Trim().Replace("[Version ","").Replace("]","")
  $M="$(((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory / 1024))".Split('.')[0]
}
write-host $D"  " -ForegroundColor White -NoNewline
write-host $O"  " -ForegroundColor $C -NoNewline
write-host $S"  " -ForegroundColor Gray -NoNewline
write-host $M"M" -ForegroundColor White

# 2. Prompt
function Global:prompt {
  if ($([Environment]::OSVersion.Platform) -eq "Unix") {
    $U=$Env:USER
    if ($U -eq "root") { $C="Red" }
    $N=$Env:HOSTNAME
    if ($N -eq $Null) { $N=$(hostname) }
    $H=$Env:HOME
  } else {
    $U=$Env:USERNAME
    if (($U -eq "Administrator") -Or ($U -eq "Администратор")) { $C="Magenta" }
    $N=$Env:COMPUTERNAME
    $H=$Env:HOMEDRIVE+$Env:HOMEPATH
  }
  write-host $U -ForegroundColor $C -NoNewline
  write-host "@$N " -ForegroundColor White -NoNewline
  write-host "$PWD".Replace($H,"~") -ForegroundColor Green -NoNewline
  write-host ">" -ForegroundColor White -NoNewline
  return " "
}

# Chocolatey profile
#$ChocolateyProfile = "$env:ChocolateyInstall\helpers\chocolateyProfile.psm1"
#if (Test-Path($ChocolateyProfile)) { Import-Module "$ChocolateyProfile" }

#atuin init powershell --disable-up-arrow | Out-String | Invoke-Expression
