{ lib
, stdenv
, makeWrapper
, makeDesktopItem
, copyDesktopItems
, winePackages
  # Not called "wine", or callPackage would fill in the stable 11.0.
, winePackage ? (if lib.versionAtLeast winePackages.stable.version "11.21" then winePackages.stable else winePackages.unstable)
, coreutils
, findutils
, gnugrep
, gnused
, libx11
, libxrandr
, libnotify
, p7zip
, util-linux
, xdotool
, xwayland
, zenity
, fluidsynth
, soundfont-generaluser-gs
, bash
, iproute2
  # Where the game is kept, e.g. "$HOME/Games/LegacyOfFlanArena".
  # null: ~/.local/share/legacy-of-flan-arena
, gameFolder ? null
}:

let
  wrapperArgs = [
    "--set" "LEGACYOFFLANARENA_PACKAGED" "1"
    "--prefix" "PATH" ":" (lib.makeBinPath [
      winePackage coreutils findutils gnugrep gnused libnotify p7zip util-linux xdotool xwayland zenity bash iproute2 fluidsynth
    ])
  ] ++ lib.optionals (gameFolder != null) [
    # Double quotes, so that $HOME in it works.
    "--run" ''export LEGACYOFFLANARENA_DIR="''${LEGACYOFFLANARENA_DIR:-${gameFolder}}"''
  ];
in
stdenv.mkDerivation {
  pname = "legacy-of-flan-arena";
  version = "1.0.0";

  src = lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.unions [ ./legacy-of-flan-arena ./icon.png ./frame.c ./cover.c ];
  };

  nativeBuildInputs = [ makeWrapper copyDesktopItems ];
  buildInputs = [ libx11 libxrandr ];
  dontConfigure = true;
  buildPhase = ''
    runHook preBuild
    $CC -O2 -Wall -Wextra -shared -fPIC -o frame.so frame.c -ldl
    $CC -O2 -Wall -Wextra -o cover cover.c -lX11 -lXrandr
    runHook postBuild
  '';

  desktopItems = [
    (makeDesktopItem {
      name = "legacy-of-flan-arena";
      desktopName = "Legacy of Flan: Online Arena";
      comment = "Flan against flan";
      exec = "legacy-of-flan-arena choose";
      icon = "legacy-of-flan-arena";
      categories = [ "Game" ];
      startupWMClass = "lofarena9.exe";
      actions.full = { name = "Play in Full Screen"; exec = "legacy-of-flan-arena play"; };
      actions.window = { name = "Play in a Small Window"; exec = "legacy-of-flan-arena window"; };
      actions.online = { name = "Play Online (Kliktopia)"; exec = "legacy-of-flan-arena online"; };
    })
  ];

  installPhase = ''
    runHook preInstall
    install -Dm755 legacy-of-flan-arena $out/bin/legacy-of-flan-arena
    install -Dm644 icon.png $out/share/icons/hicolor/256x256/apps/legacy-of-flan-arena.png
    install -Dm755 frame.so $out/libexec/legacy-of-flan-arena/frame.so
    install -Dm755 cover $out/libexec/legacy-of-flan-arena/cover
    runHook postInstall
  '';

  postFixup = ''
    wrapProgram $out/bin/legacy-of-flan-arena ${lib.escapeShellArgs wrapperArgs} --set LEGACYOFFLANARENA_FRAME $out/libexec/legacy-of-flan-arena/frame.so --set LEGACYOFFLANARENA_COVER $out/libexec/legacy-of-flan-arena/cover --set LEGACYOFFLANARENA_SOUNDFONT ${soundfont-generaluser-gs}/share/soundfonts/GeneralUser-GS.sf2
  '';

  meta = {
    description = "Setup and launcher for Legacy of Flan: Online Arena (2003) with Wine; the game itself is not included";
    homepage = "https://github.com/KaleniG/legacy-of-flan-arena";
    license = lib.licenses.mit;
    mainProgram = "legacy-of-flan-arena";
    platforms = [ "x86_64-linux" ];
  };
}
