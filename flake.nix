{
  description = "Kiro CLI - AI-assisted development in your terminal";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils, ... }:
    let systems = [ "x86_64-linux" "aarch64-linux" ];
    in flake-utils.lib.eachSystem systems (system:
      let pkgs = nixpkgs.legacyPackages.${system};
      in {
        packages = import ./default.nix { inherit system pkgs; };
        apps.default =
          flake-utils.lib.mkApp { drv = self.packages.${system}.default; };
      }) // {
        overlays.default = final: prev: {
          kiro-cli = (import ./default.nix {
            pkgs = final;
            system = prev.stdenv.hostPlatform.system;
          }).default;
        };
      };
}
