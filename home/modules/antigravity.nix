{ pkgs, ... }:
let
  antigravityConfigPath = "/home/alternity/.config/Antigravity";
  antigravityExtensionsPath = "/home/alternity/.antigravity/extensions";
in
{
  home.shellAliases = {
    code = "${pkgs.antigravity-ide}/bin/antigravity-ide --user-data-dir ${antigravityConfigPath} --extensions-dir ${antigravityExtensionsPath}";
  };

  home.sessionVariables = {
    EDITOR = "${pkgs.antigravity-ide}/bin/antigravity";
  };

  programs.antigravity = {
    enable = true;
    package = pkgs.antigravity-ide;
    profiles.default = {
      userSettings = {
        "workbench.sideBar.location" = "right";
        "editor.inlineSuggest.enabled" = false;
        "security.workspace.trust.untrustedFiles" = "open";
        "workbench.colorTheme" = "Catppuccin Mocha";
        "editor.fontFamily" = "'JetBrainsMono Nerd Font', monospace";
        "editor.fontLigatures" = true;
        "terminal.integrated.fontFamily" = "'JetBrainsMono Nerd Font'";
        "workbench.iconTheme" = "material-icon-theme";
      };
      extensions = with pkgs.vscode-extensions; [
        catppuccin.catppuccin-vsc
        pkief.material-icon-theme
        jnoortheen.nix-ide
        ms-python.python
        ms-python.vscode-python-envs
        ms-python.debugpy
        vue.volar
      ];
      keybindings = [
        {
          key = "ctrl+alt+l";
          command = "antigravity.insertSnippet";
          when = "editorTextFocus";
        }
        {
          key = "ctrl+l";
          command = "-antigravity.insertSnippet";
          when = "editorTextFocus";
        }
        {
          key = "ctrl+alt+l";
          command = "antigravity.insertTerminalSnippet";
          when = "false";
        }
        {
          key = "ctrl+l";
          command = "-antigravity.insertTerminalSnippet";
          when = "false";
        }
        {
          key = "ctrl+alt+l";
          command = "notebook.centerActiveCell";
          when = "notebookEditorFocused";
        }
        {
          key = "ctrl+l";
          command = "-notebook.centerActiveCell";
          when = "notebookEditorFocused";
        }
        {
          key = "ctrl+alt+l";
          command = "antigravity.toggleChatFocus";
          when = "!terminalFocus";
        }
        {
          key = "ctrl+l";
          command = "-antigravity.toggleChatFocus";
          when = "!terminalFocus";
        }
        {
          key = "ctrl+alt+l";
          command = "antigravity.toggleChatFocus";
          when = "!antigravity.chatFocused && !editorTextFocus && !terminalFocus";
        }
        {
          key = "ctrl+l";
          command = "-antigravity.toggleChatFocus";
          when = "!antigravity.chatFocused && !editorTextFocus && !terminalFocus";
        }
        {
          key = "ctrl+alt+l";
          command = "antigravity.toggleChatFocus";
          when = "antigravity.chatFocused && !editorTextFocus && !terminalFocus";
        }
        {
          key = "ctrl+l";
          command = "-antigravity.toggleChatFocus";
          when = "antigravity.chatFocused && !editorTextFocus && !terminalFocus";
        }
        {
          key = "ctrl+alt+l";
          command = "antigravity.sendTerminalToSidePanel";
          when = "terminalFocus";
        }
        {
          key = "ctrl+l";
          command = "-antigravity.sendTerminalToSidePanel";
          when = "terminalFocus";
        }
      ];
    };
  };
}
