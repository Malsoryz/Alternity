{ pkgs, lib, ... }:
let
  hostname = "aru";
  username = "alternity";
in
{
  home.packages = with pkgs; [
    uv
    ty
    ruff
  ];

  programs.zed-editor = {
    enable = lib.mkDefault true;
    extensions = [
      "html"
      "nix"
      "material-icon-theme"
    ];
    userSettings = {
      git.date_format = "locale";
      cli_default_open_behavior = "existing_window";
      base_keymap = "VSCode";
      ui_font_size = 16;
      buffer_font_size = 15;
      auto_update = false;
      terminal = {
        font_family = "JetBrainsMono Nerd Font";
        line_height = "comfortable";
        working_directory = "current_project_directory";
      };

      languages = {
        "Nix" = {
          formatter.external = {
            command = "${pkgs.nixfmt}/bin/nixfmt";
            arguments = [ "--quiet" "--" ];
          };
          language_servers = [ "nixd" "!nil" ];
        };

        "Python" = {
          language_servers = [ "ty" "ruff" ];
          format_on_save = "on";
          code_actions_on_format = {
            "source.organizeImports.ruff" = true;
            "source.fixAll.ruff" = true;
          };
        };
      };

      lsp = {
        "nixd" = {
          settings = {
            options = {
              nixos.expr = "(builtins.getFlake (builtins.toString ./.)).nixosConfigurations.${hostname}.options";
              home-manager.expr = "(builtins.getFlake (builtins.toString ./.)).homeConfigurations.${username}.options";
            };
            diagnostic.suppress = [ "sema-extra-with" ];
          };
        };

        "ty" = {
          binary.arguments = [ "server" ];
        };
        "ruff" = {
          initialization_options = {
            settings = {};
          };
        };
      };
    };
  };
}
