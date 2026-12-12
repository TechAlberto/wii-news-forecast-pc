Wii Forecast Channel - native PC port (PAL / WiiLink)
======================================================

Run
---
  run.bat              live weather from the WiiLink server (needs internet)
  run-offline.bat      the bundled PAL/UK forecast files, no internet

"Forecast Channel.bat" is the same as run.bat. You can also run
forecastchannel.exe directly from this folder; the DLLs and the
orig\HAFP data it needs are here.

The scripts use the PAL/UK settings (area EUR, country 110 = United
Kingdom, English), so the channel shows London and the other UK cities.
To use another country, change FORECASTCHANNEL_COUNTRY in the scripts:
the value is the Wii country code in the top byte, for example
0x31000000 = 49 = United States, 0x4E000000 = 78 = Germany.

On the first start the channel has no save file, so it opens the
forecast for the first city in the downloaded file (London). Change the
city in the settings screen as usual; the choice is saved in .\nand.

Offline, the clock starts on the day of the bundled forecast.bin, so
the sample forecast is always shown (the channel treats older files as
"unable to download"). Add --date YYYY-MM-DDTHH:MM to show another day.

Controls
--------
  Mouse             hover / click the buttons; wheel zooms/scrolls
  ENTER / SPACE / Z A
  X / Backspace     B (back)
  Arrow keys        rotate / move the globe, move the selection
  = or +            zoom in
  -                 zoom out
  1 / 2             buttons 1 and 2
  ESC or H          HOME button (Wii menu overlay)

Notes
-----
  - The mouse cursor is not drawn by the game yet. Hovering and clicking still
    work, so move the mouse over the buttons carefully.
  - First start creates a "nand" folder here for the game's save data.
  - The window is 16:9 by default. For 4:3 add --4:3, for 16:9 add --wide.
  - Use --lang en (or ja/de/fr/es/it/nl) to change the language.
  - Use --offline --news-dir news-local to run without the network.
  - Other options: forecastchannel.exe --help
  - If Windows shows a SmartScreen warning (the program is not code-signed),
    choose "More info" and then "Run anyway".

Files
-----
  orig\HAFP\contents   the PAL WiiLink Forecast Channel WAD contents
  news-local\1\110     the bundled UK forecast.bin / short.bin used offline
  nand                 save data, created on the first run
