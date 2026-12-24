{ pkgs, lib, altfn, ... }:
{
  environment.systemPackages = with pkgs; [
    nautilus
    loupe
    gnome-system-monitor
    adw-gtk3
  ];

  environment.sessionVariables = {
    GTK_USE_PORTAL = "1";
  };

  services.gvfs.enable = true;

  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordless-sync-users = [ "aru" ];
    settings = {
      appearance = {
        hide_logo = true;
        wallpaper = altfn.wallpaper "john-towner.jpg";
      };
      output = {
        scale = 1;
      };
      cursor = {
        theme = "Bibata-Modern-Ice";
        size = 24;
        path = pkgs.bibata-cursors;
      };
    };
  };

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
    systemd.enable = true;
  };

  programs.umbriel.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
    ];
    config = {
      common = lib.mkForce {
        default = [ "gtk" ];
        "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
      };
      umbriel = {
        default = [ "umbriel" "gtk" ];
        "org.freedesktop.impl.portal.fileChooser" = [ "gtk" ];
      };
      noctalia = {
        default = [ "umbriel" "gtk" ];
        "org.freedesktop.impl.portal.fileChooser" = [ "gtk" ];
      };
    };
  };
}
