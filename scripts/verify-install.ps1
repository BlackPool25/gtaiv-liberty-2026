#requires -Version 5.1
<#
    verify-install.ps1
    Checks a Liberty 2026 (GTA IV 1.2.0.59) install against the documented build.
    Exit code 0 = no failures; 1 = at least one required check failed.
#>
param(
    [string]$GameDir = "D:\Games\GTAIV-1.2.0.59",
    [switch]$Quiet
)

$ErrorActionPreference = "Stop"
$script:pass = 0
$script:fail = 0
$script:warn = 0

function Write-Result {
    param([string]$State, [string]$Message)
    switch ($State) {
        "PASS" { $script:pass++; if (-not $Quiet) { Write-Host ("  [PASS] " + $Message) -ForegroundColor Green } }
        "FAIL" { $script:fail++; Write-Host ("  [FAIL] " + $Message) -ForegroundColor Red }
        "WARN" { $script:warn++; if (-not $Quiet) { Write-Host ("  [WARN] " + $Message) -ForegroundColor Yellow } }
    }
}

function Test-File {
    param([string]$Rel, [long]$MinBytes = 1, [string]$Label = "")
    $p = Join-Path $GameDir $Rel
    if (-not (Test-Path -LiteralPath $p)) {
        Write-Result "FAIL" ("missing: " + $Rel)
        return
    }
    $len = (Get-Item -LiteralPath $p).Length
    if ($len -lt $MinBytes) {
        Write-Result "FAIL" ("too small: " + $Rel + " (" + $len + " B)")
        return
    }
    if ($Label) { Write-Result "PASS" ($Label + " (" + $Rel + ")") }
    else { Write-Result "PASS" $Rel }
}

function Test-ConfigValue {
    param([string]$Rel, [string]$Pattern, [string]$Label)
    $p = Join-Path $GameDir $Rel
    if (-not (Test-Path -LiteralPath $p)) {
        Write-Result "FAIL" ("config missing: " + $Rel)
        return
    }
    $hit = Select-String -LiteralPath $p -Pattern $Pattern -Quiet
    if ($hit) { Write-Result "PASS" ($Label + " (" + $Rel + ")") }
    else { Write-Result "FAIL" ($Label + " (" + $Rel + ")") }
}

function Test-LogLine {
    param([string]$Rel, [string]$Pattern, [string]$Label, [int]$Tail = 400)
    $p = Join-Path $GameDir $Rel
    if (-not (Test-Path -LiteralPath $p)) {
        Write-Result "WARN" ("log missing: " + $Rel)
        return
    }
    $hit = Get-Content -LiteralPath $p -Tail $Tail | Select-String -Pattern $Pattern -Quiet
    if ($hit) { Write-Result "PASS" $Label }
    else { Write-Result "WARN" ("not found in " + $Rel + ": " + $Label) }
}

Write-Host ""
Write-Host "Liberty 2026 - install verification" -ForegroundColor Cyan
Write-Host ("Game: " + $GameDir)
Write-Host ""

if (-not (Test-Path -LiteralPath $GameDir)) {
    Write-Host ("Game folder not found: " + $GameDir) -ForegroundColor Red
    exit 1
}

Write-Host "Game executable" -ForegroundColor Cyan
$exe = Join-Path $GameDir "GTAIV.exe"
if (-not (Test-Path -LiteralPath $exe)) {
    Write-Result "FAIL" "GTAIV.exe not found"
} else {
    $vi = (Get-Item -LiteralPath $exe).VersionInfo
    $size = (Get-Item -LiteralPath $exe).Length
    if ($vi.FileVersion -like "1.2.0.59*") { Write-Result "PASS" ("version " + $vi.FileVersion) }
    else { Write-Result "FAIL" ("version " + $vi.FileVersion + " (expected 1.2.0.59)") }
    if ($size -eq 28225536) { Write-Result "PASS" ("size " + $size) }
    else { Write-Result "WARN" ("size " + $size + " (reference 28,225,536)") }
}

Write-Host "Rendering and streaming" -ForegroundColor Cyan
Test-File "d3d9.dll" 1000000 "DXVK front-end"
Test-File "vulkan.dll" 5000000 "DXVK backend (DLSS-IV)"
Test-File "plugins\DLSS-IV.asi" 500000 "DLSS-IV"
Test-File "plugins\SISCO.asi" 100000 "SISCO"
Test-File "plugins\GTAIV.EFLC.FusionFix.asi" 10000000 "FusionFix"
Test-ConfigValue "plugins\DLSS-IV.cfg" "^\s*fsr_version\s*=\s*4\b" "FSR 4 enabled"
Test-ConfigValue "plugins\DLSS-IV.cfg" "^\s*quality\s*=\s*1\b" "Quality preset"
Test-ConfigValue "dxvk.conf" "^\s*d3d9\.maxFrameLatency\s*=\s*1\b" "DXVK maxFrameLatency 1"
Test-ConfigValue "plugins\GTAIV.EFLC.FusionFix.ini" "^\s*VehicleBudget\s*=\s*0\b" "FusionFix VehicleBudget 0"
Test-ConfigValue "plugins\GTAIV.EFLC.FusionFix.ini" "^\s*PedBudget\s*=\s*0\b" "FusionFix PedBudget 0"
Test-ConfigValue "plugins\GTAIV.EFLC.FusionFix.ini" "^\s*FpsLimit\s*=\s*97\b" "FusionFix FpsLimit 97"

