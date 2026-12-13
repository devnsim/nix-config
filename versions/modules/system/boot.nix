{ ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Options: boot.loader.systemd-boot.configurationLimit, boot.kernelPackages,
  # boot.plymouth.enable (splash screen), boot.loader.timeout
}
