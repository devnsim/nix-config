# Shared by every host. Host-specific settings live in ../hosts/<name>/default.nix.
{ ... }:

{
  imports = [
    ./system/boot.nix
    ./system/locale.nix
    ./system/desktop.nix
    ./system/audio.nix
    ./system/network.nix
    ./system/nix.nix
    ./system/packages.nix
    ./system/services.nix
    ./system/admin-tools.nix
    ./users.nix
  ];
}
