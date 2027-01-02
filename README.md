<p align="center"><img src="icon.png" width="128" alt=""></p>

<h1 align="center">Legacy of Flan: Online Arena</h1>

*Legacy of Flan: Online Arena* (2003) by Scott Cawthon is the last version of his online
role-playing game *Legacy of Flan 2*, with an arena. Its server is gone; this starts one on your own
PC, so that you can play it alone. It also comes with the edition of
[Kliktopia](https://kliktopia.org), for playing over the internet. This runs the Windows version on
Linux with Wine.

- [What you need](#what-you-need)
- [NixOS](#nixos) · [Debian, Ubuntu, Mint](#debian-ubuntu-mint) · [Fedora](#fedora) ·
  [Arch](#arch) · [Other Linux](#other-linux) · [Windows](#windows) · [macOS](#macos)
- [Playing](#playing)
- [How it works](#how-it-works)
- [If something doesn't work](#if-something-doesnt-work)
- [Licenses](#licenses)

## What you need

The game itself, `Legacy of Flan Online Arena v9.zip`. It is not in the git repository; the zip
version of this project has it, unpacked, in the folder `Game`.

| File | SHA-256 |
| --- | --- |
| `LOFARENA9.exe` | `7fcd69ed2202b470f90203ac0a713bd297b6134fcc3b13d452f60757db4ff5c5` |
| `LOFARENA9-kliktopia.exe` | `8bae2bdb143420ad3aca80481568eacd52c342503db657d487349c1f41d21a96` |
| `cncs232.dll` | `4448cb76a65999e8122fbd1a430c1ee77d9949985be95bc37e11b26752951921` |
| `server.exe` | `a7e2c34b6a4154e37f880de13e77071567e58229e97319eae32f3fa52685bac0` |
| `Run Legacy of Flan Online Arena (Kliktopia Edition).bat` | `38e4c206e344876fa5b1715ffb0926e67aeaf2df73a35420c8fe129af549a873` |
| `How to play LOF Online on the Kiktopia server.txt` | `a4f2a65cdb27113522eac8cf6cce2c663d1e06f09e26b4008577cad457994bf1` |
| `How to play using a VM.txt` | `a51b38c558a7cf95936d3034c79dc6a6116e66ef5d81a8416960766a03674002` |
| `Kliktopia readme and disclaimer.txt` | `078268957adda1e341136c47fb76af6a49b5201ccc5f2456088a9d54a41f9377` |
| `flaninfo.rtf` | `00e661a76caaf4a20b867c0cc99ff229f4c97308bbc5bb39ba27feccd6a2e9d9` |
| `screenshot.png` | `5cefeb6a5569c673d31c49902cc6135023cfe8981d4944accac954a6fb52a8d4` |

Also about 0.4 GB of disk space.

## NixOS

To just try it, without installing anything on your system (needs flakes turned on):

```sh
nix run github:KaleniG/legacy-of-flan-arena -- install ~/Downloads/"Legacy of Flan Online Arena v9.zip"
nix run github:KaleniG/legacy-of-flan-arena
```

To install it, add the flake and turn it on:

```nix
# flake.nix
inputs.legacy-of-flan-arena = {
  url = "github:KaleniG/legacy-of-flan-arena";
  inputs.nixpkgs.follows = "nixpkgs";
};
```

```nix
# NixOS configuration
imports = [ inputs.legacy-of-flan-arena.nixosModules.default ];
programs.legacy-of-flan-arena.enable = true;
hardware.graphics.enable32Bit = true;  # the game is a 32-bit program
```

or, with Home Manager:

```nix
imports = [ inputs.legacy-of-flan-arena.homeManagerModules.default ];
programs.legacy-of-flan-arena.enable = true;
```

Rebuild, then install the game itself once:

```sh
legacy-of-flan-arena install ~/Downloads/"Legacy of Flan Online Arena v9.zip"
```

After that, *Legacy of Flan: Online Arena* is in your app menu.

From the zip, without GitHub: `url = "path:/where/you/unpacked/it";`, or `nix run path:. -- install`
and then `nix run path:.` in the unpacked folder.

Options, with their defaults:

```nix
programs.legacy-of-flan-arena = {
  gameFolder = null;  # where the game goes; e.g. "$HOME/Games/LegacyOfFlanArena"
                      # null: ~/.local/share/legacy-of-flan-arena
  package = …;        # the launcher itself
};
```

There is also `overlays.default`, which adds `pkgs.legacy-of-flan-arena`.

## Debian, Ubuntu, Mint

```sh
sudo dpkg --add-architecture i386 && sudo apt update
sudo apt install wine wine32:i386 7zip xdotool gcc libx11-dev xwayland libxrandr-dev zenity iproute2 fluidsynth fluid-soundfont-gm
```

Then, in the folder with this README:

```sh
./legacy-of-flan-arena install    # with the file or a folder behind it, if it is somewhere else
./legacy-of-flan-arena menu       # adds it to your app menu
./legacy-of-flan-arena            # starts it
```

## Fedora

```sh
sudo dnf install wine 7zip xdotool gcc libX11-devel xorg-x11-server-Xwayland libXrandr-devel zenity iproute fluidsynth fluid-soundfont-gm
```

Then the same three commands as for [Debian](#debian-ubuntu-mint).

## Arch

```sh
sudo pacman -S wine 7zip xdotool gcc libx11 xorg-xwayland libxrandr zenity iproute2 fluidsynth soundfont-fluid
```

Then the same three commands as for [Debian](#debian-ubuntu-mint).

## Other Linux

Install Wine 10 or newer with support for 32-bit programs, and `7z` (or `bsdtar`) for the archive,
`xdotool`, `gcc` with the headers of X11, `Xwayland`, `zenity`, `ip` (iproute2), `fluidsynth` with a
sound font. Then use the same three commands as for [Debian](#debian-ubuntu-mint).

## Windows

The script isn't for it. Unpack the file and start `LOFARENA9.exe`. Not tested here.

## macOS

[CrossOver](https://www.codeweavers.com/crossover) may run it, with the same steps as on Windows.
Not tested here.

## Playing

Press Enter to go through the story and the title screen. Arrow keys walk, Enter goes on.
`flaninfo.rtf` in the game's folder explains more. Escape or Alt + F4 leaves the game.

**Full screen or a small window:** the game asks when it starts. To skip the question, right-click
the game in the app menu, or run `legacy-of-flan-arena play` or `legacy-of-flan-arena window`. The
game's picture has 800x600 points, and the window shows it half as large again; for another size,
put it behind, for example `legacy-of-flan-arena window 1000x750`. The window needs a desktop with
Wayland.

All commands:

```
legacy-of-flan-arena                  start the game; asks whether to use full screen or a window
legacy-of-flan-arena play             start it in full screen
legacy-of-flan-arena window [SIZE]    start it in a window, 1200x900 if you don't say how large
legacy-of-flan-arena                  play alone, with a server of its own
legacy-of-flan-arena online           play over the internet, on the server of kliktopia.org
legacy-of-flan-arena install [FILE]   set everything up
legacy-of-flan-arena menu             add the game to the app menu (not needed on NixOS)
legacy-of-flan-arena status           show what is installed where
```

Everything, also your progress, is in `~/.local/share/legacy-of-flan-arena`; to keep it somewhere
else, set `LEGACYOFFLANARENA_DIR` to that folder, or `gameFolder` on [NixOS](#nixos). To remove
everything, delete that folder and, if you used `menu`, also
`~/.local/share/applications/legacy-of-flan-arena.desktop` and
`~/.local/share/icons/hicolor/256x256/apps/legacy-of-flan-arena.png`.

## How it works

The game gets a Wine folder of its own. It is not changed in any way.

**Full screen.** The game switches the screen to a small resolution. With Wine's setting
`EmulateModeset`, Wine enlarges the picture instead, and the real screen stays as it is.

**The server.** The game was made to be played over the internet, and its server is long gone. But
the program of the server came with the game. So the script starts both in a network of their own
(`unshare`), in which your PC has the addresses where the game looks for the server. Nothing leaves
your PC, and there are no other players. Some systems don't allow such networks for everybody, for
example Ubuntu since 24.04; there, the game starts without a server.

**Kliktopia.** The people of [kliktopia.org](https://kliktopia.org) changed a copy of the game so
that it connects to their server, and that is what `online` starts. It really connects to the
internet: others can see the name you choose and what you write.

**The small window.** The game itself only knows full screen. For the window, it gets an X server of
its own (`Xwayland`), which is that window: the game fills its screen as always, and that is just
the window. `frame.c` gives the window the name and icon of the game, and keeps its size.

**While it starts,** the game shows a small window and white areas before its picture. `cover.c`, a
small program, keeps the screen black until the picture is there.

**A screen of its own.** Wine draws the enlarged picture of this game at the left edge of the
screen, but the mouse acts as if it was in the middle. So the script starts the game in an X server
of its own (`Xwayland`, in full screen), where it can move the window to the middle. This needs a
desktop with Wayland; elsewhere, the game starts without it.

**The music.** It is MIDI: only notes, no sound. Windows has a synthesizer that plays them, Wine
doesn't. So the script starts [FluidSynth](https://www.fluidsynth.org) together with the game. The
instruments come from a sound font: with Nix, that is [GeneralUser
GS](https://schristiancollins.com/generaluser.php), elsewhere the one of your system, so the music
may sound a bit different there.

Tested in December 2026 with Wine 11.21 on NixOS with GNOME. The other systems are not tested.

## If something doesn't work

- **"the game is already open", but it isn't:** something of Wine is still running;
  `WINEPREFIX=~/.local/share/legacy-of-flan-arena/wine wineserver -k` ends it.
- **To see what Wine says:** start it from a terminal with `WINEDEBUG=` in front; the messages are then
  in `wine.log` in the game's folder.

## Licenses

- The script, the Nix files and this text: [MIT](LICENSE).
- The game and its pictures, including the one in `icon.png`: © Scott Cawthon. This project has nothing to do
  with them. Please don't upload the game here or ask for it in the issues.
- GeneralUser GS, which only the Nix package uses: © S. Christian Collins, under
  [its own free license](https://github.com/mrbumpy409/GeneralUser-GS/blob/main/documentation/LICENSE.txt).

`./make-zip "Legacy of Flan Online Arena v9.zip"` packs this project together with the game into a zip in `dist/`, or in the
folder you name behind it, for your own computers (needs `zip` and `7z`).
