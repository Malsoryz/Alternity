{
  pkgs,
  mochy-music, # Rust App
  ...
}:
{
  nixpkgs.config.allowUnfree = true;

  fonts.fontconfig.enable = true;

  home.username = "aru";
  home.homeDirectory = "/home/aru";
  home.stateVersion = "26.05";
  home.packages = with pkgs; [
    # Apps
    qbittorrent
    vlc
    zapfast
    discord

    libreoffice-qt

    openssl
    tree
    curl
    wget
    fastfetch
    unzip
    eza
    bat
    unrar

    (python3.withPackages (
      ppkgs: with ppkgs; [
        pip
        numpy
        django
      ]
    ))

    nerd-fonts.jetbrains-mono

    # nix formatter and language server
    nixfmt
    nixd

    php85
    php85Packages.composer

    # Rust Apps
    mochy-music
  ];

  home.shellAliases = {
    ls = "${pkgs.eza}/bin/eza --icons=always";
    ll = "${pkgs.eza}/bin/eza -lah --icons=always";
  };

  # Programs --------------------------------------------- #

  programs = {
    #  Apps
    chromium = {
      enable = true;
      package = pkgs.google-chrome;
    };

    # discord.enable = true;
    bun.enable = true;
    opencode.enable = true;
    obsidian.enable = true;

    mangohud = {
      enable = true;
      enableSessionWide = false;
      settings = {
        ### Tampilan & Posisi
        legacy_layout = 0;
        horizontal = 0;
        round_corners = 10;
        background_alpha = "0.5";
        background_color = "020202";
        font_size = 20;
        position = "top-left";

        ### Informasi GPU
        gpu_stats = true;
        gpu_temp = true;
        gpu_core_clock = true;
        gpu_mem_clock = true;
        gpu_power = true;
        gpu_text = "GPU";
        gpu_color = "2E7D32";

        ### Informasi CPU
        cpu_stats = true;
        cpu_temp = true;
        cpu_clock = true;
        cpu_power = true;
        cpu_text = "CPU";
        cpu_color = "1565C0";

        ### Informasi Memori
        vram = true;
        ram = true;
        ram_color = "C62828";
        vram_color = "AD1457";

        ### Informasi Performa & Framerate
        fps = true;
        fps_limit_method = "late";
        fps_color = "E65100";
        frame_timing = 1;
        frametime_color = "00E676";

        ### Tombol Pintasan (Hotkeys)
        toggle_hud = "Shift_R+F12";
        toggle_fps_limit = "Shift_L+F1";
        hud_no_margin = true;
      };
    };

    # Development

    git = {
      enable = true;
      settings = {
        user.name = "Malsoryz";
        user.email = "ikmalalansory@gmail.com";
      };
    };

    ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings = {
        "*" = {
          ServerAliveInterval = 60;
          ServerAliveCountMax = 3;
        };
        "github.com" = {
          User = "git";
          ForwardAgent = true;
          IdentityFile = "~/.ssh/id_ed25519";
        };
      };
    };

    npm.enable = true;
    uv.enable = true;
    ty.enable = true;
    ruff.enable = true;

    # Terminal
    kitty = {
      enable = true;
      font = {
        name = "JetBrainsMono Nerd Font";
        package = pkgs.nerd-fonts.jetbrains-mono;
      };
      settings = {
        # background_opacity = "0.75";
        window_padding_width = 12;
      };
    };

    # alacritty = {
    #   enable = true;
    #   theme = "catppuccin_mocha";
    #   settings = {
    #     window = {
    #       padding = {
    #         x = 8;
    #         y = 8;
    #       };

    #       opacity = 0.8;
    #       blur = true;
    #       title = "ALTERNITY";
    #     };

    #     font = {
    #       normal = {
    #         family = "JetBrainsMono Nerd Font";
    #         style = "Regular";
    #       };
    #       bold = {
    #         family = "JetBrainsMono Nerd Font";
    #         style = "Bold";
    #       };
    #       italic = {
    #         family = "JetBrainsMono Nerd Font";
    #         style = "Italic";
    #       };
    #       bold_italic = {
    #         family = "JetBrainsMono Nerd Font";
    #         style = "Bold Italic";
    #       };
    #       size = 11.0;
    #     };
    #   };
    # };

    fish = {
      enable = true;
      shellInit = ''
        fish_add_path $HOME/.local/bin
      '';
    };

    starship = {
      enable = true;
      enableFishIntegration = true;
    };
  };

  services.gnome-keyring.enable = true;

  # services.kdeconnect.enable = true;

  # Important
  programs.home-manager.enable = true;
}
