# kiro-cli-nix

Nix flake for [Kiro CLI](https://kiro.dev) - AI-assisted development in your terminal.

## Usage

### Run directly

```bash
nix run github:YOUR_USERNAME/kiro-cli-nix
```

### Install to profile

```bash
nix profile install github:YOUR_USERNAME/kiro-cli-nix
```

### Specific version

```bash
nix run github:YOUR_USERNAME/kiro-cli-nix#"1.24.0"
```

### Add to flake.nix

```nix
{
  inputs.kiro-cli.url = "github:YOUR_USERNAME/kiro-cli-nix";

  outputs = { nixpkgs, kiro-cli, ... }: {
    # Use the overlay
    nixosConfigurations.myhost = nixpkgs.lib.nixosSystem {
      modules = [{
        nixpkgs.overlays = [ kiro-cli.overlays.default ];
        environment.systemPackages = [ pkgs.kiro-cli ];
      }];
    };
  };
}
```

### Home Manager

```nix
{ inputs, ... }: {
  home.packages = [ inputs.kiro-cli.packages.x86_64-linux.default ];
}
```

## Supported platforms

- x86_64-linux
- aarch64-linux

## Adding new versions

Edit `sources.json` to add new versions. The format follows the pattern from [mitchellh/zig-overlay](https://github.com/mitchellh/zig-overlay).
