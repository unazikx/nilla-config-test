{
  systemInfo,
  pkgs,
  lib,
  config,
  ...
}:

let
  hashedPasswordFile = config.sopsnix."password";
in

{
  config = {
    services.getty = lib.mkForce {
      autologinUser = systemInfo.userName;
      autologinOnce = true;
    };

    users = {
      defaultUserShell = if config.programs.fish.enable then pkgs.fish else pkgs.bash;

      groups.${systemInfo.userName} = { };
      groups.media = { };

      users.${systemInfo.userName} = {
        isNormalUser = true;
        uid = 1000;

        home = "/home/${systemInfo.userName}";
        createHome = true;

        extraGroups = [
          # keep-sorted start
          "adbusers"
          "audio"
          "deluge"
          "docker"
          "gamemode"
          "input"
          "libvirtd"
          "media"
          "minecraft"
          "networkmanager"
          "podman"
          "qbittorrent"
          "suwayomi"
          "terraria"
          "transmission"
          "users"
          "video"
          "wheel"
          # keep-sorted end
        ];

        # inherit
        #   hashedPasswordFile
        #   ;

        description = "NixOS system user, owner of ${systemInfo.userName}!";
      };

      users.root = {
        initialHashedPassword = lib.mkForce null;

        # inherit
        #   hashedPasswordFile
        #   ;
      };

      users.media = {
        isSystemUser = true;
        group = "media";
      };
    };
  };
}
