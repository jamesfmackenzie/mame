@echo off
rem ss-link.bat - launch linked MAME instances for SailorSat's Namco C139
rem               link-up (MAME pull request #13867, June 2025)
rem
rem Starts one MAME instance per cabinet/screen and wires them into a ring over
rem local network ports (instance 1 -> 2 -> ... -> N -> 1, ports 15111, 15112...).
rem Conveniences only; none change emulation. See docs\ss-link\README.md.
rem
rem Usage:
rem   ss-link.bat ridgeracf         Ridge Racer Full Scale, 3 screens
rem   ss-link.bat ridgera2          Ridge Racer 2, 2 players
rem   ss-link.bat raverace          Rave Racer, 2 players
rem   ss-link.bat ^<game^> ^<N^>        any other C139 game, N linked instances
rem
rem Driver's Eyes needs no launcher: namcoc139.exe driveyes
rem
rem ridgeracf: each instance's screen DIP switches are preset the first time
rem (from scripts\ss-link\cfg\). If you later change them in MAME's DIP menu,
rem delete ss-link-data\ridgeracf-N\cfg\ridgeracf.cfg to restore the preset.
rem
rem Set SS_LINK_LABEL_SECONDS=0 to turn off the on-screen role label.
rem Close each window to stop.

setlocal enabledelayedexpansion
cd /d "%~dp0"

if "%~1"=="" goto usage
set GAME=%~1
set COUNT=%~2
set MAME=namcoc139.exe
if not exist "%MAME%" set MAME=mame.exe
if not exist "%MAME%" (
  echo error: namcoc139.exe not found next to this script.
  exit /b 1
)

set L1=PLAYER 1& set L2=PLAYER 2& set L3=PLAYER 3& set L4=PLAYER 4
set L5=PLAYER 5& set L6=PLAYER 6& set L7=PLAYER 7& set L8=PLAYER 8
set PRESET=
if /i "%GAME%"=="ridgeracf" (
  set COUNT=3& set PRESET=1
  set L1=LEFT& set L2=CENTER& set L3=RIGHT
)
if /i "%GAME%"=="ridgera2" if "%COUNT%"=="" set COUNT=2
if /i "%GAME%"=="raverace" if "%COUNT%"=="" set COUNT=2
if /i "%GAME%"=="driveyes" (
  echo Driver's Eyes runs all three screens in one MAME instance: %MAME% driveyes
  exit /b 1
)
if "%COUNT%"=="" (
  echo error: no preset for %GAME%; give the number of linked instances, e.g. ss-link.bat %GAME% 2
  exit /b 1
)

set OVERLAY=-autoboot_script scripts\ss-link\overlay.lua
if "%SS_LINK_LABEL_SECONDS%"=="0" set OVERLAY=

set N1=left& set N2=center& set N3=right
for /l %%i in (1,1,%COUNT%) do (
  set /a LPORT=15110+%%i
  set /a RPORT=15110+%%i %% %COUNT% + 1
  set DATA=ss-link-data\%GAME%-%%i
  if not exist "!DATA!\cfg" mkdir "!DATA!\cfg"
  if defined PRESET if not exist "!DATA!\cfg\%GAME%.cfg" copy /y "scripts\ss-link\cfg\ridgeracf-!N%%i!.cfg" "!DATA!\cfg\%GAME%.cfg" >nul
  echo   [%%i] !L%%i!   port !LPORT! -^> !RPORT!   data=!DATA!
  set "SS_LINK_LABEL=!L%%i!"
  start "ss-link %GAME% %%i" "%MAME%" %GAME% -window -cfg_directory "!DATA!\cfg" -nvram_directory "!DATA!\nvram" -comm_localport !LPORT! -comm_remoteport !RPORT! -comm_localhost 0.0.0.0 -comm_remotehost 127.0.0.1 %OVERLAY%
  timeout /t 1 /nobreak >nul
)
exit /b 0

:usage
echo Usage: ss-link.bat ridgeracf ^| ridgera2 ^| raverace ^| ^<game^> ^<N^>
exit /b 1
