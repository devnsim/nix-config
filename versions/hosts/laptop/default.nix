# Laptop-only settings (ThinkPad, hostname tp480). Everything shared with the
# desktop lives in ../../modules (system) and ../../home (per-user).
{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix

    # TODO: mct-linux. A flake can't import an absolute path outside the repo,
    # so this is off until it becomes a flake input. If it's on GitHub, add to
    # flake.nix inputs:
    #   mct-linux = { url = "github:<owner>/mct-linux"; flake = false; };
    # then import "${inputs.mct-linux}/nix/nixos.nix" here (add `inputs` to the
    # argument list above) and uncomment hardware.mct.enable below.
    # /home/admin/Projects/mct-linux/nix/nixos.nix
  ];
  # hardware.mct.enable = true;

  networking.hostName = "tp480";

  # Keep only the last 5 generations in the boot menu (small /boot).
  boot.loader.systemd-boot.configurationLimit = 5;

  # ---------------------------------------------------------------- network
  # Desktop's NFS share.
  fileSystems."/mnt/shared" = {
    device = "192.168.11.2:/srv/shared";
    fsType = "nfs";
    options = [ "x-systemd.automount" "noauto" "rw" ];
  };

  # mDNS: reach machines as <hostname>.local
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    publish = {
      enable = true;
      addresses = true;
    };
  };

  # ---------------------------------------------------------------- hardware
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
  services.blueman.enable = true;

  # Laptop-only packages, for every user on this machine. Shared apps are in
  # ../../modules/system/packages.nix; dev's toolchain is in home/users/dev.nix.
  environment.systemPackages = with pkgs; [
    # Electronics / GIS / automation
    kicad
    qgis
    n8n

    # Network tools
    nmap
    iperf3
    tcpdump
    dig
    netcat-openbsd
    ethtool

    # Other
    freetube
    google-chrome
    steam-run
  ];

  # First NixOS release installed on THIS machine. Never change it, even
  # after upgrading. See `man configuration.nix` -> system.stateVersion.
  system.stateVersion = "26.05";
}
