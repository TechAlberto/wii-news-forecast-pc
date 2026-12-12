# Source trees

Two complete source trees live here.

| Folder | What it is |
| --- | --- |
| `news/` | the Wii News Channel decompilation and its native PC backend |
| `forecast/` | the Wii Forecast Channel game code on the same PC backend |

Both build a 32-bit x86 program with CMake and Ninja. On Windows the tested
configuration is the i686 MinGW-w64 toolchain from devkitPro/MSYS2; on Linux the
same projects want 32-bit SDL3, libcurl and OpenGL development packages.

## News Channel

```sh
cd news
cmake -S pc -B build-win32 -G Ninja
ninja -C build-win32
```

The program loads its assets at run time. Copy the WAD contents from the
runnable package first:

```sh
cp -r ../news/orig ./orig
```

`orig/HAGE/contents` is what `--contents` wants, and `orig/HAGE/sys/main.dol`
(the channel's DOL) is used for the data the decompilation takes from it. The
four generated globe tables (`build/HAGE/include/news/*.inc`) are checked in so
the Wii decompilation build does not have to run first.

The architecture, options and code rules are documented in
[`news/docs/pc_port.md`](news/docs/pc_port.md). `news/README.md` is the
upstream decompilation README.

## Forecast Channel

```sh
cd forecast
cmake -S pc -B build-win32 -G Ninja
ninja -C build-win32
```

Copy its assets the same way:

```sh
cp -r ../weather/orig ./orig
```

`orig/HAFP/contents` is the Forecast Channel's WAD contents. The globe tables
for the Forecast game code are in `forecast/assets/` and are part of the
source tree.

## Release builds

Add `-DCMAKE_BUILD_TYPE=Release` when configuring. The executables in `news/`
and `weather/` at the top of the repository are Release builds.

## Game data

No original game code or assets belong to the decompilation repositories
themselves. The extracted channel data in the runnable packages is Nintendo's;
see the legal note in the top-level `README.md`.
