# Driver Update quick install: downloads the latest build and starts it.
# Usage:  irm https://raw.githubusercontent.com/pokato857-ui/driver-update/main/install.ps1 | iex
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$repo = 'pokato857-ui/driver-update'

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$dir = Join-Path $env:LOCALAPPDATA 'DriverUpdate'
$exe = Join-Path $dir 'DriverUpdate.exe'
New-Item -ItemType Directory -Force $dir | Out-Null

Get-Process DriverUpdate -ErrorAction SilentlyContinue | Stop-Process -Force

Write-Host 'Downloading Driver Update...'
Invoke-WebRequest "https://github.com/$repo/releases/latest/download/DriverUpdate.exe" -OutFile $exe -UseBasicParsing

Write-Host 'Starting...'
Start-Process $exe
