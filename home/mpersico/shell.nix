{ lib, ... }:
{
  programs = {
    zsh = {
      enable = true;
      enableCompletion = true;
      initContent = lib.mkAfter ''
        eval "$(zellij setup --generate-completion zsh)"
        fastfetch
      '';
      syntaxHighlighting = {
        enable = true;
        # `main` + `cursor` are the highlighters the catppuccin theme styles.
        highlighters = lib.mkForce [
          "main"
          "cursor"
        ];
      };

      autosuggestion = {
        enable = true;
        highlight = "fg=#6c7086"; # catppuccin mocha overlay0
      };

      oh-my-zsh = {
        enable = true;
        # starship provides the prompt
        theme = "";
        plugins = [
          "git"
          "z"
          "sudo"
          "extract"
          "colored-man-pages"
        ];
      };

      shellAliases = {
        ls = "eza";
        ll = "eza -l --git";
        la = "eza -la --git";
        lt = "eza --tree";
        cat = "bat --plain";
      };

      history = {
        size = 100000;
        save = 100000;
        ignoreDups = true;
        ignoreSpace = true;
        share = true;
        expireDuplicatesFirst = true;
      };
    };

    starship = {
      enable = true;
      enableZshIntegration = true;
    };

    zoxide = {
      enable = true;
      enableZshIntegration = true;
    };

    fzf = {
      enable = true;
      enableZshIntegration = true;
    };

    eza = {
      enable = true;
      icons = "auto";
      git = true;
      # Aliases are defined in shellAliases above.
      enableZshIntegration = false;
    };

    direnv = {
      enable = true;
      nix-direnv.enable = true;
      enableZshIntegration = true;
      silent = true;
    };

    tealdeer = {
      enable = true;
      settings.updates.auto_update = false;
    };
  };
}
