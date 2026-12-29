{
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    (inputs.nixpkgs.outPath + "/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix")
  ];

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    extra-substituters = [
      "https://nix-cache.duxlabs.dev"
      "https://catppuccin.cachix.org"
    ];
    extra-trusted-public-keys = [
      "dux-1:lrBykuzHKu9F6WsCbK83C9/uOrfqUY1kflRZtrUcMF0="
      "catppuccin.cachix.org-1:noG/4HkbhJb+lUAdKrph6LaozJvAeEEZj4N732IysmU="
    ];
  };

  environment.etc."framework-nixos".source = inputs.self.outPath;

  environment.systemPackages = with pkgs; [
    disko
    sops
    age
    go-task
    vim
    tmux
  ];
}
