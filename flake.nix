{
  description = "Merlint - OCaml linter enforcing modern coding conventions";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        merlint = pkgs.ocamlPackages.callPackage ./default.nix {};
      in {
        packages = {
          default = merlint;
          merlint = merlint;
        };

        apps.default = flake-utils.lib.mkApp {
          drv = merlint;
          name = "merlint";
        };
      });
}