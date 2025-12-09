{
  pkgs,
  craneLib,
  ...
}: let
commonArgs = {
  src = craneLib.cleanCargoSource ./.;
  strictDeps = true;

  # Compile time dependencies
  nativeBuildInputs = with pkgs; [
    meson
    ninja
    pkg-config
    cargo
    rustPlatform.cargoSetupHook
    rustc
    desktop-file-utils
    wrapGAppsHook4
  ];
  buildInputs = with pkgs; [
    gdk-pixbuf
    glib
    gnome-desktop
    adwaita-icon-theme
    gtk4
    libadwaita
    openssl
    rustPlatform.bindgenHook
    polkit
  ];
};
in 
craneLib.buildPackage {
  pname = "name";
  version = "0.1.0";
  
  cargoArtifacts = craneLib.buildDepsOnly commonArgs;
  cargoVendorDir = craneLib.vendorCargoDeps {
    # src = ./.;
    cargoLock = ./Cargo.lock;
  };
  # cargoDeps = pkgs.rustPlatform.importCargoLock {
  #   lockFile = ./Cargo.lock;
  # };
  
}
