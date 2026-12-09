{ pkgs, inputs, ... }:
{
  boot.initrd.kernelModules = [ "amdgpu" ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  programs.steam = {
    enable = true;
    extraCompatPackages = with pkgs; [ proton-ge-bin ];
  };

  programs.gamemode.enable = true;

  environment.systemPackages = with pkgs; [
    steam-run
    mangohud
    protonup-qt
    gamemode
    lutris
    protonplus

    linuxConsoleTools
    jstest-gtk
    antimicrox
    evtest
  ];

  # Controller

  hardware.uinput.enable = true;

  # Sunshine -- Game Streaming for android to play game from laptop

  services.sunshine = {
    enable = false;
    capSysAdmin = true;
    openFirewall = true;
  };

  systemd.user.services.sunshine = {
    environment = {
      MANGOHUD = "0";
      DISABLE_VULKAN_LAYER_MANGOHUD_1 = "1";
      VK_LOAD_LAYERS = "";
      SUNSHINE_XDG_PORTAL = "1";
    };
  };

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = "*";
  };
}
