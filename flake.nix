{
  inputs = {
    # nixos-26.11
    nixpkgs.url = "github:NixOS/nixpkgs/a70507a5bf7d2cf17e49402ec3da4471a4d2867d";

    home-manager = {
      url = "github:nix-community/home-manager/9119e111003c5f7bacaf5c51e554f93d8c32f1f1";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-hardware = {
      url = "github:NixOS/nixos-hardware/c9ac4ad6463f8ad06d145ba850c41260a1048df6";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko/2e99380b326b8007a24c3ab27551a9de8c652e1c";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix/031cadb3ecf121a36c6808fd920bc7475e4215e7";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak/02656785ab214fa1c9655f1beaaf0269eeeec2ca";

    quadlet-nix.url = "github:SEIAROTg/quadlet-nix/b1ab23cc9daa0e293318516fc7b85a226e2dc1e7";

    dms = {
      url = "github:duxlabs-dev/dux-shell/52f8e6d44ec9b71078787df55e31fa548709e003";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # `programs.dank-material-shell.plugins.<pluginId>`
    dms-plugin-registry = {
      url = "github:duxlabs-dev/dux-plugin-registry/849e2c47c57f1375d32d4d01a24b007d2422fb7b";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    catppuccin = {
      url = "github:catppuccin/nix/866d2ed4c1f72c0ace53edfbfbc970971c635c70";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      username = "mpersico";
      user_desc = "Michael Persico";
      pkgs = nixpkgs.legacyPackages.${system};

      homeManagerModule = {
        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          backupFileExtension = "hm-backup";
          overwriteBackup = true;
          extraSpecialArgs = { inherit inputs username; };
          users.${username} = {
            imports = [
              (import ./home/${username})
            ];
          };
        };
      };
    in
    {
      nixosConfigurations = {
        framework-nixos = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs username user_desc; };
          modules = [
            inputs.nixos-hardware.nixosModules.framework-amd-ai-300-series
            inputs.disko.nixosModules.disko
            inputs.sops-nix.nixosModules.sops
            inputs.nix-flatpak.nixosModules.nix-flatpak
            inputs.dms.nixosModules.dank-material-shell
            inputs.home-manager.nixosModules.home-manager
            inputs.quadlet-nix.nixosModules.quadlet
            ./hosts/framework/disk-config.nix
            ./hosts/framework/hardware-configuration.nix
            ./hosts/framework/default.nix
            homeManagerModule
          ];
        };

        # QEMU test VM: `nix run .#vm` / `task vm`
        framework-vm = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs username user_desc; };
          modules = [
            inputs.dms.nixosModules.dank-material-shell
            inputs.nix-flatpak.nixosModules.nix-flatpak
            inputs.home-manager.nixosModules.home-manager
            ./hosts/vm.nix
            homeManagerModule
          ];
        };

        # Installer ISO: `nix build .#installer-iso` / `task iso`
        installer = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs username user_desc; };
          modules = [ ./hosts/installer.nix ];
        };
      };

      packages.${system} = {
        vm = self.nixosConfigurations.framework-vm.config.system.build.vm;
        installer-iso = self.nixosConfigurations.installer.config.system.build.isoImage;
      };

      formatter.${system} = pkgs.nixfmt;

      devShells.${system}.default = pkgs.mkShellNoCC {
        packages = with pkgs; [
          actionlint
          betterleaks
          cargo
          deadnix
          gh
          nixfmt
          prek
          rumdl
          rustc
          uv
        ];
      };
    };
}
