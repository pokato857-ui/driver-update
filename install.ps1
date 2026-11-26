# Driver Pulse quick install: downloads the latest build and starts it.
# Usage:  irm https://raw.githubusercontent.com/pokato857-ui/driver-pulse/main/install.ps1 | iex
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$repo = 'pokato857-ui/driver-pulse'

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$dir = Join-Path $env:LOCALAPPDATA 'DriverPulse'
$exe = Join-Path $dir 'DriverPulse.exe'
New-Item -ItemType Directory -Force $dir | Out-Null

Get-Process DriverPulse -ErrorAction SilentlyContinue | Stop-Process -Force

Write-Host 'Downloading Driver Pulse...'
Invoke-WebRequest "https://github.com/$repo/releases/latest/download/DriverPulse.exe" -OutFile $exe -UseBasicParsing

Write-Host 'Starting...'
Start-Process $exe
