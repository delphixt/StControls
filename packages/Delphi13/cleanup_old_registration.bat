@echo off
setlocal
rem ============================================================
rem  Clean stale StControls package state for Delphi 13:
rem  un-suffixed StControlsDsgn.bpl / StControlsRun.bpl entries
rem  in Known Packages / Disabled Packages and the matching old
rem  files in the Delphi 13 Bpl / Dcp folders.
rem  The current packages StControlsDsgn_13 / StControlsRun_13
rem  are not touched. Close Delphi 13 first.
rem ============================================================
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0cleanup_old_registration.ps1"
if errorlevel 1 (
  echo.
  echo Cleanup failed.
  pause
  exit /b 1
)
echo.
pause
exit /b 0
