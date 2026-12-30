{
  description = "Legacy of Flan: Online Arena (2003), on today's Linux";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" ];
      forAll = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      packages = forAll (pkgs: rec {
        legacy-of-flan-arena = pkgs.callPackage ./package.nix { };
        default = legacy-of-flan-arena;
      });

      overlays.default = final: _prev: {
        legacy-of-flan-arena = final.callPackage ./package.nix { };
      };

      # programs.legacy-of-flan-arena.enable = true;
      nixosModules.default = import ./nix/module.nix [ "environment" "systemPackages" ];
      homeManagerModules.default = import ./nix/module.nix [ "home" "packages" ];

      checks = forAll (pkgs: {
        build = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
        shellcheck = pkgs.runCommand "shellcheck" { } ''
          ${pkgs.shellcheck}/bin/shellcheck ${./legacy-of-flan-arena} ${./make-zip}
          touch $out
        '';
      });
    };
}
