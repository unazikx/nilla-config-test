{
  nillaConfig,
  systemInfo,
  inputs,
  lib,
  ...
}:

{
  _module.args = {
    systemInfo = {
      hostName = "starship";
      userName = "amogus";
      hostPlatform = "x86_64-linux";
    };
  };

  imports = lib.flatten [
    [
      nillaConfig.modules.nixos.hjem
      nillaConfig.modules.nixos.base16
      nillaConfig.modules.nixos.locales
      nillaConfig.modules.nixos.amd-cpu
      nillaConfig.modules.nixos.amd-gpu
      nillaConfig.modules.nixos.bluetooth
      nillaConfig.modules.nixos.boot
      nillaConfig.modules.nixos.network
      nillaConfig.modules.nixos.powermanagement
      nillaConfig.modules.nixos.sound
      nillaConfig.modules.nixos.zram
      nillaConfig.modules.nixos.locales
      nillaConfig.modules.nixos.minimal
      nillaConfig.modules.nixos.nix-config
      nillaConfig.modules.nixos.security
      nillaConfig.modules.nixos.users
    ]

    [
      inputs.disko.result.nixosModules.disko
    ]

    ./disko.nix
    ./theme.nix
  ];

  networking.hostName = lib.mkForce systemInfo.hostName;
  nixpkgs.hostPlatform = lib.mkDefault systemInfo.hostPlatform;
}
