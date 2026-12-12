# Wii News Channel & Forecast Channel — native PC ports

Two of the Wii's channel applications, rebuilt as ordinary Windows programs.
No emulator: the channels' own decompiled game code and NW4R libraries are
compiled for the PC, and a native backend takes the place of the Wii's SDK,
graphics, audio and networking layers.

Both ports run the **PAL WiiLink-patched WAD**: UK news and London weather,
the globe, the music, the remote-style controls and the original layouts.

| News Channel | Forecast Channel |
| --- | --- |
| ![News Channel: section list](docs/news-sections.png) | ![Forecast Channel: current weather](docs/weather-current.png) |
| ![News Channel: article](docs/news-article.png) | |

## Quick start

> **Ready-to-run download:** the
> [latest release](https://github.com/TechAlberto/wii-news-forecast-pc/releases/latest)
> bundles both programs in one ZIP.

Download the repository (green **Code** button → **Download ZIP**, or
`git clone https://github.com/TechAlberto/wii-news-forecast-pc.git`) and open
one of the two folders:

| Folder | Program | Start with |
| --- | --- | --- |
| `news\` | Wii News Channel | `run.bat` (live) or `run-offline.bat` |
| `weather\` | Wii Forecast Channel | `run.bat` (live) or `run-offline.bat` |

The `run.bat` scripts fetch today's data from the WiiLink servers and need an
internet connection. The `run-offline.bat` scripts use the bundled PAL/UK
sample data and work with no network at all.

There is nothing to install. Each folder contains the executable, the DLLs it
needs, the channel's WAD contents and its sample data, and can be moved or
copied anywhere.

> **Windows SmartScreen:** the programs are not code-signed. If Windows shows
> "Windows protected your PC", choose **More info** → **Run anyway**.

**Requirements:** Windows 10 or 11 (64-bit), a GPU with OpenGL 2.1 support and
about 70 MB of disk space per channel. The programs themselves are 32-bit.

## Controls

The mouse and keyboard act as a Wii Remote. The essentials:

| Input | Wii Remote |
| --- | --- |
| Mouse move / left click | pointer / **A** |
| Right click | **B** (back) |
| Arrow keys, Enter, Space, Z | +Control Pad, **A** |
| X, Backspace | **B** |
| Mouse wheel | scroll / zoom |
| Y / N | Yes / No on dialogs |
| S / G | slide show / globe (News) |
| `=` / `-` | zoom in / out (Forecast) |
| ESC or H | HOME button overlay |

The mouse cursor is not drawn by the game yet; hovering and clicking still
work. See `news\README.txt` and `weather\README.txt` for the full list,
country settings and the offline notes.

## What is included

### `news\` — Wii News Channel

* `newschannel.exe` plus its DLLs, with the channel's own icon and version info
* the PAL WiiLink `HAGE` WAD contents (`orig\HAGE`)
* the bundled UK news files for offline use (`news-local\v2\1\110`)
* `run.bat`, `run-offline.bat`, `News Channel.bat` and `README.txt`

Sections, headline lists, full articles with photos, the slide show and the
globe all work. The globe's dot pass was optimised for this port: the per-frame
texture hashing now samples pixels instead of reading the whole image, which
keeps the globe section at the display's ~60 Hz instead of being CPU-bound.

### `weather\` — Wii Forecast Channel

* `forecastchannel.exe` plus its DLLs
* the PAL WiiLink `HAFP` WAD contents (`orig\HAFP`)
* the bundled UK `forecast.bin` / `short.bin` for offline use
* `run.bat`, `run-offline.bat`, `Forecast Channel.bat` and `README.txt`

The channel boots to the current-conditions screen, downloads and converts the
live forecast, shows the daily forecast, the city globe and settings, and saves
the selected city. On a fresh start it opens London, the first UK city in the
downloaded file. Offline, the clock is moved to the date of the bundled
`forecast.bin`, because the channel rejects data it considers out of date; pass
`--date YYYY-MM-DDTHH:MM` to look at another day.

## Building from source

`source\news` and `source\forecast` are the two complete source trees. The PC
ports are 32-bit i686 MinGW-w64 builds on Windows; the same CMake projects also
target 32-bit x86 Linux (with the matching 32-bit SDL3, libcurl and OpenGL
development packages), although Windows is the configuration tested here.

Requirements:

* [devkitPro](https://devkitpro.org/) / MSYS2 with the **mingw-w64-i686**
  toolchain, CMake and Ninja
* 32-bit development packages of **SDL3**, **libcurl** and **OpenGL**
* Python 3 only for the helper tools, not for the build itself

News Channel:

```sh
cd source/news
cmake -S pc -B build-win32 -G Ninja
ninja -C build-win32
build-win32/newschannel.exe --help
```

The channel loads its assets at run time, so copy the contents next to the
source before running:

```text
news/orig  ->  source/news/orig
```

The four globe tables that the decompilation normally extracts from the DOL
(`build/HAGE/include/news/*.inc`) are already included, so the Wii decomp build
does not have to run first for the PC build.

Forecast Channel:

```sh
cd source/forecast
cmake -S pc -B build-win32 -G Ninja
ninja -C build-win32
build-win32/forecastchannel.exe --help
```

and copy `weather/orig` to `source/forecast/orig`.

For a Release build add `-DCMAKE_BUILD_TYPE=Release` to the `cmake` line. The
ship binaries in `news\` and `weather\` were built that way.

If CMake cannot find SDL3, point it at the installed package, for example
`-DSDL3_DIR=C:/devkitPro/msys2/mingw32/lib/cmake/SDL3`.

More detail on the shared PC backend, its options and its rules is in
[`source/news/docs/pc_port.md`](source/news/docs/pc_port.md). The News source
is the `pc-port` branch of
[hotlandsoftware/wii-news-channel](https://github.com/hotlandsoftware/wii-news-channel);
the Forecast source grafts the
[doldecomp/forecast](https://github.com/doldecomp/forecast) game code onto the
same backend.

## How it works

The channels were decompiled into C/C++ and the result is compiled natively, so
the game logic — scenes, layouts, text, the globe, the remote handling — is the
original code. The platform layer is new:

* **GX → OpenGL** for the graphics, including the channel's texture formats and
  the NW4R layout engine
* **AX / NW4R snd → SDL3 audio** for music and sound effects
* **RVL OS, memory, files, NAND, PAD/KPAD, VI, DVD, CNT, NWC24** replaced by a
  PC backend; the networking layer uses libcurl to talk to WiiLink
* the Wii's 16-bit `wchar_t`, big-endian file formats and 4-byte pointers are
  preserved where the game's data structures depend on them

The News port is based on the existing `pc-port` branch, extended with Windows
support, the globe optimisation and the program icon. The Forecast port reuses
that backend and adds the Forecast game code, its endian conversions, its
smaller `forecast.bin`/`short.bin` handling and a minimal driver (the Forecast
channel has no Operations Guide viewer here).

## Notes and limitations

* The HOME Menu and the Operations Guide viewer are not available: they are
  separate PowerPC programs on the console.
* The pointer cursor is not drawn yet, but mouse input works.
* Live mode talks to [WiiLink](https://www.wiilink24.com/), a community revival
  of the retired WiiConnect24 services. It is not run by Nintendo and can be
  unavailable or change.
* The scripts default to the PAL/UK settings (country `110` / `0x6E000000`,
  English). Change `NEWSCHANNEL_COUNTRY` or `FORECASTCHANNEL_COUNTRY` to use
  another country, e.g. `0x31000000` for the United States.
* The first run creates a `nand` folder beside the executable for save data.
* The ports include the extracted channel data; see the legal note below.

## Credits

* [hotlandsoftware/wii-news-channel](https://github.com/hotlandsoftware/wii-news-channel)
  — the News Channel decompilation and its `pc-port` branch, which this port
  builds on.
* [doldecomp/forecast](https://github.com/doldecomp/forecast) — the Forecast
  Channel decompilation.
* [WiiLink](https://www.wiilink24.com/) — the patched PAL WADs and the revived
  news and forecast servers.
* [decomp-toolkit](https://github.com/encounter/decomp-toolkit),
  [devkitPro](https://devkitpro.org/), SDL3, libcurl and the other open-source
  libraries the ports link against.
* Nintendo — the original News Channel and Forecast Channel.

## Legal

The port source code and the build/tooling changes in this repository are
released under the same CC0 1.0 dedication as the decompilation projects. The
**channel data is not**: the layouts, textures, fonts, music, models and the
extracted WAD contents are Nintendo's copyrighted material. They are included
only so that the two programs in this repository can run as demonstrated, and
they are not covered by the CC0 dedication.

This is an unofficial preservation project. It is not affiliated with,
sponsored or endorsed by Nintendo or WiiLink. Do not sell it or the included
assets. If you are a rights holder and want the data removed, open an issue and
it will be taken down.

## Repository layout

```text
news/                 runnable News Channel (Windows)
weather/              runnable Forecast Channel (Windows)
source/news/          News Channel source (decompilation + PC backend)
source/forecast/      Forecast Channel source (decompilation + PC backend)
docs/                 screenshots
```
