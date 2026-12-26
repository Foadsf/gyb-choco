$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$installDir = Join-Path $toolsDir 'gyb'
$exePath = Join-Path $installDir 'gyb.exe'

# Remove shim
Uninstall-BinFile -Name 'gyb' -Path $exePath

# Clean up any leftover extracted files
if (Test-Path -LiteralPath $installDir) {
    Remove-Item -LiteralPath $installDir -Recurse -Force -ErrorAction SilentlyContinue
}
