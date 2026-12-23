{ pkgs, ... }:
{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  programs = {
    steam = {
      enable = true;
      #gamescopeSession.enable = true;
      extraCompatPackages = with pkgs; [ proton-ge-bin ];
    };
    gamemode.enable = true;
    #gamescope = {
    #  enable = true;
    #  capSysNice = true;
    #};
  };

  environment.systemPackages = with pkgs; [
    steam-run
    mangohud
    gamemode
    lutris
    protonplus
  ];

  # Controller

  hardware.uinput.enable = true;

  # Sunshine -- Game Streaming for android to play game from laptop

  # services.sunshine = {
  #   enable = false;
  #   capSysAdmin = true;
  #   openFirewall = true;
  # };

  # systemd.user.services.sunshine = {
  #   environment = {
  #     MANGOHUD = "0";
  #     DISABLE_VULKAN_LAYER_MANGOHUD_1 = "1";
  #     VK_LOAD_LAYERS = "";
  #     SUNSHINE_XDG_PORTAL = "1";
  #   };
  # };
}
