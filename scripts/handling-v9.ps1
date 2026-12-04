param(
    [switch]$Apply,
    [string]$GameDir = 'D:\Games\GTAIV-1.2.0.59'
)

$ErrorActionPreference = 'Stop'
$g = $GameDir
$ci = [Globalization.CultureInfo]::InvariantCulture

# ---- V9 car feel targets ---------------------------------------------------
# grip   = target peak lateral grip
# slide  = fraction of peak retained when sliding (higher = forgiving plateau)
# slip   = peak slip angle in degrees
# spring = spring rate multiplier
# comp   = compression damping multiplier
# reb    = rebound damping as a multiple of new compression
# comz   = target centre-of-mass height
# brake  = target brake force
# bias   = target front brake bias
# lock   = target steering lock (deg)
# su/sl  = bump / droop travel multipliers
$classes = @{
  super   = @{ grip=1.95; slide=0.91; slip=12.5; spring=1.30; comp=1.18; reb=1.24; comz=-0.31; brake=0.72; bias=0.64; lock=35.0; su=1.08; sl=1.15; hand=0.78 }
  sports  = @{ grip=1.90; slide=0.91; slip=12.5; spring=1.28; comp=1.16; reb=1.24; comz=-0.30; brake=0.70; bias=0.64; lock=35.0; su=1.08; sl=1.15; hand=0.78 }
  muscle  = @{ grip=1.74; slide=0.89; slip=12.5; spring=1.28; comp=1.16; reb=1.24; comz=-0.30; brake=0.66; bias=0.63; lock=35.0; su=1.06; sl=1.12; hand=0.80 }
  sedan   = @{ grip=1.66; slide=0.91; slip=12.5; spring=1.30; comp=1.16; reb=1.24; comz=-0.30; brake=0.66; bias=0.64; lock=35.0; su=1.08; sl=1.15; hand=0.78 }
  compact = @{ grip=1.66; slide=0.91; slip=12.0; spring=1.28; comp=1.16; reb=1.24; comz=-0.30; brake=0.64; bias=0.64; lock=35.0; su=1.08; sl=1.15; hand=0.78 }
  suv     = @{ grip=1.52; slide=0.89; slip=13.0; spring=1.22; comp=1.12; reb=1.22; comz=-0.28; brake=0.62; bias=0.65; lock=36.0; su=1.06; sl=1.12; hand=0.72 }
  van     = @{ grip=1.42; slide=0.88; slip=13.5; spring=1.18; comp=1.10; reb=1.20; comz=-0.27; brake=0.58; bias=0.65; lock=37.0; su=1.05; sl=1.10; hand=0.68 }
  truck   = @{ grip=1.28; slide=0.86; slip=14.0; spring=1.12; comp=1.06; reb=1.18; comz=-0.26; brake=0.52; bias=0.64; lock=39.0; su=1.04; sl=1.08; hand=0.64 }
}

# ---- V9 bike targets (absolute, not blended) -------------------------------
$bikes = @{
  sport   = @{ grip=1.85; slide=0.90; slip=12.0; spring=3.6; comp=2.2; reb=2.7; comz=-0.16; brake=0.72; bias=0.80; lock=42.0; su=0.22; sl=-0.18; hand=0.60; ws=0.18; wb=0.47 }
  cruiser = @{ grip=1.72; slide=0.89; slip=12.5; spring=3.3; comp=2.1; reb=2.6; comz=-0.14; brake=0.66; bias=0.78; lock=41.0; su=0.21; sl=-0.17; hand=0.60; ws=0.18; wb=0.47 }
}

# Lean-profile columns in the '!' line:
# 0 LeanFwdCOM 1 LeanFwdForce 2 LeanBakCOM 3 LeanBackForce 4 MaxLean
# 5 FullAnimLean 6 DesLean 7 StickLean 8 BrakeStabil 9 InAirSteer
# 10 WheelieAng 11 StoppieAng 12 WheelieSteer 13 WheelieStabMult 14 StoppieStabMult
$leanSport   = @{ fwd=5.5;  back=5.5;  max=46.0; full=40.0; des=0.42; stick=0.25; brakeStab=-1.4 }
$leanCruiser = @{ fwd=4.5;  back=4.5;  max=36.0; full=36.0; des=0.38; stick=0.24; brakeStab=-1.2 }
$sportBikeNames = @('NRG900','PCJ','SANCHEZ','BATI','BATI2','DOUBLE','DOUBLE2','HAKUCH','HAKUCH2','AKUMA','VADER','DIABO','ANGEL','INNOV','LYCAN','NIGHTBL','REVENANT','WOLFS')
$bikeNames = @('BOBBER','FAGGIO','HELLFURY','NRG900','PCJ','SANCHEZ','ZOMBIE',
  'ANGEL','BATI','BATI2','DAEMON','DIABO','DOUBLE','DOUBLE2','HAKUCH','HAKUCH2','HEXER','INNOV','LYCAN','NIGHTBL','REVENANT','WAYFARER','WOLFS',
  'AKUMA','POLICEB','VADER')

