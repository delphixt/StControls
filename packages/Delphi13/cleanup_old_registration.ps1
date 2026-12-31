# Clean up stale StControls package state for Delphi 13
#
# Background: the Delphi 13 packages are StControlsRun_13 / StControlsDsgn_13
# (unique file names, so they cannot be shadowed by the Delphi 7
# StControlsRun.bpl that sits earlier in PATH). Intermediate builds of this
# repository used the un-suffixed names StControlsDsgn.bpl / StControlsRun.bpl
# inside the Delphi 13 Bpl folder; those collide with Delphi 7's BPLs and with
# the _13 packages. A package that failed to load is also recorded under
# "Disabled Packages" and then skipped on later IDE starts.
#
# This script, run while Delphi 13 is closed:
#   * unregisters un-suffixed StControlsDsgn.bpl / StControlsRun.bpl from
#     Known Packages (the _13 entries are kept),
#   * removes StControlsDsgn*.bpl / StControlsRun*.bpl entries from
#     Disabled Packages (so the _13 packages load again),
#   * moves the stale un-suffixed StControlsDsgn.bpl / StControlsRun.bpl and
#     their .dcp files out of the Delphi 13 Bpl / Dcp folders into a backup
#     directory under %TEMP%.
#
# Close Delphi 13 first, then run cleanup_old_registration.bat (or:
#   powershell -ExecutionPolicy Bypass -File cleanup_old_registration.ps1)

$ErrorActionPreference = 'Stop'

$publicRoot = Join-Path $env:PUBLIC 'Documents\Embarcadero\Studio\37.0'

if (Get-Process -Name 'bds' -ErrorAction SilentlyContinue) {
    throw 'Delphi 13 (bds.exe) is running. Close it first, then run this script again.'
}

$backup = Join-Path $env:TEMP ('StControls_old13_backup_' + (Get-Date -Format 'yyyyMMdd_HHmmss'))
New-Item -ItemType Directory -Path $backup -Force | Out-Null
$moved = 0

# 1. Stale un-suffixed files in the Delphi 13 package folders
foreach ($sub in @('Bpl', 'Dcp')) {
    $ext = if ($sub -eq 'Bpl') { '.bpl' } else { '.dcp' }
    foreach ($base in @('StControlsDsgn', 'StControlsRun')) {
        $file = Join-Path (Join-Path $publicRoot $sub) ($base + $ext)
        if (Test-Path -LiteralPath $file) {
            Move-Item -LiteralPath $file -Destination (Join-Path $backup ($base + $ext)) -Force
            Write-Host "backed up   : $file"
            $moved++
        }
    }
}

# 2. Known Packages: drop un-suffixed entries only (_13 entries are current)
foreach ($key in @('Known Packages', 'Known Packages x64')) {
    $path = "HKCU:\Software\Embarcadero\BDS\37.0\$key"
    if (-not (Test-Path -LiteralPath $path)) { continue }
    foreach ($name in @((Get-Item -LiteralPath $path).GetValueNames())) {
        if ($name -match '\\StControls(Dsgn|Run)\.bpl$') {
            Remove-ItemProperty -LiteralPath $path -Name $name
            Write-Host "unregistered: $name"
        }
    }
}

# 3. Disabled Packages: let the _13 packages load again after earlier failures
foreach ($key in @('Disabled Packages', 'Disabled Packages x64')) {
    $path = "HKCU:\Software\Embarcadero\BDS\37.0\$key"
    if (-not (Test-Path -LiteralPath $path)) { continue }
    foreach ($name in @((Get-Item -LiteralPath $path).GetValueNames())) {
        if ($name -match '\\StControls(Dsgn|Run)(_13)?\.bpl$') {
            Remove-ItemProperty -LiteralPath $path -Name $name
            Write-Host "re-enabled  : $name"
        }
    }
}

Write-Host ''
if ($moved -eq 0) {
    Write-Host 'Nothing to move. Stale state (if any) was removed from the registry.'
    Remove-Item -LiteralPath $backup -Force -ErrorAction SilentlyContinue
} else {
    Write-Host "Done. Old files were moved to: $backup"
}
Write-Host 'Now start Delphi 13 and install StControlsDsgn_13.dpk (Build StControlsRun_13.dpk first).'
