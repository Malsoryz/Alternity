{ pkgs, ... }:
{
  gtk = {
    enable = true;
    theme = {
      name = "adw-gtk3";
      package = pkgs.adw-gtk3;
    };
    cursorTheme = {
      name = "Bibata-Modern-Ice";
      package = pkgs.bibata-cursors;
      size = 24;
    };
    font = {
      name = "Adwaita Sans";
      package = pkgs.adwaita-fonts;
    };
    iconTheme = {
      name = "WhiteSur-dark";
      package = pkgs.whitesur-icon-theme;
    };
    gtk4.extraCss = ''
      @import url("noctalia.css");
    '';
  };

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 24;
  };

  home.sessionVariables = {
    GIO_EXTRA_MODULES = "${pkgs.gvfs}/lib/gio/modules";
  };

  # Apps

  home.packages = with pkgs; [
    pywalfox-native
    polkit_gnome
  ];

  programs.firefox = {
    enable = true;
    nativeMessagingHosts = [ pkgs.pywalfox-native ];
  };

  programs.kitty = {
    enable = true;
    settings = {
      background_opacity = "0.7";
      window_padding_width = 12;
      # background_blur = 32;
      # dynamic_background_opacity = "yes";
    };
    extraConfig = ''
      include themes/noctalia.conf
    '';
  };

  programs.zed-editor = {
    userSettings = {
      theme = {
        mode = "system";
        light = "Noctalia Light Transparent";
        dark = "Noctalia Dark Transparent";
      };
    };
  };
}
