{
  description = "Noctalia shell configurations (NixOS and home-manager)";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    noctalia.url = "github:noctalia-dev/noctalia/v5.7.0";
    noctalia-greeter.url = "github:noctalia-dev/noctalia-greeter/v1.7.2";
    umbriel.url = "github:noctalia-dev/umbriel/v1.0.0";

    official-plugins = {
      url = "github:noctalia-dev/official-plugins";
      flake = false;
    };
    community-plugins = {
      url = "github:noctalia-dev/community-plugins";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, noctalia, noctalia-greeter, umbriel, official-plugins, community-plugins }:
  let
    pkgs = nixpkgs.legacyPackages.x86_64-linux;

    noctalia-plugins = {
      official = official-plugins;
      community = community-plugins;
    };
  in
  {
    nixosModules.default = ({ ... }: {
      imports = [
        noctalia.nixosModules.default
        noctalia-greeter.nixosModules.default
        umbriel.nixosModules.default
        ./modules/system/default.nix
      ];

      environment.systemPackages = [
        noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    });

    homeModules.default = ({ altfn, ... }: {
      imports = [
        noctalia.homeModules.default
        umbriel.homeModules.default
        (import ./modules/home/default.nix { inherit pkgs; })
        (import ./modules/home/noctalia.nix { inherit self altfn noctalia-plugins; })
        (import ./modules/home/umbriel.nix { inherit pkgs; })
      ];
    });
  };
}
