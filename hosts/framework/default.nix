{
  config,
  pkgs,
  username,
  ...
}:
{
  imports = [
    ../common.nix
    ./networking.nix
    ./desktop.nix
    ./services.nix
    ./flatpak.nix
    ./quadlet.nix
    ./secrets.nix
  ];

  boot = {
    supportedFilesystems = [
      "exfat"
      "ntfs"
    ];

    loader = {
      efi.canTouchEfiVariables = true;
      efi.efiSysMountPoint = "/boot";
      limine = {
        enable = true;
        maxGenerations = 5;
        secureBoot = {
          enable = true;
          autoGenerateKeys = true;
          autoEnrollKeys.enable = true;
        };
      };

      timeout = 3;
    };
    tmp.cleanOnBoot = true;
  };

  # No disk swap: zram only (see ./disk-config.nix).
  zramSwap = {
    enable = true;
    memoryPercent = 50;
  };

  users.users.${username}.hashedPasswordFile = config.sops.secrets.mpersico_password_hash.path;

  hardware.framework.laptop13.audioEnhancement.enable = true;

  environment.systemPackages = [
    pkgs.sbctl
  ];
}
