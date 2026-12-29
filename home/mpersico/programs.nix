{ pkgs, ... }:
{
  programs = {
    git = {
      enable = true;
      settings.init.defaultBranch = "main";
    };

    delta = {
      enable = true;
      enableGitIntegration = true;
      options = {
        navigate = true;
        light = false;
      };
    };

    neovim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
      withNodeJs = false;
      withPython3 = false;
      withRuby = false;
    };

    micro = {
      enable = true;
      package = pkgs.micro-full;
    };

    ghostty = {
      enable = true;
      enableZshIntegration = true;
      settings.theme = "dankcolors";
    };

    bat.enable = true;
    bottom.enable = true;
    zellij.enable = true;
  };
}
