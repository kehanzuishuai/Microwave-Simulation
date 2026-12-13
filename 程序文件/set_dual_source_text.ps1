param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("P3M1", "P3M2")]
    [string]$Excitation
)

$projectPath = "C:\Users\PC\Documents\Codex\2026-12-13\kan-k\work\HPlaneTee_WR90_Reconstructed_v3.aedt"
$text = [System.IO.File]::ReadAllText($projectPath)

$marker = "FieldType='NoIncidentWave'"
$start = $text.IndexOf($marker, [System.StringComparison]::Ordinal)
if ($start -lt 0) {
    throw "Dual-mode Solutions block was not found."
}

$blockStart = $text.LastIndexOf("`$begin 'Solutions'", $start, [System.StringComparison]::Ordinal)
$blockEnd = $text.IndexOf("`$end 'Solutions'", $start, [System.StringComparison]::Ordinal)
if ($blockStart -lt 0 -or $blockEnd -lt 0) {
    throw "Unable to isolate the dual-mode Solutions block."
}

$blockEnd += "`$end 'Solutions'".Length
$block = $text.Substring($blockStart, $blockEnd - $blockStart)
$lines = $block -split "`r?`n"

for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($lines[$i] -notmatch "SourceEntry\(ID=(\d+), Index=(\d+)") {
        continue
    }

    $portId = [int]$Matches[1]
    $modeIndex = [int]$Matches[2]
    $magnitude = "0W"

    if ($Excitation -eq "P3M1" -and $portId -eq 2 -and $modeIndex -eq 0) {
        $magnitude = "1W"
    }
    elseif ($Excitation -eq "P3M2" -and $portId -eq 2 -and $modeIndex -eq 1) {
        $magnitude = "1W"
    }

    $lines[$i] = $lines[$i] -replace "Magnitude='[^']*'", "Magnitude='$magnitude'"
}

$newBlock = $lines -join "`r`n"
$updated = $text.Substring(0, $blockStart) + $newBlock + $text.Substring($blockEnd)

$backup = "$projectPath.before_$Excitation.bak"
if (-not (Test-Path -LiteralPath $backup)) {
    Copy-Item -LiteralPath $projectPath -Destination $backup
}

[System.IO.File]::WriteAllText($projectPath, $updated, [System.Text.UTF8Encoding]::new($false))
Write-Output "SOURCE_CONFIG=$Excitation"
