# User-space settings shared by every account (Home Manager).
# Each ./users/<name>.nix imports this and can override anything here;
# use lib.mkForce if a plain override conflicts.
#
# Option references:
#   Home Manager:   https://home-manager-options.extranix.com  (or `man home-configuration.nix`)
#   plasma-manager: https://nix-community.github.io/plasma-manager/options.xhtml
{ pkgs, lib, config, ... }:

{
  home.stateVersion = "26.05";

  # ---------------------------------------------------------------- folders
  # Points the XDG "well-known" folders (used by file pickers, Dolphin's
  # sidebar, browsers' download location, ...) at the standard home layout.
  # The folders themselves are created by modules/users.nix.
  xdg.userDirs = {
    enable = true;
    createDirectories = false;
    desktop     = "${config.home.homeDirectory}/Desktop";
    download    = "${config.home.homeDirectory}/Inbox";
    documents   = "${config.home.homeDirectory}/Data";
    pictures    = "${config.home.homeDirectory}/Data";
    music       = "${config.home.homeDirectory}/Data";
    videos      = "${config.home.homeDirectory}/Data";
    templates   = "${config.home.homeDirectory}/Etc";
    publicShare = "${config.home.homeDirectory}/Etc";
    extraConfig = {
      PROJECTS = "${config.home.homeDirectory}/Dev";    # -> XDG_PROJECTS_DIR
      VAULT    = "${config.home.homeDirectory}/Vault";  # -> XDG_VAULT_DIR
    };
  };

  # ---------------------------------------------------------------- KDE Plasma
  programs.plasma = {
    enable = true;

    workspace = {
      # Drop your own image into versions/assets/wallpapers/ and point to it:
      #   wallpaper = ../assets/wallpapers/default.jpg;
      wallpaper = lib.mkDefault
        "${pkgs.kdePackages.plasma-workspace-wallpapers}/share/wallpapers/Altai/contents/images/5120x2880.png";
      lookAndFeel = lib.mkDefault "org.kde.breezedark.desktop";
      # colorScheme = "BreezeDark";
      # cursor.theme = "breeze_cursors";
      # iconTheme = "breeze-dark";
    };

    # Lock screen uses the same wallpaper.
    kscreenlocker.appearance.wallpaper = config.programs.plasma.workspace.wallpaper;

    # More things you can set (uncomment to try):
    # panels = [ { location = "bottom"; height = 44; widgets = [ "org.kde.plasma.kickoff" "org.kde.plasma.icontasks" "org.kde.plasma.systemtray" "org.kde.plasma.digitalclock" ]; } ];
    # shortcuts.kwin."Window Maximize" = "Meta+Up";
    # hotkeys.commands.terminal = { key = "Meta+Return"; command = "konsole"; };
    # kwin.virtualDesktops = { number = 4; rows = 1; };
    # input.touchpads = [ ... ];  # see plasma-manager docs
    #
    # Tip: change a setting in System Settings, then run
    #   nix run github:nix-community/plasma-manager -- rc2nix
    # to print the current KDE config as Nix you can paste here.
  };

  # ---------------------------------------------------------------- shell & apps
  programs.bash = {
    enable = true;
    # Point this at wherever you clone the repo:
    # shellAliases.rebuild = "sudo nixos-rebuild switch --flake ~/Dev/nix-config";
  };

  programs.git = {
    enable = true;
    # settings.user.name = "...";   # set per user in ./users/<name>.nix
    # settings.user.email = "...";
  };

  # Examples of declarative app configs:
  # programs.firefox.profiles.default.settings."browser.startup.homepage" = "about:blank";
  # programs.vscode.profiles.default.userSettings."editor.fontSize" = 14;
  # programs.konsole.enable = true;   # plasma-manager: Konsole profiles
  # programs.kate.enable = true;      # plasma-manager: Kate settings
}
