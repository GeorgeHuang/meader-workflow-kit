#requires -Version 7
<#
.SYNOPSIS
  Install CLAUDE.md and skills from this repo into %USERPROFILE%\.claude\
.PARAMETER Mode
  Copy (default): copy files. Re-run after git pull to update.
  Link: CLAUDE.md as symlink (needs Developer Mode or admin), skills as junctions.
        git pull updates take effect immediately.
.EXAMPLE
  pwsh -File install.ps1 -WhatIf
  pwsh -File install.ps1
  pwsh -File install.ps1 -Mode Link
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [ValidateSet('Copy', 'Link')]
    [string]$Mode = 'Copy',
    [string]$Target = (Join-Path $env:USERPROFILE '.claude')
)
$ErrorActionPreference = 'Stop'

$src = Join-Path $PSScriptRoot 'claude-home'
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'

function Backup-Existing([string]$path) {
    if (-not (Test-Path -LiteralPath $path)) { return }
    $item = Get-Item -LiteralPath $path -Force
    if ($item.LinkType) {
        if ($PSCmdlet.ShouldProcess($path, 'Remove old link')) { $item.Delete() }
        return
    }
    $bak = "$path.bak-$stamp"
    if ($PSCmdlet.ShouldProcess($path, "Backup to $bak")) {
        Move-Item -LiteralPath $path -Destination $bak
        Write-Host "backup: $bak"
    }
}

function Install-Item([string]$from, [string]$to, [bool]$isDir) {
    Backup-Existing $to
    if (-not $PSCmdlet.ShouldProcess($to, "$Mode from $from")) { return }
    if ($Mode -eq 'Copy') {
        Copy-Item -LiteralPath $from -Destination $to -Recurse -Force
    }
    elseif ($isDir) {
        New-Item -ItemType Junction -Path $to -Target $from | Out-Null
    }
    else {
        New-Item -ItemType SymbolicLink -Path $to -Target $from | Out-Null
    }
    Write-Host "ok: $to"
}

if (-not (Test-Path -LiteralPath $Target)) {
    if ($PSCmdlet.ShouldProcess($Target, 'Create directory')) { New-Item -ItemType Directory -Path $Target | Out-Null }
}
$skillsDir = Join-Path $Target 'skills'
if (-not (Test-Path -LiteralPath $skillsDir)) {
    if ($PSCmdlet.ShouldProcess($skillsDir, 'Create directory')) { New-Item -ItemType Directory -Path $skillsDir | Out-Null }
}

Install-Item (Join-Path $src 'CLAUDE.md') (Join-Path $Target 'CLAUDE.md') $false

Get-ChildItem -LiteralPath (Join-Path $src 'skills') -Directory | ForEach-Object {
    Install-Item $_.FullName (Join-Path $skillsDir $_.Name) $true
}

Write-Host "done. Mode=$Mode Target=$Target"