$map = @{}
foreach($n in 'INFERNUS','TURISMO','SUPERGT','BULLET') { $map[$n]='super' }
foreach($n in 'BANSHEE','COMET','COQUETTE','FELTZER','SULTAN','SULTANRS','BUFFALO','SABREGT','FUTO','RUINER','SENTINEL','DF8','HAKUMAI','FEROCI','SUPERD') { $map[$n]='sports' }
foreach($n in 'DUKES','STALLION','SABRE','SABRE2','FACTION','BUCCANEER','VOODOO','MANANA','PEYOTE','VIGERO','VIGERO2','TAMPA','INGOT','EMPEROR','EMPEROR2','MARBELLA','FORTUNE','VIRGO') { $map[$n]='muscle' }
foreach($n in 'BLISTA','DILETT','URANUS','WILLARD','LOKUS','CHAVOS','PERENNIAL','PINNACLE','RHAPSODY','ROBIN') { $map[$n]='compact' }
foreach($n in 'ADMIRAL','COGNOS','ESPERANT','INTRUDER','MERIT','ORACLE','PREMIER','PRES','PRIMO','ROMAN','SCHAFTER','STRATUM','STRETCH','VINCENT','WASHINGTON','TAXI','TAXI2','POLICE','POLICE2','FBI','NOOSE','ROMERO','REBLA','CABBY','POLICE4','SOLAIR','PMP600') { $map[$n]='sedan' }
foreach($n in 'CAVCADE','CONTENDER','HABANERO','HUNTLEY','LANSTALK','PATRIOT','RANCHER','FXT','SERRANO','POLPAT','BOBCAT') { $map[$n]='suv' }
foreach($n in 'BURRITO','BURRITO2','GBURRITO','MOONBEAM','PONY','SPEEDO','STEED','MINIVAN','MRTASTY','YANKEE','YANKEE2','BOXVILLE','SLAMVAN','AVAN') { $map[$n]='van' }
foreach($n in 'BENSON','BIFF','BUS','FIRETRUK','FLATBED','PACKER','PHANTOM','TRASH','MULE','STOCKADE','PBUS','AMBULANCE','TOWTRUCK','APC') { $map[$n]='truck' }

# untouched: boats, aircraft, trains, novelty/industrial
$skip = @('AIRTUG','FORKLIFT','CADDY','RIPLEY','CABLECAR','SUBWAY',
  'DINGHY','JETMAX','MARQUIS','PREDATOR','REEFER','SQUALO','TROPIC','TUG','BLADE','FLOATER','SMUGGLER',
  'ANNHIL','MAVERICK','POLMAV','TOURMAV','ANDROM','DODO','FIGHTER','BUZZARD','SKYLIFT','SWIFT')

function F([double]$v) { return $v.ToString('0.####', $ci) }
function Clamp([double]$v,[double]$lo,[double]$hi) { return [Math]::Min([Math]::Max($v,$lo),$hi) }

function Test-IsBike($name) {
  return ($bikeNames -contains $name)
}

function Convert-BikeLine($name,$v) {
  $isSport = ($v[11] -ge 140) -or ($sportBikeNames -contains $name)
  $b = if ($isSport) { $bikes.sport } else { $bikes.cruiser }

  $peak  = Clamp $b.grip 1.20 2.00
  $slide = $peak * $b.slide
  $o = @($v)
  $o[6]  = $b.comz
  $o[12] = $b.brake
  $o[13] = $b.bias
  $o[14] = $b.hand
  $o[15] = $b.lock
  $o[16] = $peak
  $o[17] = $slide
  $o[18] = $b.slip
  $o[19] = $b.ws
  $o[20] = $b.wb
  $o[21] = $b.spring
  $o[22] = $b.comp
  $o[23] = $b.reb
  $o[24] = $b.su
  $o[25] = $b.sl

  $out = @($name)
  for($i=1;$i -lt 37;$i++){ $out += (F $o[$i]) }
  return @{ ok=$true; name=$name; class=('bike-' + $(if($isSport){'sport'}else{'cruiser'})); line=($out -join ' ') }
}

