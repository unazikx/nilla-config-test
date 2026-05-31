{
  config,
  pins,
  systems,
}:

let
  # INFO:
  # nixpkgs bracnhes config
  configuration = {
    allowUnfree = true;
  };

  mkOverride =
    src:
    config.inputs.flake-compat.result.load {
      inherit src;
    };

  # INFO:
  # idk why it should be that
  nixpkgs = mkOverride config.inputs.nixpkgs.src;
in

{
  config.inputs = {
    nixpkgs = {
      settings = {
        inherit systems configuration;
      };
    };

    disko = {
      settings.inputs = {
        inherit nixpkgs;
      };
    };

    hjem = {
      settings.inputs = {
        inherit nixpkgs;
        nix-darwin = null;
      };
    };

    hjem-rum = {
      settings.inputs = {
        inherit nixpkgs;
        hjem = pins.hjem;
        nix-darwin = null;
      };
    };

    sopsnix = {
      settings.inputs = {
        inherit nixpkgs;
      };
    };

    nixos-hardware = {
      settings.inputs = {
        inherit nixpkgs;
      };
    };
  };
}
