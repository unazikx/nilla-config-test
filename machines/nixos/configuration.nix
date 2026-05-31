{
  nillaConfig,
  lib,
  ...
}:

let
  inherit (nillaConfig.modules)
    nixos
    ;
in

{
  _module.args = {
    info = {
      hostName = "amogus";
      userName = "starship";
    };
  };

  imports = lib.flatten [
    nixos.common
    ./disko.nix
  ];
}
