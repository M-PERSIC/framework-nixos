{
  pkgs,
  ...
}:
{
  catppuccin = {
    enable = true;
    autoEnable = true;
    flavor = "mocha";
    cache.enable = true;
    qt5ct.enable = false;
    kvantum.enable = false;
    ghostty.enable = false;
  };

  gtk = {
    enable = true;
    colorScheme = "dark";
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };
  };
  dconf.settings."org/gnome/desktop/interface" = {
    color-scheme = "prefer-dark";
    gtk-theme = "adw-gtk3-dark";
  };

  qt.enable = true;

  xdg = {
    userDirs = {
      enable = true;
      createDirectories = true;
    };

    mimeApps = {
      enable = true;
      defaultApplications = {
        "text/html" = "org.mozilla.firefox.desktop";
        "application/xhtml+xml" = "org.mozilla.firefox.desktop";
        "x-scheme-handler/http" = "org.mozilla.firefox.desktop";
        "x-scheme-handler/https" = "org.mozilla.firefox.desktop";
        "x-scheme-handler/about" = "org.mozilla.firefox.desktop";
        "x-scheme-handler/unknown" = "org.mozilla.firefox.desktop";
        "inode/directory" = "dev.duxlabs.files.desktop";
        # GNOME Papers is the only PDF viewer installed
        "application/pdf" = "org.gnome.Papers.desktop";
        "audio/mpeg" = "io.bassi.Amberol.desktop";
        "audio/flac" = "io.bassi.Amberol.desktop";
        "audio/ogg" = "io.bassi.Amberol.desktop";
        "audio/wav" = "io.bassi.Amberol.desktop";
      };
    };
  };

  programs.dank-material-shell = {
    enable = true;
    systemd.enable = false;
    enableDynamicTheming = true;
    # https://duxlabs.dev/plugins (programs.dank-material-shell.plugins.<id>)
    plugins = {
      activateLinux.enable = true;
      quickCapture.enable = true;
      dankGifSearch.enable = true;
      dankKDEConnect.enable = true;
      dankStickerSearch.enable = true;
    };
    managePluginSettings = true;
    settings = builtins.fromJSON (builtins.readFile ./dms/settings.json);
    session = builtins.fromJSON (builtins.readFile ./dms/session.json);
  };
}
