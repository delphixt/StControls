# Cleanup old StControls *_13 package registration (Delphi 13)
#
# The pre-merge Delphi 13 packages were named StControlsDsgn_13 / StControlsRun_13.
# They contain the same units (StControlsReg, StTimeEdit, InlineEdit, StToast*) as
# the current StControlsDsgn / StControlsRun, so the two sets cannot be loaded
# together:
#   Cannot load package 'StControlsDsgn'. It contains unit 'StControlsReg',
#   which is also contained in package 'StControlsDsgn_13'.
#
# Close Delphi 13 first, then run from this folder:
#   powershell -ExecutionPolicy Bypass -File cleanup_old_registration.ps1
#
# Old files are moved to %TEMP%\StControls_old13_backup_<timestamp> and the stale
# Known Packages values are removed, so the current StControlsDsgn can be installed.

$ErrorActionPreference = 'Stop'

$bases = @('StControlsDsgn_13', 'StControlsRun_13')
$publicRoot = Join-Path $env:PUBLIC 'Documents\Embarcadero\Studio\37.0'

if (Get-Process -Name 'bds' -ErrorAction SilentlyContinue) {
    throw 'Delphi 13 (bds.exe) is running. Close it first, then run this script again.'
}

$backup = Join-Path $env:TEMP ('StControls_old13_backup_' + (Get-Date -Format 'yyyyMMdd_HHmmss'))
New-Item -ItemType Directory -Path $backup -Force | Out-Null

foreach ($sub in @('Bpl', 'Dcp')) {
    $ext = if ($sub -eq 'Bpl') { '.bpl' } else { '.dcp' }
    foreach ($base in $bases) {
        $file = Join-Path (Join-Path $publicRoot $sub) ($base + $ext)
        if (Test-Path -LiteralPath $file) {
            Move-Item -LiteralPath $file -Destination (Join-Path $backup ($base + $ext)) -Force
            Write-Host "backed up  : $file"
        }
    }
}

foreach ($key in @('Known Packages', 'Known Packages x64')) {
    $path = "HKCU:\Software\Embarcadero\BDS\37.0\$key"
    if (-not (Test-Path -LiteralPath $path)) { continue }
    foreach ($name in @((Get-Item -LiteralPath $path).GetValueNames())) {
        if ($name -match '\\StControls(Dsgn|Run)_13\.bpl$') {
            Remove-ItemProperty -LiteralPath $path -Name $name
            Write-Host "unregistered: $name"
        }
    }
}

Write-Host ''
Write-Host "Done. Old files were moved to: $backup"
Write-Host 'Now start Delphi 13, build StControlsRun.dpk / StControlsDsgn.dpk and Install StControlsDsgn.dpk.'
