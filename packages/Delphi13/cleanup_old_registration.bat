@echo off
setlocal
rem ============================================================
rem  Remove stale registration of the old StControls *_13 packages
rem  (StControlsDsgn_13 / StControlsRun_13) so the current
rem  StControlsDsgn.bpl / StControlsRun.bpl can be installed.
rem  Close Delphi 13 first.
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