function Convert-BikeLean($line) {
  $tok = @($line -split '\s+' | Where-Object { $_ -ne '' })
  if ($tok.Count -ne 17) { return @{ ok=$false; why=("tokens=" + $tok.Count); id=$tok[1] } }
  $id = $tok[1]
  $v = @(); for($i=2;$i -lt 17;$i++){ $v += [double]::Parse($tok[$i], $ci) }
  $l = if ($sportBikeNames -contains $id) { $leanSport } else { $leanCruiser }

  $v[1] = $l.fwd
  $v[3] = $l.back
  $v[4] = $l.max
  $v[5] = $l.full
  $v[6] = $l.des
  $v[7] = $l.stick
  $v[8] = $l.brakeStab

  $out = @('!', $id)
  for($i=0;$i -lt $v.Count;$i++){ $out += (F $v[$i]) }
  return @{ ok=$true; id=$id; line=($out -join ' ') }
}

function Convert-Line($line) {
  $tok = @($line -split '\s+' | Where-Object { $_ -ne '' })
  if ($tok.Count -ne 37) { return @{ ok=$false; why="tokens=$($tok.Count)"; name=$tok[0] } }
  $name = $tok[0]
  if ($skip -contains $name) { return @{ ok=$false; why='skip'; name=$name } }

  $v = @([double]0); for($i=1;$i -lt $tok.Count;$i++) { $v += [double]::Parse($tok[$i], $ci) }
  if (Test-IsBike $name) { return Convert-BikeLine $name $v }

  if (-not $map.ContainsKey($name)) { return @{ ok=$false; why='unmapped'; name=$name } }
  $c = $classes[$map[$name]]

  $peak   = Clamp (0.30*$v[16] + 0.70*$c.grip) 0.90 2.00
  $slide  = Clamp ($peak*$c.slide) ($peak*0.80) ($peak*0.92)
  $slipHi = if ($map[$name] -eq 'truck') { 15.0 } else { 14.0 }
  $slip   = Clamp (0.50*$v[18] + 0.50*$c.slip) 10.5 $slipHi
  $spring = Clamp ($v[21]*$c.spring) 0.5 4.5
  $comp   = Clamp ($v[22]*$c.comp) 0.4 2.8
  $reb    = Clamp ([Math]::Max($v[23]*1.10, $comp*$c.reb)) 0.4 4.2
  $comz   = Clamp (0.25*$v[6] + 0.75*$c.comz) -0.34 -0.12
  $brake  = Clamp (0.25*$v[12] + 0.75*$c.brake) 0.30 0.90
  $bias   = Clamp (0.50*$v[13] + 0.50*$c.bias) 0.55 0.72
  $lock   = Clamp (0.50*$v[15] + 0.50*$c.lock) 30 42
  $su     = Clamp ($v[24]*$c.su) 0.06 0.32
  $sl     = Clamp ($v[25]*$c.sl) -0.32 -0.06
  $ws     = [Math]::Max($v[19], 0.18)
  $hand   = Clamp (0.50*$v[14] + 0.50*$c.hand) 0.20 0.95

  $tt = $v[7]
  $wbT = if ($tt -le 0.2) { 0.475 } elseif ($tt -ge 0.8) { 0.500 } else { 0.485 }
  if ($map[$name] -eq 'muscle') { $wbT += 0.005 }
  $wb = Clamp (0.50*$v[20] + 0.50*$wbT) 0.44 0.56

  $o = @($v)
  $o[6]=$comz; $o[12]=$brake; $o[13]=$bias; $o[14]=$hand; $o[15]=$lock
  $o[16]=$peak; $o[17]=$slide; $o[18]=$slip; $o[19]=$ws; $o[20]=$wb
  $o[21]=$spring; $o[22]=$comp; $o[23]=$reb; $o[24]=$su; $o[25]=$sl

  $out = @($name)
  for($i=1;$i -lt 37;$i++){ $out += (F $o[$i]) }
  return @{ ok=$true; name=$name; class=$map[$name]; line=($out -join ' ') }
}

$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$backup = Join-Path $g "_BUILD\backup-handling-v9-$stamp"
$report = @()
$totalChanged = 0
$totalLean = 0

$pairs = @(
  @{ stock="$g\common\data\handling.dat";    target="$g\update\common\data\handling.dat";    tag='IV' },
  @{ stock="$g\TLAD\common\data\handling.dat"; target="$g\update\TLAD\common\data\handling.dat"; tag='TLAD' },
  @{ stock="$g\TBoGT\common\data\handling.dat"; target="$g\update\TBoGT\common\data\handling.dat"; tag='TBoGT' }
)

