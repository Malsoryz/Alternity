{ self, pkgs, altfn, noctalia-plugins, ... }:
let
  cmd = "${pkgs.noctalia}/bin/noctalia";
in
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

  programs.noctalia = {
    enable = true;
    checkConfig = true;
    systemd.enable = true;
    settings = {
      theme = {
        mode = "dark";
        source = "wallpaper";
        wallpaper_scheme = "m3-fruit-salad";
        templates = {
          enable_builtin_templates = true;
          builtin_ids = [ "kitty" "gtk3" "gtk4" ];

          enable_community_templates = true;
          community_ids = [ "pywalfox" "obsidian" "zapfast" "zed" ];
        };
      };
      shell = {
        font_family = "Adwaita Sans";
        panel_anchor_bar = "alter-top";
        panel = {
          transparency_mode = "glass";

          launcher_placement = "floating";
          launcher_position = "center";
          open_near_click_launcher = false;

          clipboard_placement = "attached";
          clipboard_position = "top_center";
          open_near_click_clipboard = false;

          control_center_placement = "attached";
          control_center_position = "top_center";
          open_near_click_control_center = false;

          wallpaper_placement = "attached";
          wallpaper_position = "top_center";
          open_near_click_wallpaper = false;

          session_placement = "floating";
          session_position = "center";
          open_near_click_session = false;

          polkit_placement = "attached";
          polkit_position = "top_center";
          open_near_click_polkit = false;
        };
        launcher = {
          default_view = "all";
          show_session_button = false;
        };
      };
      control_center = {
        sidebar = "full";
        sidebar_section = "full";
        width = 850;
      };
      bar = {
        default = {
          background_opacity = 0.7;
          margin_ends = 0;
          radius = 0;
          position = "left";
          thickness = 48;

          capsule = true;
          capsule_fill = "on_primary";
          capsule_thickness = 0.75;
          capsule_opacity = 0.50;
          capsule_radius = 8;

          start = [ "launcher" "workspaces" "taskbar" ];
          center = [ "clock" "date" ];
          end = [ "audio_visualizer" "notifications" "weather" "network" "volume" "brightness" "battery" ];
        };

        alter-top = {
          background_opacity = 0.7;
          position = "top";
          auto_hide = true;
          auto_hide_delay_ms = 1000;
          reserve_space = false;
          thickness = 40;
          margin_ends = "10%";
          margin_edge = 2;
          padding = 6;
          radius = 24;
          border_width = 1;

          capsule = true;
          capsule_fill = "on_primary";
          capsule_opacity = 0.50;

          capsule_group = [
            {
              id = "alt_start1";
              members = [ "control-center" "wallpaper" "clipboard" ];
              fill = "on_primary";
              opacity = 0.50;
            }
            {
              id = "alt_start2";
              members = [ "tray" "bluetooth" "color_picker" "nightlight" "screenshot" "caffeine" "yuuto/calculator:bar" ];
              fill = "on_primary";
              opacity = 0.50;
            }
            {
              id = "alt_center";
              members = [ "media" "audio_visualizer" ];
              fill = "on_primary";
              opacity = 0.50;
            }
            {
              id = "alt_end";
              members = [ "cpu" "ram" "temp" ];
              fill = "on_primary";
              opacity = 0.50;
            }
          ];

          start = [ "group:alt_start1" "group:alt_start2" ];
          center = [ "group:alt_center" ];
          end = [ "group:alt_end" "privacy" "settings" ];
        };
      };

      widget = {
        date = {
          format = "{:%d %m}";
        };
      };

      dock = {
        enabled = true;
        position = "right";
        icon_size = 32;
        concave_edge_corners = false;
        border = "primary";
        show_dots = true;
        reserve_space = false;
        auto_hide = "smart";
        smart_auto_hide = true;
        launcher_position = "start";
        background_opacity = 0.70;
        pinned = [
          "dev.zed.Zed"
          "zapfast"
          "onlyoffice-desktopeditors"
          "md.obsidian.Obsidian"
          "discord"
          "spotify"
          "firefox"
          "kitty"
        ];
      };
      lockscreen = {
        fingerprint = false;
        transition = [ "fade" ];
      };
      wallpaper = {
        directory = "${self}/assets/wallpapers";
        transition = [ "fade" ];

        default = {
          path = altfn.wallpaper "john-towner.jpg";
        };
      };
      plugins = {
        enabled = [ "yuuto/calculator" ];
        auto_update = "all";
        source = [
          {
            name = "official";
            kind = "path";
            location = "${noctalia-plugins.official}";
            enabled = true;
          }
          {
            name = "community";
            kind = "path";
            location = "${noctalia-plugins.community}";
            enabled = true;
          }
        ];
      };
    };
  };

  programs.umbriel = {
    enable = true;
    settings = {
      general.autostart = [
        "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP GIO_EXTRA_MODULES"
        "noctalia"
        "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1"
      ];
      input = {
        cursor = {
          theme = "Bibata-Modern-Ice";
          size = 24;
        };
      };
      window_rule = [
        {
          match.app_id = [
            "^dev\\.zed\\.Zed$"
            "^kitty$"
            "^dev\\.noctalia\\.luciole$"
          ];
          blur = true;
        }
      ];
      keybinds = {
        # Apps (Must be using Mod+Alt)
        "Mod+Alt+T" = {
          action = "spawn ${pkgs.kitty}/bin/kitty";
          repeat = false;
        };

        # Noctalia
        "Mod+S" = "spawn ${cmd} msg panel-toggle launcher";
        "Alt+Tab" = "spawn ${cmd} msg window-switcher hold";
        "Mod+L" = "spawn ${cmd} msg session lock";

        # Hardware Controls
        "XF86AudioRaiseVolume" = {
          action = "spawn ${cmd} msg volume-up";
          allow_when_locked = true;
        };
        "XF86AudioLowerVolume" = {
          action = "spawn ${cmd} msg volume-down";
          allow_when_locked = true;
        };
        "XF86AudioMute" = {
          action = "spawn ${cmd} msg volume-mute";
          allow_when_locked = true;
          repeat = false;
        };
        "XF86AudioPlay" = {
          action = "spawn ${cmd} msg media toggle";
          allow_when_locked = true;
          repeat = false;
        };
        "XF86AudioNext" = {
          action = "spawn ${cmd} msg media next";
          allow_when_locked = true;
        };
        "XF86AudioPrev" = {
          action = "spawn ${cmd} msg media previous";
          allow_when_locked = true;
        };
        "XF86MonBrightnessUp" = {
          action = "spawn ${cmd} msg brightness-up";
          allow_when_locked = true;
        };
        "XF86MonBrightnessDown" = {
          action = "spawn ${cmd} msg brightness-down";
          allow_when_locked = true;
        };

        # Window
        "Mod+Q" = {
          action = "window-close";
          repeat = false;
        };

        "Mod+Left" = "window-focus-left";
        "Mod+Down" = "window-focus-down";
        "Mod+Up" = "window-focus-up";
        "Mod+Right" = "window-focus-right";
        "Mod+Shift+Left" = "column-move-left";
        "Mod+Shift+Down" = "window-move-down";
        "Mod+Shift+Up" = "window-move-up";
        "Mod+Shift+Right" = "column-move-right";

        # Window state and layout
        "Mod+T" = {
          action = "window-toggle-floating";
          repeat = false;
        };
        "Mod+Shift+T" = {
          action = "window-focus-switch-floating";
          repeat = false;
        };
        "Mod+P" = {
          action = "window-toggle-pinned";
          repeat = false;
        };
        "Mod+M" = {
          action = "window-toggle-maximize-to-edges";
          repeat = false;
        };
        "Mod+F" = {
          action = "window-toggle-fullscreen";
          repeat = false;
        };
        "Mod+Ctrl+F" = {
          action = "window-toggle-maximize";
          repeat = false;
        };
        "Mod+Alt+F" = {
          action = "window-toggle-windowed-fullscreen";
          repeat = false;
        };
        "Mod+R" = "window-cycle-primary-extent";
        "Mod+Shift+R" = "window-cycle-primary-extent-back";
        "Mod+Minus" = "window-modify-primary-extent -0.02";
        "Mod+Equal" = "window-modify-primary-extent +0.02";
        "Mod+Ctrl+Minus" = "window-modify-secondary-extent -0.02";
        "Mod+Ctrl+Equal" = "window-modify-secondary-extent +0.02";
        "Mod+Comma" = "window-consume-left";
        "Mod+Period" = "window-consume-right";
        "Mod+Ctrl+Comma" = "window-consume-from-left";
        "Mod+Ctrl+Period" = "window-consume-from-right";
        # Needs layout.mode = "dwindle".
        # "Mod+Alt+T" = "layout-toggle-split"
        "Mod+W" = {
          action = "column-toggle-tabbed";
          repeat = false;
        };
        "Mod+Alt+Right" = "column-focus-tab-next";
        "Mod+Alt+Left" = "column-focus-tab-previous";
        "Mod+WheelUp" = "window-focus-left";
        "Mod+WheelDown" = "window-focus-right";
        # Magnify the output under the pointer, following it.
        "Mod+Ctrl+WheelUp" = "zoom-in";
        "Mod+Ctrl+WheelDown" = "zoom-out";
        "Mod+O" = {
          action = "overview-toggle";
          repeat = false;
        };

        # Workspace
        "Mod+1" = "workspace-switch --index 1";
        "Mod+2" = "workspace-switch --index 2";
        "Mod+3" = "workspace-switch --index 3";
        "Mod+4" = "workspace-switch --index 4";
        "Mod+5" = "workspace-switch --index 5";
        "Mod+6" = "workspace-switch --index 6";
        "Mod+7" = "workspace-switch --index 7";
        "Mod+8" = "workspace-switch --index 8";
        "Mod+9" = "workspace-switch --index 9";
        "Mod+Shift+1" = "window-move-to-workspace --index 1";
        "Mod+Shift+2" = "window-move-to-workspace --index 2";
        "Mod+Shift+3" = "window-move-to-workspace --index 3";
        "Mod+Shift+4" = "window-move-to-workspace --index 4";
        "Mod+Shift+5" = "window-move-to-workspace --index 5";
        "Mod+Shift+6" = "window-move-to-workspace --index 6";
        "Mod+Shift+7" = "window-move-to-workspace --index 7";
        "Mod+Shift+8" = "window-move-to-workspace --index 8";
        "Mod+Shift+9" = "window-move-to-workspace --index 9";

        #Scratchpad -> I don't need it
        # "Mod+Shift+Space" = {
        #   action = "window-move-to-scratchpad";
        #   repeat = false;
        # };
        # "Mod+Space" = "scratchpad-toggle";
        # "Mod+Ctrl+Space" = {
        #   action = "window-restore-from-scratchpad";
        #   repeat = false;
        # };
        # "Mod+Tab" = "scratchpad-focus-next";
      };
    };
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
