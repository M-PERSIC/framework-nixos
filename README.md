# framework-nixos

> [!WARNING]
> This is an in-progress config that WILL undergo many revisions. Use
> at your own risk!

NixOS flake for a Framework Laptop 13 (AMD Ryzen AI 300 series):

- Compositor: [niri](https://niri-wm.github.io/niri/)(Wayland/XWayland)
- Shell: [DMS](https://duxlabs.dev/)
- Filesystem: [Btrfs](https://btrfs.readthedocs.io/en/latest/) with [zram](https://wiki.archlinux.org/title/Zram)
- Colorscheme: Dynamic ([matugen](https://github.com/InioX/matugen)) and [Catppuccin](https://catppuccin.com/) everywhere else
- Secure boot enabled ([Limine](https://github.com/limine-bootloader/limine))
- [Tailscale](https://tailscale.com/) integration (NOTE: may switch to [Netbird](https://netbird.io/))
- Mostly [nix](./home/mpersico/packages.nix) packages with some [flatpaks](./hosts/framework/flatpak.nixzs)
- ([sops-nix](https://github.com/mic92/sops-nix)) security provisioning
- (Soon) LUKS encryption

## Install

Uses [Taskfile](https://taskfile.dev/) (`task <name>`); raw commands in [Taskfile.yaml](./Taskfile.yaml).

### Before provisioning

1. Setup SOPS
   a. `age-keygen -o ~/.config/sops/age/keys.txt`
   b. add pubkey to `.sops.yaml`
   c. copy key to `/mnt/home/mpersico/.config/sops/age/keys.txt` (mode 600)
2. `task secrets-edit`: set `mpersico_password_hash` = `mkpasswd -m yescrypt` (encrypts in place)
3. `task wifi-edit`: set `ssid`/`psk` (encrypts in place)
4. [Disable Secure Boot](https://community.frame.work/t/guide-disabling-secure-boot-on-framework-desktop-for-cachyos/74399)
5. Run `task iso`
6. Run `task install`

### After first boot

1. `nixos-generate-config --show-hardware-config --no-filesystems > hosts/framework/hardware-configuration.nix` via `task switch`
2. Secure Boot: `sudo sbctl create-keys`, `sbctl enroll-keys --microsoft --firmware-builtin`, reboot, and re-enable in firmware
3. `sudo tailscale up`
4. DMS: add `~/Pictures` as wallpaper folder, pick Dynamic theme (matugen)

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
task secrets-edit   # Edit secrets.yaml
task wifi-edit      # edit Wi-Fi profiles
task niri-check     # validate niri config
```

## License

See [LICENSE.md](./LICENSE.md) for further details.

## Disclosure

The config is generated with [DeepSeek V4.1 Flash 1214](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214)
(shout-out to [Maple AI](https://maple.ai/)). It may not reflect recommended practices, as I'm still learning the
basics of Nix. If you spot any security issues or have ideas on how to improve the config, please don't hesitate to reach out!
