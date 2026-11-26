# TSA web toolkit: installs every website design/animation plugin into Claude Code (Windows).
# Usage:  powershell -ExecutionPolicy Bypass -File .\setup.ps1   (safe to run again; it updates)
$Dir = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
  Write-Host "Claude Code not found. Install it first: https://claude.com/claude-code"; exit 1
}

Write-Host "==> Updating toolkit"
git -C "$Dir" pull --ff-only 2>$null

Write-Host "==> Adding marketplaces"
claude plugin marketplace add "$Dir"
claude plugin marketplace add anthropics/claude-plugins-official
claude plugin marketplace add anthropics/knowledge-work-plugins
claude plugin marketplace add greensock/gsap-skills
claude plugin marketplace update

Write-Host "==> Installing plugins"
Get-Content (Join-Path $Dir "plugins.txt") | Where-Object { $_.Trim() -ne "" -and -not $_.Trim().StartsWith("#") } | ForEach-Object {
  Write-Host "  - $_"
  claude plugin install $_ -s user -y *> $null
  if ($LASTEXITCODE -eq 0) { Write-Host "    ok" } else { Write-Host "    FAILED (try: claude plugin install $_)" }
}

Write-Host ""
Write-Host "Done. Restart Claude Code and run /plugin to check."
Write-Host "claude.ai (chat app) needs a few manual steps: see README.md"
