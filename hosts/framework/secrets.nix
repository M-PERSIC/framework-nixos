{
  username,
  ...
}:
{
  sops = {
    defaultSopsFile = ../../secrets/mpersico_password_hash.yaml.enc;
    defaultSopsFormat = "binary";
    age.keyFile = "/home/${username}/.config/sops/age/keys.txt";
    secrets = {
      mpersico_password_hash = {
        sopsFile = ../../secrets/mpersico_password_hash.yaml.enc;
        neededForUsers = true;
      };
      syncthing_config = {
        sopsFile = ../../secrets/syncthing-config.xml.enc;
        path = "/home/${username}/.config/syncthing/config.xml";
        owner = username;
        group = "users";
        mode = "0600";
      };
    };
  };
}
