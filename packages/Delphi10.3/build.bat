@echo off
setlocal
rem ============================================================
rem  StControls - build script for Delphi 10.3 Rio (compiler 33.0)
rem
rem  Usage:  build.bat
rem  Set ST_DCC32 to override the dcc32.exe path, e.g.
rem      set ST_DCC32=D://Delphi//bin//dcc32.exe
rem ============================================================

set "DCC32="
if defined ST_DCC32 set "DCC32=%ST_DCC32%"
if not defined DCC32 if exist "C:\\Program Files (x86)\Embarcadero\Studio\20.0\bin\dcc32.exe" set "DCC32=C:\\Program Files (x86)\Embarcadero\Studio\20.0\bin\dcc32.exe"
if not defined DCC32 if exist "D:\\Program Files (x86)\Embarcadero\Studio\20.0\bin\dcc32.exe" set "DCC32=D:\\Program Files (x86)\Embarcadero\Studio\20.0\bin\dcc32.exe"
if not defined DCC32 set "DCC32=dcc32"

cd /d "%~dp0"

if exist "StControlsRun.dcp" del /q "StControlsRun.dcp"
if exist "StControlsDsgn.dcp" del /q "StControlsDsgn.dcp"

echo ============================================
echo  [1/2] Building runtime package StControlsRun.dpk ...
echo ============================================
"%DCC32%" -B StControlsRun.dpk
if errorlevel 1 goto :fail
echo      -^> StControlsRun.bpl OK

echo.
echo ============================================
echo  [2/2] Building design package StControlsDsgn.dpk ...
echo ============================================
"%DCC32%" -B StControlsDsgn.dpk
if errorlevel 1 goto :fail
echo      -^> StControlsDsgn.bpl OK

echo.
echo  Build finished. See ..\..\README.md for installation steps.
exit /b 0

:fail
echo.
echo  Build failed. Check the dcc32.exe path or open the .dpk in the IDE.
exit /b 1
