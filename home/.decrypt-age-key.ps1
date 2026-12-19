$ErrorActionPreference = 'Stop'

$keyDir = Join-Path $HOME '.config\chezmoi'
$keyPath = Join-Path $keyDir 'key.txt'

if (-not (Test-Path -LiteralPath $keyPath)) {
    New-Item -ItemType Directory -Force -Path $keyDir | Out-Null
    $sourceKey = Join-Path $env:CHEZMOI_SOURCE_DIR 'key.txt.age'
    & chezmoi age decrypt --output $keyPath --passphrase $sourceKey
}
