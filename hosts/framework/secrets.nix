# The age key must exist at /home/<user>/.config/sops/age/keys.txt on the
# installed system before the first activation (copy it to
# /mnt/home/mpersico/.config/sops/age/keys.txt before `nixos-install`):
#   age-keygen -o ~/.config/sops/age/keys.txt   # put the pubkey in .sops.yaml
#   sops --encrypt --in-place secrets/secrets.yaml
{
  username,
  ...
}:
{
  sops = {
    defaultSopsFile = ../../secrets/secrets.yaml;
    defaultSopsFormat = "yaml";
    age.keyFile = "/home/${username}/.config/sops/age/keys.txt";
    secrets = {
      mpersico_password_hash.neededForUsers = true;
    };
  };
}
