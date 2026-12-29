{
  lib,
  pkgs,
  username,
  ...
}:
{
  programs = {
    niri = {
      enable = true;
      useNautilus = false;
    };

    xwayland.enable = true;

    dank-material-shell = {
      enable = true;
      systemd.enable = true;
      enableDynamicTheming = true;
      enableVPN = true;
      enableAudioWavelength = true;
      enableCalendarEvents = true;
      plugins = { };
    };

    dux-files = {
      enable = true;
      systemd.enable = true;
      portal.enable = true;
    };
    dux-calendar = {
      enable = true;
      systemd.enable = true;
    };
    dux-search.enable = true;
  };

  environment = {
    systemPackages = [ pkgs.xwayland-satellite ];
    # Chromium / Electron apps on Wayland.
    sessionVariables.NIXOS_OZONE_WL = "1";
  };

  services = {
    displayManager.dux-greeter = {
      enable = true;
      compositor.name = "niri";
      compositor.customConfig = ''
        input {
            keyboard {
                xkb {
                    layout "us,ca"
                    variant ",multix"
                    options "grp:alt_shift_toggle"
                }
                numlock
            }
        }
        output "eDP-1" {
            scale 1.5
        }
        hotkey-overlay {
            skip-at-startup
        }
      '';
      quickshell.package = pkgs.quickshell;
      configHome = "/home/${username}";
    };

    accounts-daemon.enable = true;
    geoclue2.enable = true;
    gnome.gnome-keyring.enable = true;
  };

  xdg.portal = {
    enable = true;
    config.niri."org.freedesktop.impl.portal.FileChooser" = lib.mkForce [ "dfiles" ];
  };

  security.polkit.enable = true;
}
