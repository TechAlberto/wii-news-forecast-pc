Wii News Channel - native PC port (PAL / WiiLink)
================================================

Run
---
  run.bat              live news from the WiiLink server (needs internet)
  run-offline.bat      the bundled sample PAL/UK news files, no internet

"News Channel.bat" is the same as run.bat. You can also run
newschannel.exe directly from this folder; the DLLs and the orig\HAGE
data it needs are here.

The scripts use the PAL/UK settings (country 110 = United Kingdom,
English), so the channel shows UK news. To use another country, change
NEWSCHANNEL_COUNTRY in the scripts: the value is the Wii country code in
the top byte, for example 0x31000000 = 49 = United States,
0x4E000000 = 78 = Germany.

Offline, the channel uses the newest of the bundled news.bin.* files
(the WiiLink PAL/UK download) and its pictures from news-local. The
slide show and the globe work without the network.

Controls
--------
  Mouse             hover / click the buttons; wheel scrolls
  ENTER / SPACE / Z A
  X / Backspace     B (back)
  Arrow keys        move the selection, rotate the globe
  Y / N             Yes / No
  S                 slide show
  G                 globe view
  R                 reset
  ESC or H          HOME button (Wii menu overlay)

Notes
-----
  - The mouse cursor is not drawn by the game yet. Hovering and clicking still
    work, so move the mouse over the buttons carefully.
  - First start creates a "nand" folder here for the game's save data.
  - The window is 16:9 by default. For 4:3 add --4:3, for 16:9 add --wide.
  - Use --lang en (or ja/de/fr/es/it/nl) to change the language.
  - Use --offline --news-dir news-local to run without the network.
  - Other options: newschannel.exe --help
  - If Windows shows a SmartScreen warning (the program is not code-signed),
    choose "More info" and then "Run anyway".

Files
-----
  orig\HAGE\contents   the PAL WiiLink News Channel WAD contents
  news-local\v2\1\110  the bundled UK news.bin files used offline
  nand                 save data, created on the first run
