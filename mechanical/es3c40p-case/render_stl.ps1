# render_stl.ps1 — targets Windows PowerShell 5.1 + OpenSCAD 2021.01
$osc = "C:\Program Files (x86)\OpenSCAD-2021.01\openscad.com"
if (-not (Test-Path $osc)) { $osc = "C:\Program Files (x86)\OpenSCAD-2021.01\openscad.exe" }
New-Item -ItemType Directory -Force -Path stl | Out-Null
Remove-Item stl\*.stl -ErrorAction SilentlyContinue
$parts = [ordered]@{ front="front_bezel"; back="back_tub"; led="led_window_module";
                     stand="desk_stand"; coupon="fit_test_coupon"; gauge="hole_pattern_gauge";
                     skeleton="skeleton_fit_gauges" }
foreach ($p in $parts.GetEnumerator()) {
  Write-Host "Rendering $($p.Value) ..."
  $d = 'part=\"' + $p.Key + '\"'
  & $osc -o "stl\$($p.Value).stl" --export-format binstl -D $d es3c40p_case.scad
  if ($LASTEXITCODE -ne 0) { throw "OpenSCAD failed: $($p.Key)" }
}
