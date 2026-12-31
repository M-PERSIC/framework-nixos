# Framework-nixos

> [!WARNING]
> This is a work in progress config that WILL undergo many revisions. Use
> at your own risk!

NixOS flake for a Framework Laptop 13 (AMD Ryzen AI 300 series):

- Compositor: [niri](https://niri-wm.github.io/niri/)(Wayland/XWayland)
- Shell: [DMS](https://duxlabs.dev/)
- Filesystem: [Btrfs](https://btrfs.readthedocs.io/en/latest/) with [zram](https://wiki.archlinux.org/title/Zram)
- Colorscheme: Dynamic ([matugen](https://github.com/InioX/matugen)) and [Catppuccin](https://catppuccin.com/) everywhere else
- Secure boot enabled ([Limine](https://github.com/limine-bootloader/limine))
- [Tailscale](https://tailscale.com/) integration (NOTE: may switch to [Netbird](https://netbird.io/))
- [Nix](./home/mpersico/packages.nix) packages with some [flatpaks](./hosts/framework/flatpak.nix)
- [sops-nix](https://github.com/mic92/sops-nix) security provisioning
- (Soon) LUKS encryption

## Install

It is recommended to install [Taskfile](https://taskfile.dev/), else you will
need to run the commands manually.

### Before provisioning

1. Setup SOPS
   1. Run `age-keygen -pq=false -o ~/.config/sops/age/<purpose>.txt`
      for `yaml`, `syncthing` and `wifi`
   2. Add the three pubkeys to `.sops.yaml`
   3. Concatenate the keys into `/mnt/home/mpersico/.config/sops/age/keys.txt`
      (mode 600)
2. Run `task secrets-edit`(set `mpersico_password_hash` = `mkpasswd -m yescrypt`)
3. Run `task wifi-edit` (set `id`/`ssid`/`psk`)
4. [Disable Secure Boot](https://community.frame.work/t/guide-disabling-secure-boot-on-framework-desktop-for-cachyos/74399)
5. Run `task iso`
6. Run `task install`

### After first boot

1. Run `task switch` (generate hardware configuration)
2. Re-enable Secure Boot:
    1. Run `sudo sbctl create-keys`
    2. Run `sbctl enroll-keys --microsoft --firmware-builtin`
    3. Reboot + re-enable
3. `sudo tailscale up`

## Update

```bash
task lint   # format check + eval
task vm     # try it in the QEMU test VM (autologin, password "nixos")
task switch # rebuild + activate
```

Additional tasks:

```bash
task fmt            # format nix files
task boot           # install as boot default without activating
task test           # activate without making it the boot default
task eval           # evaluate host, VM and installer configs
task vm-build       # build the VM without starting it
task niri-check     # validate niri config
```

## License

See [LICENSE](./LICENSE) for further details.

## Disclosure

The config is generated with [DeepSeek V4.1 Flash 1214](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214)
(shout-out to [Maple AI](https://maple.ai/)). It may not reflect recommended
practices, as I'm still learning the basics of Nix. If you spot any security
issues or have ideas on how to improve the config, please don't hesitate to
reach out!
