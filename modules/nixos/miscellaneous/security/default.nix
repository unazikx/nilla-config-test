{
  systemInfo,
  pkgs,
  lib,
  ...
}:

{
  config = {
    security = {
      polkit.enable = true;
      soteria.enable = true;

      sudo.enable = false;
      sudo-rs = {
        enable = true;

        execWheelOnly = true;
        wheelNeedsPassword = true;

        extraRules = [
          {
            users = [ systemInfo.userName ];

            groups = [ "wheel" ];
            runAs = "root";

            commands = [
              {
                command = lib.getExe pkgs.brightnessctl;
                options = [ "NOPASSWD" ];
              }
              {
                command = lib.getExe' pkgs.coreutils "tee";
                options = [ "NOPASSWD" ];
              }
            ];
          }
        ];
      };

      pam.services =
        lib.genAttrs
          [
            "su"
            "sudo"
            "login"
            "greetd"
          ]
          (_: {
            fprintAuth = true;
          });
    };
  };
}
