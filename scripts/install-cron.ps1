# Install the 6 Life OS autopilot interrupt jobs into Hermes cron (Windows).
#
#   $env:LIFE_OS_TZ="Europe/London"; $env:LIFE_OS_DELIVER="telegram"; .\scripts\install-cron.ps1
#
# Defaults: timezone Asia/Riyadh, delivery local (inspect with `hermes cron list`).
# Idempotent: a job whose name already exists is skipped, never duplicated.

$ErrorActionPreference = "Stop"
$PSNativeCommandUseErrorActionPreference = $false

$TzName  = if ($env:LIFE_OS_TZ)     { $env:LIFE_OS_TZ }     else { "Asia/Riyadh" }
$Deliver = if ($env:LIFE_OS_DELIVER) { $env:LIFE_OS_DELIVER } else { "local" }
$Skill   = "life-os-protocol"

if (-not (Get-Command hermes -ErrorAction SilentlyContinue)) {
    Write-Error "hermes CLI not found in PATH"; exit 1
}

$existing = & hermes cron list --all
if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}

function Add-Interrupt($Expr, $Slug, $Prompt) {
    $name = "life-os-interrupt-$Slug"
    if ($existing -cmatch "^\s*Name:\s+$([regex]::Escape($name))\s*$") {
        Write-Host "skip   $name (already installed)"; return
    }
    & hermes cron create $Expr $Prompt --name $name --timezone $TzName --deliver $Deliver --skill $Skill | Out-Null
    if ($LASTEXITCODE -ne 0) {
        exit $LASTEXITCODE
    }
    Write-Host "added  $name  [$Expr  $TzName  deliver=$Deliver]"
}

Add-Interrupt "0 11 * * *"  1100 "Life OS Autopilot Check-In (2 minutes): ask the 11:00 interrupt question from the skill bank in the user's language, then recalibrate their next 30 minutes into one concrete action."
Add-Interrupt "30 13 * * *" 1330 "Life OS Autopilot Check-In (2 minutes): ask the 13:30 interrupt question from the skill bank in the user's language, then recalibrate their next 30 minutes into one concrete action."
Add-Interrupt "15 15 * * *" 1515 "Life OS Autopilot Check-In (2 minutes): ask the 15:15 interrupt question from the skill bank in the user's language, then recalibrate their next 30 minutes into one concrete action."
Add-Interrupt "0 17 * * *"  1700 "Life OS Autopilot Check-In (2 minutes): ask the 17:00 interrupt question from the skill bank in the user's language, then recalibrate their next 30 minutes into one concrete action."
Add-Interrupt "30 19 * * *" 1930 "Life OS Autopilot Check-In (2 minutes): ask the 19:30 interrupt question from the skill bank in the user's language, then recalibrate their next 30 minutes into one concrete action."
Add-Interrupt "0 21 * * *"  2100 "Life OS Autopilot Check-In (2 minutes): send only the 21:00 question from the skill bank in the user's configured language. Summarize where the user felt most alive and most dead today only after they reply in chat."

Write-Host ""
Write-Host "Done. Manage with: hermes cron list | hermes cron pause <id> | hermes cron remove <id>"
