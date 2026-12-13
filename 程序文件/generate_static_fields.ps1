$ErrorActionPreference = "Stop"

$work = "C:\Users\PC\Documents\Codex\2026-12-13\kan-k\work"
$out = Join-Path $work "final_figures\static"
New-Item -ItemType Directory -Force -Path $out | Out-Null

$cscript = Join-Path $env:SystemRoot "System32\cscript.exe"
$setSources = Join-Path $work "set_sources_new.vbs"
$exportPlot = Join-Path $work "export_field_plot.vbs"

function Set-Sources([string]$mode) {
    & $cscript //nologo $setSources $mode
    if ($LASTEXITCODE -ne 0) { throw "Source setup failed: $mode" }
}

function Export-Plot(
    [string]$design,
    [string]$plotName,
    [string]$quantity,
    [string]$folder,
    [string]$intrinsic,
    [string]$output,
    [string]$geometry,
    [string]$objectName,
    [string]$view
) {
    & $cscript //nologo $exportPlot $design $plotName "Setup1 : LastAdaptive" `
        $quantity $folder $intrinsic $output "1600" "900" $geometry $objectName $view
    if ($LASTEXITCODE -ne 0) { throw "Field export failed: $plotName" }
}

# 10 GHz, P3 Mode 1 input
Set-Sources "single_P3"
Export-Plot "SingleMode_8p2_to_12p4GHz" "S_10G_P3_MagE" "Mag_E" "E Field" `
    "Freq='10GHz' Phase='0deg'" (Join-Path $out "10GHz_P3_Mode1_MagE.png") "Volume" "MainGuide" "isometric"
Export-Plot "SingleMode_8p2_to_12p4GHz" "S_10G_P3_VectorE" "Vector_E" "E Field" `
    "Freq='10GHz' Phase='0deg'" (Join-Path $out "10GHz_P3_Mode1_VectorE.png") "Volume" "MainGuide" "isometric"
Export-Plot "SingleMode_8p2_to_12p4GHz" "S_10G_P3_MagH" "Mag_H" "H Field" `
    "Freq='10GHz' Phase='0deg'" (Join-Path $out "10GHz_P3_MagH.png") "Volume" "MainGuide" "isometric"
Export-Plot "SingleMode_8p2_to_12p4GHz" "S_10G_P3_VectorH" "Vector_H" "H Field" `
    "Freq='10GHz' Phase='0deg'" (Join-Path $out "10GHz_P3_VectorH.png") "Volume" "MainGuide" "isometric"
Export-Plot "SingleMode_8p2_to_12p4GHz" "S_10G_P3_Poynting" "Vector_RealPoynting" "Jvol" `
    "Freq='10GHz' Phase='0deg'" (Join-Path $out "10GHz_P3_RealPoynting.png") "Volume" "MainGuide" "isometric"

# 10 GHz, P1/P2 same and opposite phase
Set-Sources "single_P1P2_0"
Export-Plot "SingleMode_8p2_to_12p4GHz" "S_10G_P1P2_0_MagE" "Mag_E" "E Field" `
    "Freq='10GHz' Phase='0deg'" (Join-Path $out "10GHz_P1_P2_0deg_MagE.png") "Volume" "MainGuide" "isometric"
Export-Plot "SingleMode_8p2_to_12p4GHz" "S_10G_P1P2_0_VectorE" "Vector_E" "E Field" `
    "Freq='10GHz' Phase='0deg'" (Join-Path $out "10GHz_P1_P2_0deg_VectorE.png") "Volume" "MainGuide" "isometric"

Set-Sources "single_P1P2_180"
Export-Plot "SingleMode_8p2_to_12p4GHz" "S_10G_P1P2_180_MagE" "Mag_E" "E Field" `
    "Freq='10GHz' Phase='0deg'" (Join-Path $out "10GHz_P1_P2_180deg_MagE.png") "Volume" "MainGuide" "isometric"
Export-Plot "SingleMode_8p2_to_12p4GHz" "S_10G_P1P2_180_VectorE" "Vector_E" "E Field" `
    "Freq='10GHz' Phase='0deg'" (Join-Path $out "10GHz_P1_P2_180deg_VectorE.png") "Volume" "MainGuide" "isometric"

# 14 GHz dual mode, P3 Mode 1 and Mode 2
Set-Sources "dual_P3M1"
Export-Plot "DualMode_13p5_to_14p5GHz" "D_14G_P3M1_MagE" "Mag_E" "E Field" `
    "Freq='14GHz' Phase='0deg'" (Join-Path $out "14GHz_P3_Mode1_MagE.png") "Volume" "MainGuide" "isometric"
Export-Plot "DualMode_13p5_to_14p5GHz" "D_14G_P3M1_VectorE" "Vector_E" "E Field" `
    "Freq='14GHz' Phase='0deg'" (Join-Path $out "14GHz_P3_Mode1_VectorE.png") "Volume" "MainGuide" "isometric"

Set-Sources "dual_P3M2"
Export-Plot "DualMode_13p5_to_14p5GHz" "D_14G_P3M2_MagE" "Mag_E" "E Field" `
    "Freq='14GHz' Phase='0deg'" (Join-Path $out "14GHz_P3_Mode2_MagE.png") "Volume" "MainGuide" "isometric"
Export-Plot "DualMode_13p5_to_14p5GHz" "D_14G_P3M2_VectorE" "Vector_E" "E Field" `
    "Freq='14GHz' Phase='0deg'" (Join-Path $out "14GHz_P3_Mode2_VectorE.png") "Volume" "MainGuide" "isometric"

# Port cross-section E-field plots
$ports = @(
    @("dual_P1M1", "P1", "Mode1", "left"),
    @("dual_P1M2", "P1", "Mode2", "left"),
    @("dual_P2M1", "P2", "Mode1", "right"),
    @("dual_P2M2", "P2", "Mode2", "right"),
    @("dual_P3M1", "P3", "Mode1", "front"),
    @("dual_P3M2", "P3", "Mode2", "front")
)

foreach ($p in $ports) {
    Set-Sources $p[0]
    Export-Plot "DualMode_13p5_to_14p5GHz" ("Port_" + $p[1] + "_" + $p[2]) "Vector_E" "E Field" `
        "Freq='14GHz' Phase='0deg'" (Join-Path $out ("Port_" + $p[1] + "_" + $p[2] + ".png")) `
        "Surface" $p[1] $p[3]
}

Write-Output "STATIC_FIELD_EXPORT_DONE"
