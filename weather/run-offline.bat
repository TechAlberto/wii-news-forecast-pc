@echo off
rem Wii Forecast Channel - native PC port (PAL / WiiLink)
rem Offline: uses the bundled PAL/UK forecast.bin and short.bin.
setlocal
set FORECASTCHANNEL_AREA=eur
set FORECASTCHANNEL_COUNTRY=0x6E000000
set FORECASTCHANNEL_LANG=en
cd /d "%~dp0"
"%~dp0forecastchannel.exe" --contents "%~dp0orig\HAFP\contents" --offline --news-dir "%~dp0news-local" --nand-dir "%~dp0nand"
if errorlevel 1 pause
endlocal
