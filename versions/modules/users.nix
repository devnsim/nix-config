# Standard user accounts, the same on every host.
#
# To add a user: add an entry to `accounts` below, then create
# ../home/users/<name>.nix (copy an existing one).
#
# Passwords are NOT stored here (this repo is meant to be shared).
# users.mutableUsers = true keeps whatever password each account already has;
# on a fresh machine set them once with `sudo passwd <name>`.
{ lib, ... }:

let
  accounts = {
    admin = { uid = 1001; description = "Admin";           admin = true;  };
    dev   = { uid = 1002; description = "Developer";       admin = true;  };
    arc   = { uid = 1003; description = "Design";          admin = false; };
    pm    = { uid = 1004; description = "Project Manager"; admin = false; };
    edu   = { uid = 1005; description = "School";          admin = false; };
    pr    = { uid = 1006; description = "Social";          admin = false; };
  };

  # Groups for accounts with admin = true: sudo (wheel, still asks for a
  # password), VMs, packet capture, serial/USB devices, and direct
  # access to video/audio/input devices.
  adminGroups = [ "wheel" "libvirtd" "wireshark" "dialout" "video" "audio" "input" ];

  # Created in every user's home, owned by that user, mode 0700.
  standardDirs = [ "Desktop" "Inbox" "Data" "Dev" "Vault" "Etc" ];
in
{
  users.mutableUsers = true;

  users.users = lib.mapAttrs (name: a: {
    isNormalUser = true;
    inherit (a) uid description;
    extraGroups = [ "networkmanager" ] ++ lib.optionals a.admin adminGroups;
  }) accounts;

  systemd.tmpfiles.rules = lib.concatLists (lib.mapAttrsToList (name: _:
    map (dir: "d /home/${name}/${dir} 0700 ${name} users -") standardDirs
  ) accounts);

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "hm-backup";
    users = lib.mapAttrs (name: _: import ../home/users/${name}.nix) accounts;
  };
}
