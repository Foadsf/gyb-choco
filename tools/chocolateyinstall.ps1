$ErrorActionPreference = 'Stop'

$packageName = 'gyb'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

# Upstream release (Windows x86_64 zip)
$version = '1.95'
$url = "https://github.com/GAM-team/got-your-back/releases/download/v$version/gyb-$version-windows-x86_64.zip"
$checksum = 'D98D9A6ED48B66CF78269165D9DC027D7DDCCBA5DC9635962CC2A406924B841C'  # SHA256

# Unzip directly into toolsDir (ZIP already contains a 'gyb' folder)
Install-ChocolateyZipPackage `
    -PackageName   $packageName `
    -Url           $url `
    -UnzipLocation $toolsDir `
    -Checksum      $checksum `
    -ChecksumType  'sha256'

# Add to PATH for all users
Install-ChocolateyPath $toolsDir 'Machine'

# Create shim for gyb.exe (inside the extracted 'gyb' folder)
$exePath = Join-Path $toolsDir 'gyb\gyb.exe'
Install-BinFile -Name 'gyb' -Path $exePath
