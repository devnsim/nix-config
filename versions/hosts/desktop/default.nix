# Desktop-only settings. Everything shared with the laptop lives in
# ../../modules (system) and ../../home (per-user).
{ ... }:

{
  imports = [ ./hardware-configuration.nix ];

  networking.hostName = "desktop";

  # ---------------------------------------------------------------- NFS share
  # This machine serves /srv/shared to the LAN (the laptop mounts it) and
  # mounts it locally at /mnt/shared too.
  services.nfs.server = {
    enable = true;
    exports = ''
      /srv/shared  192.168.11.0/24(rw,sync,no_subtree_check,all_squash,anonuid=65534,anongid=65534)  127.0.0.1(rw,sync,no_subtree_check,all_squash,anonuid=65534,anongid=65534)
    '';
  };

  fileSystems."/mnt/shared" = {
    device = "127.0.0.1:/srv/shared";
    fsType = "nfs";
    options = [ "x-systemd.automount" "noauto" "rw" ];
  };

  programs.git.config.safe.directory = "/mnt/shared/*";

  # NFS: portmapper (111), nfsd (2049), mountd (20048)
  networking.firewall.allowedTCPPorts = [ 111 2049 20048 ];
  networking.firewall.allowedUDPPorts = [ 111 2049 20048 ];

  # First NixOS release installed on THIS machine. Never change it, even
  # after upgrading. See `man configuration.nix` -> system.stateVersion.
  system.stateVersion = "26.05";
}
