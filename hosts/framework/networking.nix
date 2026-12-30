{
  lib,
  ...
}:
let
  wifiDir = ./wifi;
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
      format = "binary";
      path = "/etc/NetworkManager/system-connections/${name}";
      mode = "0600";
    }
  ) wifiProfiles;

  services.tailscale = {
    enable = true;
    extraSetFlags = [ "--ssh" ];
  };
}
