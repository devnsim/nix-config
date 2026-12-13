# Tools that need system services or special groups. The admin accounts
# (see ../users.nix) are in the matching groups: libvirtd, wireshark.
{ pkgs, ... }:

{
  # Virtual machines (virt-manager + QEMU/KVM)
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;

  # Packet capture without root
  programs.wireshark = {
    enable = true;
    package = pkgs.wireshark; # GUI version; the default is CLI-only
  };

  programs.mtr.enable = true;
}
