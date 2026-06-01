{
  pkgs,
  lib,
  ...
}:

{
  config = {
    programs = {
      nano.enable = false;
      command-not-found.enable = false;
    };

    environment = {
      defaultPackages = lib.mkForce [ ];

      systemPackages = [
        pkgs.helix
        pkgs.killall
        pkgs.wget
      ];
    };

    documentation = {
      dev.enable = false;
      doc.enable = false;
      info.enable = false;
      man.enable = false;
      nixos.enable = false;
    };

    systemd = {
      generators.systemd-ssh-generator = "/dev/null";

      sockets = {
        sshd-unix-local.enable = lib.mkForce false;
        sshd-vsock.enable = lib.mkForce false;
      };
    };

    system = {
      disableInstallerTools = true;
      tools.nixos-rebuild.enable = true;
    };
  };
}
