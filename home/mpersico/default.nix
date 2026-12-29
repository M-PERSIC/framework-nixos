{
  inputs,
  username,
  ...
}:
{
  imports = [
    inputs.catppuccin.homeModules.catppuccin
    inputs.dms.homeModules.dank-material-shell
    inputs.dms-plugin-registry.homeModules.default
    ./packages.nix
    ./shell.nix
    ./programs.nix
    ./desktop.nix
    ./niri.nix
    ./quadlet.nix
  ];

  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "26.11";
    sessionVariables.TERMINAL = "ghostty";
    file."Pictures" = {
      source = ../../wallpapers;
      recursive = true;
    };
  };

  xdg.enable = true;

  programs = {
    home-manager.enable = true;

    # https://wiki.nixos.org/wiki/Apropos
    man.generateCaches = true;
  };
}
