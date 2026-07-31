#!/usr/bin/env pwsh
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repo  = Split-Path -Parent $MyInvocation.MyCommand.Path
$stamp = Get-Date -Format 'yyyyMMddHHmmss'

function Link($src, $dst) {
  New-Item -ItemType Directory -Force -Path (Split-Path -Parent $dst) | Out-Null
  $item = Get-Item -LiteralPath $dst -Force -ErrorAction SilentlyContinue
  if ($item -and $item.LinkType -eq 'SymbolicLink') {
    if ($item.Target -eq $src) { return }
    Remove-Item -LiteralPath $dst -Force
  } elseif ($item) {
    Move-Item -LiteralPath $dst -Destination "$dst.bak.$stamp"
  }
  try {
    New-Item -ItemType SymbolicLink -Path $dst -Target $src -ErrorAction Stop | Out-Null
  } catch {
    Copy-Item -LiteralPath $src -Destination $dst -Recurse -Force
    Write-Warning "symlink failed, copied instead: $dst (re-run after editing $src to refresh)"
  }
}

Link "$repo/AGENTS.md"          "$HOME/.pi/agent/AGENTS.md"
Link "$repo/AGENTS.md"          "$HOME/.claude/CLAUDE.md"
Link "$repo/pi/settings.json"   "$HOME/.pi/agent/settings.json"
Link "$repo/claude/settings.json" "$HOME/.claude/settings.json"

New-Item -ItemType Directory -Force -Path "$HOME/.agents/skills", "$HOME/.claude/skills" | Out-Null
foreach ($skill in Get-ChildItem -Directory -Path "$repo/skills") {
  Link $skill.FullName "$HOME/.agents/skills/$($skill.Name)"
  Link $skill.FullName "$HOME/.claude/skills/$($skill.Name)"
}

Write-Host "installed agent config from $repo"
