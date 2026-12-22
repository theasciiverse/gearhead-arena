# Changes from upstream

This is the Asciiverse packaging of [GearHead: Arena](https://github.com/jwvhewitt/gearhead-1)
by Joseph Hewitt, the first roguelike mecha RPG (2005), in Free Pascal.
Upstream is the `upstream` remote; this build is upstream's `master` at
`df7b603` (2024-09-29), 1.310 plus later fixes, in its ASCII version
(no SDL). LGPL-3.0-or-later (`license.txt`). The `asciiverse` branch
carries the changes below.

## Code

- **Settings folder.** The game makes its settings and save folder,
  ~/.config/gharena, with MkDir, one level only: when ~/.config did not
  exist yet it stopped at start with "EInOutError: File not found". It
  now uses ForceDirectories, which makes the parents too.

## Packaging (new files)

- `asciiverse/build.sh`: `fpc gharena.pas`, the ASCII version. Free
  Pascal links the Linux binary fully static (its own runtime, no libc).
- `asciiverse/gharena`, `asciiverse/stage.sh`: av's start script and the
  archive layout. The game reads GameData, Series, Design and doc from the
  current folder, so the start script changes into `lib/`; settings and
  saves stay in the player's ~/.config/gharena as upstream has it.
  `Image/` is left out: only the SDL version uses it.
- `asciiverse/nfpm.yaml`: .deb, .rpm, .apk and Arch packages named
  `gearhead-arena`, installed in /usr/lib/gharena.
- `asciiverse/record-preview.sh`, `asciiverse/drive.py`: the catalog
  preview, played by a script in a tmux pane.
- Windows x64 and ARM64 (since v1.310+20240929-av.3), the same ASCII
  version, which draws in the Windows console through Free Pascal's
  Video and Keyboard units (upstream's own code also has Windows
  settings: `%USERPROFILE%\gharena` by default):
  - `asciiverse/build-windows.sh` cross-compiles both on Linux. Free
    Pascal 3.2 has no ARM64 Windows target, so it builds a Free Pascal
    development compiler (3.3.1, pinned by commit) from source, with its
    win64 cross compilers for x86-64 and AArch64, RTL and packages
    (clang is the AArch64 assembler); Free Pascal links Windows programs
    itself, and they import only `kernel32` and `user32`. The game's
    source needed no change for it.
  - `asciiverse/gharena-win.pas`: the start program, `gharena.exe` at the
    top of the archive, doing what `asciiverse/gharena` does: it changes
    into `lib\` and starts the game there, with `%APPDATA%\gharena` as its
    settings and save folder (the game's first argument names it).
  - `asciiverse/stage.sh <target>` lays out the Windows archive.
- macOS ARM64 on the Intel runner (since v1.310+20240929-av.3; GitHub's arm64 macOS
  runners were often not available): `asciiverse/build-macos-arm64.sh`
  builds a Free Pascal 3.2.2 aarch64-darwin cross compiler, RTL and
  packages from the release source with Homebrew's fpc and Xcode's
  tools, then `gharena` with it. No source change.
- `.github/workflows/release.yml`: builds all of it on a tag.

## Not built

- The SDL (graphical) version.
