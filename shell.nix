# {
#   pkgs ? let
#     lock = (builtins.fromJSON (builtins.readFile ./flake.lock)).nodes.nixpkgs.locked;
#     nixpkgs = fetchTarball {
#       url = "https://github.com/nixos/nixpkgs/archive/${lock.rev}.tar.gz";
#       sha256 = lock.narHash;
#     };
#   in
#     import nixpkgs {overlays = [];},
#   ...
# }: let
#   # Manifest via Cargo.toml
#   manifest = (pkgs.lib.importTOML ./Cargo.toml).package;
# in
#   pkgs.stdenv.mkDerivation {
#     name = "${manifest.name}-dev";

#     # Compile time dependencies
#     nativeBuildInputs = with pkgs; [
#       # Hail the Nix
#       nixd
#       statix
#       deadnix
#       alejandra

#       # Rust
#       rustc
#       cargo
#       rustfmt
#       clippy
#       rust-analyzer
#       cargo-watch

#       # Other compile time dependencies
#       openssl
#       # libressl

#       # Gnome related
#       gtk4
#       meson
#       ninja
#       pango
#       parted
#       polkit
#       gettext
#       vte-gtk4
#       pkg-config
#       gdk-pixbuf
#       libadwaita
#       pkg-config
#       libgweather
#       gnome-desktop
#       appstream
#       appstream-glib
#       wrapGAppsHook4
#       desktop-file-utils
#       gobject-introspection
#       rustPlatform.bindgenHook
#     ];

#     # Set Environment Variables
#     RUST_BACKTRACE = "full";
#     RUST_SRC_PATH = "${pkgs.rust.packages.stable.rustPlatform.rustLibSrc}";
#   }
{
  pkgs,
  craneLib,
  ...
}:{
  craneLib.devShell {
    # Inherit inputs from checks.
    checks = self.checks.${system};

    # Additional dev-shell environment variables can be set directly
    # MY_CUSTOM_DEVELOPMENT_VAR = "something else";

    # Extra inputs can be added here; cargo and rustc are provided by default.
    packages = [
      # pkgs.ripgrep
    ];
  };
}
