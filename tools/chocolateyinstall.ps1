$ErrorActionPreference = 'Stop'

$packageName = 'gyb'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

# URL of the latest release (Windows x86_64 zip)
$version = '1.95'
$url = "https://github.com/GAM-team/got-your-back/releases/download/v$version/gyb-$version-windows-x86_64.zip"

$zipPath = Join-Path $toolsDir "gyb.zip"
$installDir = Join-Path $toolsDir "gyb"

# Download and extract
Get-ChocolateyWebFile -PackageName $packageName -FileFullPath $zipPath -Url $url
Get-ChocolateyUnzip -FileFullPath $zipPath -Destination $installDir

# Add to PATH
Install-ChocolateyPath "$installDir" 'Machine'

# Create shim for gyb.exe
$exePath = Join-Path $installDir "gyb.exe"
Install-BinFile -Name "gyb" -Path $exePath
