let
  pins = import ./npins;
  nilla = import pins.nilla;
  systems = [ "x86_64-linux" ];
in

nilla.create (
  { config }:
  {
    # WARN:
    # https://github.com/nilla-nix/nilla/issues/44
    includes = [
      ./inputs.nix
      "${pins.nilla-utils}/modules" # custom fork
    ];

    config = {
      generators = {
        inputs = { inherit pins; };

        nixos = {
          folder = ./machines;

          args = {
            nillaConfig = config;
            nillaPins = pins;
          };

          modules = with config.inputs; [
            sopsnix.result.nixosModules.sops
            disko.result.nixosModules.disko
            hjem.result.nixosModules.hjem
          ];
        };

        nixosModules = {
          folder = ./modules/nixos;
          recursive = true;
        };

        hjemModules = {
          folder = ./modules/hjem;
          recursive = true;
        };

        packages = {
          folder = ./packages;
          inherit systems;
        };
      };

      # INFO:
      # for access in nilla includes
      # watch ./inputs.nix
      __module__.args.dynamic = {
        inherit (config) inputs;
        inherit pins systems;
      };
    };
  }
)
