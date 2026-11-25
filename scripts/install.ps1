[CmdletBinding()]
param(
    [ValidateSet('Global', 'Workspace')]
    [string]$Scope = 'Global',
    [string]$WorkspacePath = (Get-Location).Path,
    [switch]$Force
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$sourceRoot = Join-Path $repoRoot 'skills'

if (-not (Test-Path $sourceRoot -PathType Container)) {
    throw "Skills directory not found: $sourceRoot"
}

switch ($Scope) {
    'Global' { $targetRoot = Join-Path $HOME '.gemini\config\skills' }
    'Workspace' {
        if (-not (Test-Path $WorkspacePath -PathType Container)) {
            throw "Workspace path does not exist: $WorkspacePath"
        }
        $targetRoot = Join-Path (Resolve-Path $WorkspacePath).Path '.agents\skills'
    }
}

New-Item -ItemType Directory -Force -Path $targetRoot | Out-Null
$skillFolders = Get-ChildItem -Path $sourceRoot -Directory | Where-Object {
    Test-Path (Join-Path $_.FullName 'SKILL.md')
}
if (-not $skillFolders) { throw "No valid skill folders found under $sourceRoot" }

$existingSkills = @($skillFolders | Where-Object { Test-Path (Join-Path $targetRoot $_.Name) })
if ($existingSkills.Count -gt 0 -and -not $Force) {
    $names = ($existingSkills | ForEach-Object { $_.Name }) -join ', '
    throw "These skills already exist: $names. Re-run with -Force to back them up and replace them. No files were changed."
}

$backupRoot = Join-Path $targetRoot ('.backup-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
$backedUp = 0
$installed = 0

foreach ($skill in $skillFolders) {
    $destination = Join-Path $targetRoot $skill.Name
    if (Test-Path $destination) {
        New-Item -ItemType Directory -Force -Path $backupRoot | Out-Null
        Move-Item -Path $destination -Destination (Join-Path $backupRoot $skill.Name)
        $backedUp++
    }
    Copy-Item -Path $skill.FullName -Destination $destination -Recurse
    Write-Host "[installed] $($skill.Name)" -ForegroundColor Green
    $installed++
}

Write-Host "`nInstalled $installed skills ($backedUp existing folders backed up)." -ForegroundColor Cyan
Write-Host "Destination: $targetRoot"
if ($backedUp -gt 0) { Write-Host "Backup: $backupRoot" }
Write-Host 'Restart Antigravity or refresh its Skills/Customizations view.'
