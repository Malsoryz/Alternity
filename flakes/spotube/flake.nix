{
  description = "Spotube 6.2.0 packaged from official Linux .deb releases";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
  };

  outputs = { self, nixpkgs }:
  let
    supportedSystems = [
      "x86_64-linux"
      "aarch64-linux"
    ];
    forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
  in
  {
    overlays.default = final: _prev: {
      spotube = final.callPackage ./default.nix { };
    };

    packages = forAllSystems (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        spotube = pkgs.callPackage ./default.nix { };
      in
      {
        default = spotube;
        inherit spotube;
      }
    );
  };
}
