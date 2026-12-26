$ErrorActionPreference = 'Stop'

$packageName = 'gyb'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$version = '1.97'

if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') {
    $url = "https://github.com/GAM-team/got-your-back/releases/download/v$version/gyb-$version-windows-arm64.zip"
    $checksum = '2C1BF94C3890B19C01A2F2681B60448B423DFEDA507867A61DE8A8D43A4CA610'
}
else {
    $url = "https://github.com/GAM-team/got-your-back/releases/download/v$version/gyb-$version-windows-x86_64.zip"
    $checksum = '1CCC0A4587C8E2AE46F2DD9ED29A023A93249E4713091913C76E2E0D6FD3CE68'
}

# Unzip directly into toolsDir (ZIP already contains a 'gyb' folder)
Install-ChocolateyZipPackage `
    -PackageName   $packageName `
    -Url64bit      $url `
    -UnzipLocation $toolsDir `
    -Checksum64    $checksum `
    -ChecksumType64 'sha256'

# Create shim for gyb.exe (inside the extracted 'gyb' folder)
$exePath = Join-Path $toolsDir 'gyb\gyb.exe'
if (-not (Test-Path -LiteralPath $exePath)) {
    throw "Expected gyb.exe at '$exePath' after extraction."
}

Install-BinFile -Name 'gyb' -Path $exePath
