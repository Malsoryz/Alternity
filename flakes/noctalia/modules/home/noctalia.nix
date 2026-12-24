{ self, altfn, noctalia-plugins, ... }: {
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
}
