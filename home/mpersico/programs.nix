{ pkgs, ... }:
{
  programs = {
    git = {
      enable = true;
      settings = {
        init.defaultBranch = "main";
        user = {
          name = "Michael Persico";
          email = "michael.a.persico@gmail.com";
          username = "M-PERSIC";
        };
        push.autoSetupRemote = true;
        core.pager = "delta";
        interactive.diffFilter = "delta --color-only";
        delta = {
          navigate = true;
          side-by-side = true;
        };
        merge.conflictStyle = "zdiff3";
      };
    };

    delta = {
      enable = true;
      enableGitIntegration = false;
      options = {
        navigate = true;
        side-by-side = true;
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
      sideloadInitLua = true;
    };

    micro = {
      enable = true;
      package = pkgs.micro-full;
    };

    ghostty = {
      enable = true;
      enableZshIntegration = true;
    };

    k9s.enable = true;
    bat.enable = true;
    bottom.enable = true;
    zellij.enable = true;
  };
}
