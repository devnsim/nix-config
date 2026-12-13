# Home Manager settings for "pr". Shared defaults come from ../common.nix.
{ pkgs, ... }:

{
  imports = [ ../common.nix ];

  home.packages = with pkgs; [
    # add packages for this user here
  ];

  # Override anything from common.nix, e.g. a different wallpaper:
  # programs.plasma.workspace.wallpaper = ../../assets/wallpapers/pr.jpg;
}
