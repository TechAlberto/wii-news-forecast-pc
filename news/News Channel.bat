@echo off
rem Wii News Channel - native PC port (PAL / WiiLink)
rem Live news from the WiiLink server.
setlocal
set NEWSCHANNEL_COUNTRY=0x6E000000
cd /d "%~dp0"
"%~dp0newschannel.exe" --boot --nand-dir "%~dp0nand"
if errorlevel 1 pause
endlocal
