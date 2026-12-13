# System-wide packages, available to every user on every host.
# Per-user packages go in ../../home/users/<name>.nix (home.packages).
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    claude-code
    qtcreator
    neovim-unwrapped
    obsidian
    libreoffice
    keepassxc
    freecad
    blender
    vscode
    d2
    rnote
    lorien
    penpot-desktop
  ];

  programs.firefox.enable = true;
  programs.git.enable = true;

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [ openssl ];
  };
}
