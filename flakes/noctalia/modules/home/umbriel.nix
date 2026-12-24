{ pkgs, ... }:
let
  cmd = "${pkgs.noctalia}/bin/noctalia";
in
{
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
}
