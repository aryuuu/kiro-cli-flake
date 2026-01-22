{ pkgs ? import <nixpkgs> { }, system ? builtins.currentSystem, }:
let
  inherit (pkgs) lib;
  sources = builtins.fromJSON (lib.strings.fileContents ./sources.json);

  mkKiroCli = { url, sha256, version }:
    pkgs.stdenv.mkDerivation {
      pname = "kiro-cli";
      inherit version;

      src = pkgs.fetchurl { inherit url sha256; };

      nativeBuildInputs = [ pkgs.autoPatchelfHook ];
      buildInputs = [ pkgs.stdenv.cc.cc.lib pkgs.zlib ];

      sourceRoot = "kirocli";

      installPhase = ''
        install -Dm755 bin/kiro-cli $out/bin/kiro-cli
      '';

      meta = with lib; {
        description = "Kiro CLI - AI-assisted development in your terminal";
        homepage = "https://kiro.dev";
        # license = licenses.unfree;
        platforms = [ "x86_64-linux" "aarch64-linux" ];
        mainProgram = "kiro-cli";
      };
    };

  packages = lib.attrsets.mapAttrs (version: platforms:
    mkKiroCli {
      inherit version;
      inherit (platforms.${system}) url sha256;
    }) (lib.attrsets.filterAttrs (k: v: builtins.hasAttr system v) sources);

  latest = lib.lists.last
    (builtins.sort (x: y: (builtins.compareVersions x y) < 0)
      (builtins.attrNames packages));
in packages // { default = packages.${latest}; }