if ($Apply) { New-Item -ItemType Directory -Force -Path $backup | Out-Null }

foreach($p in $pairs) {
  $stockLines = Get-Content -LiteralPath $p.stock
  $stockByName = @{}
  $stockLean = @{}
  foreach($l in $stockLines) {
    if ($l -match '^\s*!\s') {
      $n = (@($l -split '\s+' | Where-Object { $_ -ne '' }))[1]
      if (-not $stockLean.ContainsKey($n)) { $stockLean[$n] = $l }
    } elseif ($l -match '^\s*[A-Za-z]' -and $l -notmatch '^\s*;') {
      $n = (@($l -split '\s+' | Where-Object { $_ -ne '' }))[0]
      if (-not $stockByName.ContainsKey($n)) { $stockByName[$n] = $l }
    }
  }

  $targetLines = Get-Content -LiteralPath $p.target
  $outLines = New-Object System.Collections.Generic.List[string]
  $changed = 0
  $leanChanged = 0
  $restored = 0

  foreach($l in $targetLines) {
    if ($l -match '^\s*!\s') {
      $id = (@($l -split '\s+' | Where-Object { $_ -ne '' }))[1]
      if ($stockLean.ContainsKey($id)) {
        $r = Convert-BikeLean $stockLean[$id]
        if ($r.ok) { $outLines.Add($r.line); $leanChanged++; continue }
      }
      $outLines.Add($l); continue
    }

    if ($l -match '^\s*[A-Za-z]' -and $l -notmatch '^\s*;') {
      $n = (@($l -split '\s+' | Where-Object { $_ -ne '' }))[0]
      if ($stockByName.ContainsKey($n)) {
        $r = Convert-Line $stockByName[$n]
        if ($r.ok) {
          $outLines.Add($r.line); $changed++
          $report += [pscustomobject]@{ file=$p.tag; name=$n; class=$r.class; ok=$true }
          continue
        } elseif ($r.why -eq 'unmapped') {
          Write-Host "UNMAPPED [$($p.tag)] $n" -ForegroundColor Yellow
          $report += [pscustomobject]@{ file=$p.tag; name=$n; class='UNMAPPED'; ok=$false }
        }
        if (-not $r.ok) {
          $outLines.Add($stockByName[$n]); $restored++
          continue
        }
      }
    }
    $outLines.Add($l)
  }

  Write-Host ("{0}: {1} rows rewritten, {2} lean lines rewritten, {3} special rows restored to stock" -f $p.tag, $changed, $leanChanged, $restored)
  $totalChanged += $changed
  $totalLean += $leanChanged

  if ($Apply) {
    Copy-Item -LiteralPath $p.target -Destination (Join-Path $backup (($p.tag) + '.handling.dat')) -Force
    [IO.File]::WriteAllLines($p.target, $outLines, (New-Object Text.UTF8Encoding($false)))
  }
}

$report | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $env:TEMP 'handling-v9-report.csv')
Write-Host ("TOTAL: {0} rows, {1} lean lines" -f $totalChanged, $totalLean)
if ($Apply) { Write-Host "backup: $backup" }

Write-Host "`n=== sample cars ===" -ForegroundColor Cyan
foreach($n in 'ADMIRAL','BANSHEE','COMET','INFERNUS','SULTANRS','PATRIOT','BENSON','DUKES') {
  $sl = $null
  foreach($pl in (Get-Content -LiteralPath "$g\common\data\handling.dat")) { if ($pl -match "^\s*$n\s") { $sl = $pl; break } }
  if ($sl) { $r = Convert-Line $sl; if ($r.ok) { "{0,-10} [{1,-7}] {2}" -f $n,$r.class,$r.line } }
}
Write-Host "`n=== sample bikes ===" -ForegroundColor Cyan
foreach($n in 'NRG900','PCJ','SANCHEZ','BOBBER') {
  $sl = $null
  foreach($pl in (Get-Content -LiteralPath "$g\common\data\handling.dat")) { if ($pl -match "^\s*$n\s") { $sl = $pl; break } }
  if ($sl) { $r = Convert-Line $sl; if ($r.ok) { "{0,-10} [{1,-12}] {2}" -f $n,$r.class,$r.line } }
}
foreach($n in 'NRG900','PCJ','SANCHEZ','BOBBER') {
  $ll = $null
  foreach($pl in (Get-Content -LiteralPath "$g\common\data\handling.dat")) { if ($pl -match "^\s*!\s+$n\s") { $ll = $pl; break } }
  if ($ll) { $r = Convert-BikeLean $ll; if ($r.ok) { "! {0,-8} {1}" -f $n,$r.line } }
}
