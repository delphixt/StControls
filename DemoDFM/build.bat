@echo off
setlocal
rem ============================================================
rem  StControls DFM Demo - build script (Delphi 7 / 2007 / 10.3 / 13)
rem
rem  Usage:  build.bat
rem  Set ST_DCC32 to override the dcc32.exe path, e.g.
rem      set ST_DCC32=D:/Program Files (x86)/Embarcadero/Studio/37.0/bin/dcc32.exe
rem  Otherwise the script picks the first compiler found:
rem      Delphi 13 (C: then D:), Delphi 7 (C: then D:), then dcc32 on PATH.
rem ============================================================

set "DCC32="
if defined ST_DCC32 set "DCC32=%ST_DCC32%"
if not defined DCC32 if exist "C:/Program Files (x86)/Embarcadero/Studio/37.0/bin/dcc32.exe" set "DCC32=C:/Program Files (x86)\Embarcadero\Studio\37.0\bin\dcc32.exe"
if not defined DCC32 if exist "D:/Program Files (x86)/Embarcadero/Studio/37.0/bin/dcc32.exe" set "DCC32=D:/Program Files (x86)\Embarcadero\Studio\37.0\bin\dcc32.exe"
if not defined DCC32 if exist "C:/Program Files (x86)/Borland/Delphi7/Bin/DCC32.EXE" set "DCC32=C:/Program Files (x86)\Borland\Delphi7\Bin\DCC32.EXE"
if not defined DCC32 if exist "D:/Program Files (x86)/Borland/Delphi7/Bin/DCC32.EXE" set "DCC32=D:/Program Files (x86)\Borland\Delphi7\Bin\DCC32.EXE"
if not defined DCC32 set "DCC32=dcc32"

cd /d "%~dp0"

if not exist "StControlsDemoDFM.res" (
  for %%I in ("%DCC32%") do set "BINDIR=%%~dpI"
  if exist "%BINDIR%brcc32.exe" "%BINDIR%brcc32.exe" StControlsDemoDFM.rc
)

echo ============================================
echo  Building StControlsDemoDFM.dpr ...
echo ============================================
"%DCC32%" -B -Q -U".." StControlsDemoDFM.dpr
if errorlevel 1 goto :fail

echo.
echo ============================================
echo  Running self test ...
echo ============================================
"StControlsDemoDFM.exe" --selftest "%~dp0selftest.log"
if errorlevel 1 goto :selftest_fail
findstr /b "RESULT" "%~dp0selftest.log"
echo  Report: %~dp0selftest.log
echo.
echo  Build finished. Run StControlsDemoDFM.exe to explore the demo.
exit /b 0

:selftest_fail
echo.
echo  Self test FAILED. See %~dp0selftest.log
findstr /b "RESULT" "%~dp0selftest.log"
exit /b 1

:fail
echo.
echo  Build failed. Check the dcc32.exe path (set ST_DCC32=...) or open the .dpr in the IDE.
exit /b 1
