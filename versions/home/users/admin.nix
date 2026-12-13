# Home Manager settings for "admin". Shared defaults come from ../common.nix.
{ pkgs, ... }:

{
  imports = [ ../common.nix ];

  home.packages = with pkgs; [
    kdePackages.kate
  ];

  # Override anything from common.nix, e.g. a different wallpaper:
  # programs.plasma.workspace.wallpaper = ../../assets/wallpapers/admin.jpg;
}
