# Builds the special edition of Dex (cream, golden-hour, noir and riot styles,
# her photos, hidden notes) and zips it for sharing.
#
# Personal files live in assets/edition/ and are NOT in the public repo:
#   edition.json              her name, anniversary (MM-DD), notes, photo captions
#   photos/01.jpg, 02.jpg...  the memories shown on Home
#   hero_martini.jpg, hero_golden.jpg, hero_noir.jpg, hero_riot.jpg
# Copy edition.example.json to edition.json to start.
$ErrorActionPreference = 'Stop'
Set-Location (Split-Path $PSScriptRoot -Parent)

flutter build windows --release --dart-define=DEX_EDITION=special
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

$zip = 'Dex-special-edition-windows.zip'
if (Test-Path $zip) { Remove-Item $zip -Force }
Compress-Archive -Path 'build\windows\x64\runner\Release\*' -DestinationPath $zip
Write-Host "Wrote $zip"
