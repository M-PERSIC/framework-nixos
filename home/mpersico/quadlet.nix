_: {
  virtualisation.quadlet.containers.maple-proxy = {
    containerConfig = {
      image = "ghcr.io/mapleprivacylabs/maple-proxy:0.6";
      publishPorts = [ "127.0.0.1:8080:8080" ];
      noNewPrivileges = true;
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
        "%h/.local/share/containers"
        "%h/.config/containers"
        "%h/.cache/containers"
        "%t/podman"
        "/tmp"
      ];
    };
  };
}