Write-Host "UI and weapons" -ForegroundColor Cyan
Test-File "plugins\LibertyLoadout.asi" 100000 "Liberty Loadout"
Test-File "scripts\Gunplay.cs" 50000 "Gunplay"
Test-File "scripts\iFruitOS.cs" 100000 "iFruit"
Test-ConfigValue "plugins\LibertyLoadout.ini" "^\s*EnableWeaponWheel\s+TRUE\b" "Liberty weapon wheel on"
Test-ConfigValue "plugins\LibertyLoadout.ini" "^\s*Theme\s+Modern\b" "Liberty GTA V theme"
Test-ConfigValue "plugins\LibertyLoadout.ini" "^\s*EnableRadioWheel\s+TRUE\b" "Liberty radio wheel on"
Test-ConfigValue "plugins\LibertyLoadout\themes\Modern.ini" "^\s*WeaponIcons\s+Color\b" "GTA V color icons"
Test-ConfigValue "scripts\Gunplay.ini" "^\s*Wheel\s*=\s*1\b" "Gunplay items wheel on"
Test-ConfigValue "scripts\Gunplay.ini" "^\s*WheelKey\s*=\s*117\b" "Gunplay items wheel F6"

Write-Host "Personal vehicles" -ForegroundColor Cyan
Test-File "IVCarDealers.asi.off" 100000 "IV Car Dealers disabled after crash"
if (Test-Path (Join-Path $GameDir "IVCarDealers.asi")) { Write-Result "WARN" "IVCarDealers.asi is active (known crash at +0x21C3)" } else { Write-Result "PASS" "IVCarDealers.asi off" }
Test-File "car_dealers\dealers.csv" 50 "dealership data"
Test-File "scripts\IV.EFLC_PersonalVehicle.net.dll" 5000 "personal vehicle script"
Test-ConfigValue "car_dealers\dealers.conf" "^\s*price_rate_sell\s*=\s*0\.7\b" "dealer sell rate 0.7"
Test-ConfigValue "car_dealers\dealers.conf" "^\s*show_icons\s*=\s*false\b" "dealer icons off (crash workaround)"

Write-Host "Weather and audio" -ForegroundColor Cyan
Test-File "plugins\ProjectThunderCE.asi" 100000 "Project Thunder CE"
Test-ConfigValue "plugins\ProjectThunderCE.ini" "^\s*Enabled=1\b" "Thunder enabled"
Test-ConfigValue "plugins\ProjectThunderCE.ini" "^\s*Volume=0\.45\b" "Thunder volume 0.45"
Test-ConfigValue "plugins\ProjectThunderCE.ini" "^\s*SpawnChancePercentageOngoing=5\b" "Thunder peak rate 5%"

Write-Host "Driving" -ForegroundColor Cyan
foreach ($h in @("update\common\data\handling.dat", "update\TLAD\common\data\handling.dat", "update\TBoGT\common\data\handling.dat")) {
    Test-File $h 5000 ("handling: " + $h)
}
$handling = Join-Path $GameDir "update\common\data\handling.dat"
if (Test-Path -LiteralPath $handling) {
    $rows = @(Get-Content -LiteralPath $handling | Where-Object { $_ -match '^\s*[A-Za-z]' -and $_ -notmatch '^\s*;' })
    $bad = 0
    foreach ($r in $rows) {
        $t = @($r -split '\s+' | Where-Object { $_ -ne '' })
        if ($t.Count -ne 37) { $bad++ }
    }
    if ($bad -eq 0) { Write-Result "PASS" ("handling rows: " + $rows.Count + ", all 37 columns") }
    else { Write-Result "FAIL" ("handling rows with wrong column count: " + $bad) }
}
Test-ConfigValue "update\common\data\handling.dat" "^\s*NRG900\s+250\s+9\s+85\s+0\s+0\s+-0\.16\s+0\s+5\s+0\.25\s+1\s+150\s+0\.72\s+0\.8\s+0\.6\s+42\s+1\.85\b" "bike V9 profile (NRG900)"

Write-Host "Logs (last session)" -ForegroundColor Cyan
Test-LogLine "GTAIV_d3d9.log" "DXVK: v3\.1\.1" "DXVK 3.1.1"
Test-LogLine "DLSS-IV.log" "FusionFix: GTAIV\.EFLC\.FusionFix\.asi v5\.1\.2\.0 loaded" "FusionFix 5.1.2"
Test-LogLine "DLSS-IV.log" "render scale: Quality \(1\): 1707x960 -> 2560x1440" "FSR render scale"
Test-LogLine "plugins\SISCO.prev.log" "SISCO 1\.0\.8" "SISCO 1.0.8"
Test-LogLine "ScriptHookDotNet.log" "DONE! (15|16) valid scripts found!" "scripts loaded"
Test-LogLine "ScriptHookDotNet.log" "PersonalVehicle" "personal vehicle script (after next boot)"
Test-LogLine "plugins\ProjectThunderCE.log" "Project Thunder CE 1\.9" "Project Thunder 1.9"
Test-LogLine "plugins\OnyxOak.ExtraNightShadows.log" "STARTUP_FAILURE" "Liberty's Shadows known failure (expected)"

Write-Host ""
Write-Host ("Passed: " + $script:pass + "   Failed: " + $script:fail + "   Warnings: " + $script:warn) -ForegroundColor Cyan
if ($script:fail -gt 0) {
    Write-Host "Result: FAIL" -ForegroundColor Red
    exit 1
} else {
    Write-Host "Result: PASS" -ForegroundColor Green
    exit 0
}
