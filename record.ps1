# record.ps1 — run a Sentinel scenario at demo pace for screen recording (Windows).
#
# Usage:
#   .\record.ps1                       # checkout_500, paced (0.7s/line)
#   .\record.ps1 api_latency_infra     # the infra scenario
#   .\record.ps1 checkout_500 0.9      # custom per-line delay
#
# Tip: maximize Windows Terminal, font >= 18pt, dark theme. Start your screen
# recorder first, then run this — it counts down 3-2-1 and clears the screen.

param(
  [string]$Scenario = "checkout_500",
  [double]$Delay = 0.7
)

$ErrorActionPreference = "Stop"
Clear-Host

foreach ($n in 3, 2, 1) {
  Write-Host "  Recording in $n..." -ForegroundColor DarkGray
  Start-Sleep -Seconds 1
}
Clear-Host

# Requires `pip install -e .` (and `pip install rich` for color).
python -m sentinel --scenario $Scenario --delay $Delay

Write-Host ""
Write-Host "  Postmortem saved under .\out\  —  open it to flash on camera." -ForegroundColor DarkGray
