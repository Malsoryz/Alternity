{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    import-tree.url = "github:denful/import-tree";
    chaotic.url = "github:chaotic-cx/nyx/nyxpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    spicetify-nix.url = "github:Gerg-L/spicetify-nix";

    gnome-config = {
      url = "path:./flakes/gnome";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia-config = {
      url = "path:./flakes/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    elegant-grub2-themes.url = "github:vinceliuice/elegant-grub2-themes";

    #  Rust apps -- Comment if you don't want to compile at first setup
    mochy-desktop.url = "github:ryukeicii/Mochy-Desktop/v1.0.8";
  };

  outputs =
    {
      self,
      nixpkgs,
      import-tree,
      chaotic,
      home-manager,
      spicetify-nix,
      gnome-config,
      noctalia-config,
      elegant-grub2-themes,
      mochy-desktop,
      ...
    }:
    let
      hostname = "alternity";
      username = "aru";

      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      spicetify-pkgs = spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
      mochy-music = mochy-desktop.packages.${system}.default;

      alt-wallpapers = pkgs.runCommand "copy-wallpapers" { } ''
        mkdir -p $out/share/assets/wallpapers
        cp -r ${./assets/wallpapers}/. $out/share/assets/wallpapers/
      '';

      # Functions
      hostpath = path: "${self}/hosts/${hostname}/${path}";
      homepath = path: "${self}/homes/${username}/${path}";

      altfn = {
        wallpaper = path: "${alt-wallpapers}/share/assets/wallpapers/${path}";
      };
    in
    {
      nixosConfigurations.${hostname} = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit self alt-wallpapers altfn; };
        modules = [
          (hostpath "configuration.nix")
          (hostpath "hardware-configuration.nix")

          chaotic.nixosModules.nyx-cache
          chaotic.nixosModules.nyx-overlay
          chaotic.nixosModules.nyx-registry

          # Comment below if not used
          # gnome-config.nixosModules.default
          noctalia-config.nixosModules.default

          elegant-grub2-themes.nixosModules.default

          (import-tree.filter (path: !nixpkgs.lib.hasSuffix ".ignore.nix" path) (hostpath "modules"))

          ({ alt-wallpapers, ... }: {
            environment.systemPackages = [ alt-wallpapers ];
          })
        ];
      };

      homeConfigurations.${username} = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = {
          inherit
            self
            alt-wallpapers
            altfn
            spicetify-pkgs
            mochy-music
            ;
        };
        modules = [
          (homepath "home.nix")

          spicetify-nix.homeManagerModules.default

          # Comment below if not used
          # gnome-config.homeModules.default
          noctalia-config.homeModules.default

          (import-tree.filter (path: !nixpkgs.lib.hasSuffix ".ignore.nix" path) (homepath "modules"))
        ];
      };
    };
}
