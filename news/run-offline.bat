@echo off
rem Wii News Channel - native PC port (PAL / WiiLink)
rem Offline: uses the sample PAL/UK news files in .\news-local.
setlocal
set NEWSCHANNEL_COUNTRY=0x6E000000
cd /d "%~dp0"
"%~dp0newschannel.exe" --boot --offline --news-dir "%~dp0news-local" --nand-dir "%~dp0nand"
if errorlevel 1 pause
endlocal
