{
  description = "Cross compiling a rust program using rust-overlay";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    crane.url = "github:ipetkov/crane";

    flake-utils.url = "github:numtide/flake-utils";

    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    crane,
    flake-utils,
    ...
  }:
    flake-utils.lib.eachDefaultSystem (
      system: let
        pkgs = nixpkgs.legacyPackages.${system};

        # Nix script formatter
        formatter = pkgs.alejandra;

        # Replace with the system you want to build for
        crossSystem = "x86_64-linux";
        craneLib = crane.mkLib pkgs;
        # Common derivation arguments used for all builds
      in {
        packages.default = pkgs.callPackage ./. {inherit pkgs craneLib;};
      }
    );
}
