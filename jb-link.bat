@echo off
rem jb-link.bat - launch John Bennett's Namco System 22 link-up (Feb 2023), Windows
rem
rem Same wiring as the linkup*.bat files in John Bennett's MameJB_2_22.zip
rem (see docs\jb-link\original\): same ports, cfg/nvram folders and ring order.
rem Adds: one command per game, ridgeracf DIP switches preset on first run,
rem and an on-screen role label for the first few seconds.
rem
rem Usage:
rem   jb-link.bat ridgeracf   Ridge Racer Full Scale, 3 screens (bad-ROM set)
rem   jb-link.bat ridgera2    Ridge Racer 2, 2 players
rem   jb-link.bat raverace    Rave Racer, 2 players
rem
rem Set JB_LINK_LABEL_SECONDS=0 to turn the role label off.

setlocal
cd /d "%~dp0"

set "MAME="
for %%B in (namcos22.exe mamenamcos22.exe mame.exe) do if not defined MAME if exist "%%B" set "MAME=%%B"
if not defined MAME (
	echo error: no MAME binary found next to this script.
	exit /b 1
)

set "OVERLAY=-autoboot_script scripts\jb-link\overlay.lua"
if "%JB_LINK_LABEL_SECONDS%"=="0" set "OVERLAY="
set "COMMON=-window -comm_localhost 0.0.0.0 -comm_remotehost 127.0.0.1 %OVERLAY%"

if /i "%~1"=="ridgeracf" goto ridgeracf
if /i "%~1"=="ridgera2" goto twoplayer
if /i "%~1"=="raverace" goto twoplayer
echo usage: jb-link.bat ridgeracf ^| ridgera2 ^| raverace
exit /b 1

:ridgeracf
rem First run only: copy the preset PCB-select DIP switch for each instance.
rem (If you have changed it since, set it back in the Tab menu: Machine Configuration / DIP Switches.)
if not exist cfg\ridgeracf.cfg  (mkdir cfg  2>nul & copy /y scripts\jb-link\cfg\ridgeracf-pcb1.cfg cfg\ridgeracf.cfg  >nul)
if not exist cfg2\ridgeracf.cfg (mkdir cfg2 2>nul & copy /y scripts\jb-link\cfg\ridgeracf-pcb2.cfg cfg2\ridgeracf.cfg >nul)
if not exist cfg3\ridgeracf.cfg (mkdir cfg3 2>nul & copy /y scripts\jb-link\cfg\ridgeracf-pcb3.cfg cfg3\ridgeracf.cfg >nul)
rem linkup1_to_2.bat
set "JB_LINK_LABEL=LEFT (PCB 1)"
start "LEFT" "%MAME%" ridgeracf -cfg_directory cfg -nvram_directory nvram1 -comm_localport 15111 -comm_remoteport 15112 %COMMON%
timeout /t 1 /nobreak >nul
rem linkup2_to_3.bat
set "JB_LINK_LABEL=CENTER (PCB 2)"
start "CENTER" "%MAME%" ridgeracf -cfg_directory cfg2 -nvram_directory nvram2 -comm_localport 15112 -comm_remoteport 15113 %COMMON%
timeout /t 1 /nobreak >nul
rem linkup3_to_1.bat
set "JB_LINK_LABEL=RIGHT (PCB 3)"
start "RIGHT" "%MAME%" ridgeracf -cfg_directory cfg3 -nvram_directory nvram3 -comm_localport 15113 -comm_remoteport 15111 %COMMON%
exit /b 0

:twoplayer
rem linkup1_to_2.bat
set "JB_LINK_LABEL=PLAYER 1"
start "PLAYER 1" "%MAME%" %~1 -cfg_directory cfg -nvram_directory nvram1 -comm_localport 15111 -comm_remoteport 15112 %COMMON%
timeout /t 1 /nobreak >nul
rem linkup2_to_1.bat
set "JB_LINK_LABEL=PLAYER 2"
start "PLAYER 2" "%MAME%" %~1 -cfg_directory cfg2 -nvram_directory nvram2 -comm_localport 15112 -comm_remoteport 15111 %COMMON%
exit /b 0
