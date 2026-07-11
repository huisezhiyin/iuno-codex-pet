[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest

$codexHome = if ($env:CODEX_HOME) {
    $env:CODEX_HOME
} else {
    Join-Path $HOME ".codex"
}

$petDirectory = Join-Path $codexHome "pets\iuno"
$manifest = Join-Path $PSScriptRoot "pet.json"
$spritesheet = Join-Path $PSScriptRoot "spritesheet.webp"

if (-not (Test-Path $manifest) -or -not (Test-Path $spritesheet)) {
    throw "pet.json or spritesheet.webp is missing from the repository."
}

New-Item -ItemType Directory -Force -Path $petDirectory | Out-Null
Copy-Item -Force $manifest (Join-Path $petDirectory "pet.json")
Copy-Item -Force $spritesheet (Join-Path $petDirectory "spritesheet.webp")

Write-Host "Installed 尤诺 / Iuno to $petDirectory"
Write-Host "Restart Codex to load the pet."
