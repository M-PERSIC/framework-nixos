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
  ];

  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "26.11";
    sessionVariables = {
      TERMINAL = "ghostty";
      OPENAI_HOST = "http://127.0.0.1:8080";
      GOOSE_PROVIDER = "openai";
      GOOSE_MODEL = "deepseek-v4-1-flash-1214";
      GOOSE_AUTO_COMPACT_THRESHOLD = "0.8";
      GOOSE_CONTEXT_LIMIT = "1000000";
    };
    file."Pictures" = {
      source = ../../wallpapers;
      recursive = true;
    };
  };

  xdg = {
    enable = true;
    configFile."nvim".source = ../../nvim;
  };

  programs = {
    home-manager.enable = true;

    # https://wiki.nixos.org/wiki/Apropos
    man.generateCaches = true;
  };
}
