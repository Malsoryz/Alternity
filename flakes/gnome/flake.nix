{
  description = "NixOS and home-manager configs for Gnome";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
  };

  outputs =
    { self, nixpkgs, ... }:
    {
      nixosModules = {
        default = { lib, pkgs, ... }: {
          services.displayManager.gdm.enable = lib.mkDefault true;
          services.desktopManager.gnome.enable = lib.mkDefault true;
          services.gnome = {
            core-apps.enable = false;
            core-developer-tools.enable = false;
            games.enable = false;
          };
          environment.gnome.excludePackages = with pkgs; [
            gnome-tour
            gnome-user-docs
          ];

          systemd.tmpfiles.rules =
            let
              # This was created for setting login screen scale
              monitorsXml = pkgs.writeText "monitors.xml" ''
                <monitors version="2">
                  <configuration>
                    <layoutmode>logical</layoutmode>
                    <logicalmonitor>
                      <x>0</x>
                      <y>0</y>
                      <scale>1</scale>
                      <primary>yes</primary>
                      <monitor>
                        <monitorspec>
                          <connector>eDP-1</connector>
                          <vendor>INX</vendor>
                          <product>0x0000</product>
                          <serial>0x00000000</serial>
                        </monitorspec>
                        <mode>
                          <width>1920</width>
                          <height>1200</height>
                          <rate>60.002</rate>
                        </mode>
                      </monitor>
                    </logicalmonitor>
                  </configuration>
                </monitors>
              '';
            in
            [
              "d /etc/xdg 0755 root root -"
              "L+ /etc/xdg/monitors.xml - - - - ${monitorsXml}"
            ];
        };
      };

      homeModules = {
        default = { config, pkgs, ... }: {
          home.packages =
            (with pkgs.gnomeExtensions; [
              clipboard-indicator
              blur-my-shell
              emoji-copy
              launch-new-instance
              status-icons
              system-monitor
              caffeine
              alphabetical-app-grid
            ])
            ++ (with pkgs; [
              nautilus
              loupe
              gnome-system-monitor
            ]);

          gtk = {
            enable = true;
            iconTheme = {
              name = "WhiteSur-dark";
              package = pkgs.whitesur-icon-theme;
            };
            gtk4.theme = config.gtk.theme;
          };

          dconf.settings = {
            "org/gnome/shell" = {
              enabled-extensions = [
                "clipboard-indicator@tudmotu.com"
                "blur-my-shell@aunetx"
                "emoji-copy@felipeftn"
                "caffeine@patapon.info"
                "launch-new-instance@gnome-shell-extensions.gcampax.github.com"
                "status-icons@gnome-shell-extensions.gcampax.github.com"
                "system-monitor@gnome-shell-extensions.gcampax.github.com"
                "AlphabeticalAppGrid@stuarthayhurst"
              ];
            };

            "org/gnome/settings-daemon/plugins/media-keys" = {
              custom-keybindings = [
                "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/"
              ];
            };

            "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0" = {
              name = "Terminal";
              command = "${pkgs.alacritty}/bin/alacritty";
              binding = "<Primary><Alt>t";
            };

            "org/gnome/shell/keybindings" = {
              show-screenshot-ui = [
                "F10"
                "Print"
              ];
            };
          };
        };
      };
    };
}
