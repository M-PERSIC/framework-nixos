{
  lib,
  ...
}:
let
  wifiDir = ./wifi;

  # Every *.nmconnection file dropped into ./wifi is a sops-encrypted
  # NetworkManager profile (sops ini format; edit with `task wifi-edit`).
  # sops-nix decrypts it at activation and links it into
  # /etc/NetworkManager/system-connections/ (root:root, mode 0600).
  wifiProfiles = lib.filterAttrs (
    name: type: type == "regular" && lib.hasSuffix ".nmconnection" name
  ) (builtins.readDir wifiDir);
in
{
  networking = {
    hostName = "framework-nixos";
    networkmanager.enable = true;
    firewall.enable = true;
  };

  sops.secrets = lib.mapAttrs' (
    name: _:
    lib.nameValuePair "wifi-${lib.removeSuffix ".nmconnection" name}" {
      sopsFile = wifiDir + "/${name}";
      format = "ini";
      path = "/etc/NetworkManager/system-connections/${name}";
      mode = "0600";
    }
  ) wifiProfiles;

  services.tailscale = {
    enable = true;
    extraSetFlags = [ "--ssh" ];
  };
}
