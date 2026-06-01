{
  systemInfo,
  pkgs,
  lib,
  config,
  ...
}:
{
  config = {
    environment.systemPackages = [
      pkgs.hydra-check
      # pkgs.own.hasher
    ];

    nix = {
      package = pkgs.lixPackageSets.stable.lix;

      settings = {
        warn-dirty = false;
        auto-optimise-store = true;

        max-jobs = 2;
        cores = 2;

        experimental-features = [
          "nix-command"
          "flakes"
        ];

        trusted-users = [
          systemInfo.userName
          "@wheel"
        ];

        substituters = lib.mkForce [
          "https://mirror.yandex.ru/nixos"
          "https://xache.cachix.org"
          "https://niri.cachix.org"
          "https://nix-gaming.cachix.org"
          "https://freesmlauncher.cachix.org"
          "https://unmojang.cachix.org"
          "https://lunaislazier.cachix.org"
          "https://winapps.cachix.org"
        ];

        trusted-public-keys = lib.mkForce [
          "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
          "xache.cachix.org-1:InoMKnvFvDh+J5gFNHN1mmUONxvYJqFImLJY8/bl9YA="
          "niri.cachix.org-1:Wv0OmO7PsuocRKzfDoJ3mulSl7Z6oezYhGhR+3W2964="
          "nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9svXaZF/Ees8vCUUs4="
          "freesmlauncher.cachix.org-1:Jcp5Q9wiLL+EDv8Mh7c6L9xGk+lXr7/otpKxMOuBuDs="
          "unmojang.cachix.org-1:OfHnbBNduZ6Smx9oNbLFbYyvOWSoxb2uPcnXPj4EDQY="
          "lantian:EeAUQ+W+6r7EtwnmYjeVwx5kOGEBpjlBfPlzGlTNvHc="
          "winapps.cachix.org-1:HI82jWrXZsQRar/PChgIx1unmuEsiQMQq+zt05CD36g="
        ];
      };

      # > githubToken.age | githubToken.yaml
      # access-tokens = github.com=23ac...b289
      # extraOptions = ''
      #   !include ${config.sopstem."nixAccessTokens"}
      # '';
    };

    nixpkgs.overlays = [
      (_f: p: {
        inherit (p.lixPackageSets.stable)
          # keep-sorted start
          colmena
          nix-eval-jobs
          nix-fast-build
          nixpkgs-review
          # keep-sorted end
          ;
      })
    ];

    # system.build = {
    #   nixos-rebuild = lib.mkForce pkgs.own.nixos-rebuild;
    # };

    # sops.templates = {
    #   "nixAccessTokens" = {
    #     owner = systemInfo.userName;
    #     content = ''
    #       access-tokens = github.com=${config.sops.placeholder."tokens/github"}
    #     '';
    #   };
    # };
  };
}
