# Settings shared by the host and a test VM
{
  lib,
  pkgs,
  username,
  user_desc,
  ...
}:
{
  system.stateVersion = "26.11";
  nixpkgs = {
    hostPlatform = lib.mkDefault "x86_64-linux";
    config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "microsoft-edge" ];
    overlays = [
      (_: prev: {
        betterleaks = prev.betterleaks.overrideAttrs (_: {
          version = "2.0.3";
          src = prev.fetchFromGitHub {
            owner = "betterleaks";
            repo = "betterleaks";
            tag = "v2.0.3";
            hash = "sha256-1Y9xWnatnJkayvBwbI9VZcqu8JSJ7GUFty5rz314jYo=";
          };
          vendorHash = "sha256-lpno7O9u27gSlCNjkEmPTXsqDKI8Q0/XdFmI0JAk/Ss=";
          ldflags = [
            "-s"
            "-X=github.com/betterleaks/betterleaks/v2/version.Version=2.0.3"
          ];
          postInstall = "";
        });
        metadata-cleaner = prev.metadata-cleaner.override {
          python3 = prev.python3.override {
            packageOverrides = _: pyPrev: {
              mat2 = pyPrev.mat2.overridePythonAttrs (_: {
                disabledTests = [ "test_all" ];
              });
            };
          };
        };
      })
    ];
  };

  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      trusted-users = [
        "root"
        "@wheel"
      ];
      auto-optimise-store = true;
      extra-substituters = [
        "https://nix-cache.duxlabs.dev"
        "https://catppuccin.cachix.org"
      ];
      extra-trusted-public-keys = [
        "dux-1:lrBykuzHKu9F6WsCbK83C9/uOrfqUY1kflRZtrUcMF0="
        "catppuccin.cachix.org-1:noG/4HkbhJb+lUAdKrph6LaozJvAeEEZj4N732IysmU="
      ];
    };

    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };

    optimise.automatic = true;
  };

  users = {
    mutableUsers = true;

    users.${username} = {
      isNormalUser = true;
      uid = 1000;
      linger = true;
      description = user_desc;
      extraGroups = [
        "wheel"
        "networkmanager"
        "podman"
      ];
      shell = pkgs.zsh;
    };
  };

  time.timeZone = "America/Toronto";

  i18n = {
    defaultLocale = "en_CA.UTF-8";
    extraLocales = [ "fr_CA.UTF-8/UTF-8" ];
  };

  console.keyMap = "us";

  fonts = {
    packages = with pkgs; [
      adwaita-fonts
      nerd-fonts.adwaita-mono
      google-fonts
    ];
    fontconfig.enable = true;
  };

  documentation.man.cache.enable = true;

  programs = {
    zsh.enable = true;
    dconf.enable = true;
    nix-ld.enable = true;
  };
}
