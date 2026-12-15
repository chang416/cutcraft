<#
.SYNOPSIS
  Install CutCraft on Windows for Claude Code (/cutcraft) and Codex ($cutcraft).

.DESCRIPTION
  Creates directory junctions (no administrator rights or Developer Mode needed)
  that point at this checkout's skills\cutcraft folder:
    %USERPROFILE%\.claude\skills\cutcraft   (Claude Code)
    %USERPROFILE%\.agents\skills\cutcraft   (Codex)
  An existing real folder is never replaced; an existing junction or symlink is
  re-pointed.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File scripts\install-windows.ps1
  powershell -ExecutionPolicy Bypass -File scripts\install-windows.ps1 -Target Codex
#>
param(
  [ValidateSet('All', 'ClaudeCode', 'Codex')]
  [string]$Target = 'All',
  [string]$ClaudeHome = $(if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $env:USERPROFILE '.claude' }),
  [string]$AgentsHome = (Join-Path $env:USERPROFILE '.agents')
)

$ErrorActionPreference = 'Stop'
$source = (Resolve-Path (Join-Path $PSScriptRoot '..\skills\cutcraft')).Path

function Install-Link([string]$skillsDir, [string]$label) {
  $dest = Join-Path $skillsDir 'cutcraft'
  New-Item -ItemType Directory -Force -Path $skillsDir | Out-Null
  if (Test-Path -LiteralPath $dest) {
    $item = Get-Item -LiteralPath $dest -Force
    if (-not ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
      throw "Refusing to replace existing folder: $dest. Move it aside first."
    }
    # Remove only the link itself, never the target's contents.
    [IO.Directory]::Delete($dest)
  }
  New-Item -ItemType Junction -Path $dest -Target $source | Out-Null
  Write-Host "CutCraft linked for ${label}: $dest -> $source"
}

if ($Target -in 'All', 'ClaudeCode') { Install-Link (Join-Path $ClaudeHome 'skills') 'Claude Code' }
if ($Target -in 'All', 'Codex') { Install-Link (Join-Path $AgentsHome 'skills') 'Codex' }
Write-Host 'Restart Claude Code or Codex, then run /cutcraft (Claude Code) or $cutcraft (Codex).'
Write-Host 'Check dependencies with: python skills\cutcraft\helpers\check_environment.py'
