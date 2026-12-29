# QEMU test VM (`nix run .#vm` / `task vm`)
{
  lib,
  inputs,
  username,
  ...
}:
{
  imports = [
    (inputs.nixpkgs.outPath + "/nixos/modules/virtualisation/qemu-vm.nix")
    ./common.nix
    ./framework/desktop.nix
    ./framework/services.nix
    ./framework/flatpak.nix
  ];

  networking = {
    hostName = "framework-vm";
    networkmanager.enable = true;
  };

  users.users.${username}.initialPassword = "nixos";

  hardware = {
    enableRedistributableFirmware = lib.mkForce false;
    bluetooth.enable = lib.mkForce false;
  };

  services = {
    fwupd.enable = lib.mkForce false;
    btrfs.autoScrub.enable = lib.mkForce false;
    fstrim.enable = lib.mkForce false;
    displayManager.autoLogin = {
      enable = true;
      user = username;
    };
  };

  virtualisation = {
    graphics = true;
    memorySize = 8192;
    cores = 4;
    diskSize = 24576;
    qemu.options = [
      "-vga"
      "none"
      "-device"
      "virtio-vga-gl"
      "-display"
      "gtk,gl=on"
    ];
  };
}
