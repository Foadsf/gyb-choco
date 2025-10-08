$packageName = 'gyb'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$installDir = Join-Path $toolsDir "gyb"

# Remove shim
Uninstall-BinFile -Name "gyb" -Path (Join-Path $installDir "gyb.exe")

# Remove PATH entry
Uninstall-ChocolateyPath "$installDir" 'Machine'
