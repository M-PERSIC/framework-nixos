{
  config,
  username,
  ...
}:
let
  uid = config.users.users.${username}.uid;
in
{
  virtualisation.quadlet.containers.maple-proxy = {
    rootlessConfig.uid = uid;

    containerConfig = {
      image = "ghcr.io/mapleprivacylabs/maple-proxy:0.6";
      publishPorts = [ "127.0.0.1:8080:8080" ];
    };

    serviceConfig = {
      PrivateTmp = true;
      ProtectSystem = "strict";
      ProtectKernelTunables = true;
      ProtectKernelModules = true;
      ProtectControlGroups = true;
      RestrictRealtime = true;
      LockPersonality = true;
      ReadWritePaths = [
        "-/home/${username}/.local/share/containers"
        "-/home/${username}/.config/containers"
        "-/home/${username}/.cache/containers"
        "-/run/user/${toString uid}"
      ];
    };
  };
}
