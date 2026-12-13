# Home Manager settings for "dev". Shared defaults come from ../common.nix.
# dev carries the Python / C/C++ / data toolchain on every machine.
{ pkgs, ... }:

{
  imports = [ ../common.nix ];

  home.packages = with pkgs; [
    # Python: one interpreter with its libraries, so `import numpy` etc. work.
    (python314.withPackages (ps: with ps; [
      pyside6
      numpy
      matplotlib
      pyvista
      vtk
      pyqtgraph
      python-lsp-server
    ]))

    # C/C++
    gcc16
    gdb
    qt6.qttools

    # Data
    sqlite
    sqlitestudio
  ];

  # Override anything from common.nix, e.g. a different wallpaper:
  # programs.plasma.workspace.wallpaper = ../../assets/wallpapers/dev.jpg;
}
