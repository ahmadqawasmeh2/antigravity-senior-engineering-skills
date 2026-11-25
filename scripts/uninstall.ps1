[CmdletBinding()]
param(
    [ValidateSet('Global', 'Workspace')]
    [string]$Scope = 'Global',
    [string]$WorkspacePath = (Get-Location).Path
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$sourceRoot = Join-Path $repoRoot 'skills'

switch ($Scope) {
    'Global' { $targetRoot = Join-Path $HOME '.gemini\config\skills' }
    'Workspace' {
        if (-not (Test-Path $WorkspacePath -PathType Container)) { throw "Workspace path does not exist: $WorkspacePath" }
        $targetRoot = Join-Path (Resolve-Path $WorkspacePath).Path '.agents\skills'
    }
}

$skillFolders = Get-ChildItem -Path $sourceRoot -Directory | Where-Object { Test-Path (Join-Path $_.FullName 'SKILL.md') }
$existing = @($skillFolders | Where-Object { Test-Path (Join-Path $targetRoot $_.Name) })
if (-not $existing) { Write-Host 'No skills from this library were found at the target.'; exit 0 }

Write-Host "The following $($existing.Count) skill folders will be removed from: $targetRoot" -ForegroundColor Yellow
$existing | ForEach-Object { Write-Host " - $($_.Name)" }
$answer = Read-Host 'Type REMOVE to continue'
if ($answer -cne 'REMOVE') { Write-Host 'Cancelled. No files were changed.'; exit 0 }

foreach ($skill in $existing) {
    Remove-Item -LiteralPath (Join-Path $targetRoot $skill.Name) -Recurse -Force
    Write-Host "[removed] $($skill.Name)"
}
Write-Host 'Uninstall complete.' -ForegroundColor Cyan
