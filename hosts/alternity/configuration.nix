{ lib, pkgs, ... }:
{
  boot.kernelPackages = pkgs.linuxPackages_cachyos;

  nixpkgs.config.allowUnfree = lib.mkForce true;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      libsecret
      glib
    ];
  };

  networking.hostName = "alternity";
  networking = {
    networkmanager.enable = true;
    networkmanager.plugins = with pkgs; [ networkmanager-openvpn ];
    networkmanager.wifi.powersave = false;
  };

  # System locale
  time.timeZone = "Asia/Makassar";
  i18n.defaultLocale = "en_US.UTF-8";

  # Users
  users.users.aru = {
    isNormalUser = true;
    description = "Aru Rikuhachima";
    shell = pkgs.fish;
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
      "nginx"
    ];
  };

  programs.fish.enable = true;

  # Extra Hardware configs
  hardware.bluetooth = {
    enable = lib.mkDefault true;
    powerOnBoot = lib.mkDefault true;
  };
  boot.initrd.kernelModules = [ "amdgpu" ];
  boot.initrd.availableKernelModules = [
    "nvme"
    "xhci_pci"
    "usb_storage"
    "usbhid"
    "sd_mod"
  ];
  boot.supportedFilesystems = {
    ntfs = lib.mkDefault true;
    btrfs = lib.mkDefault true;
    exfat = lib.mkDefault true;
  };

  # Boots
  boot.loader.efi.canTouchEfiVariables = lib.mkDefault true;

  boot.loader.grub = {
    enable = lib.mkForce true;
    efiSupport = true;
    device = "nodev";
    useOSProber = true;
  };
  boot.loader.elegant-grub2-theme = {
    enable = true;
    theme = "mojave";
    type = "float";
    side = "right";
    color = "dark";
    screen = "1080p";
    logo = "system";
  };

  # boot.loader.limine = {
  #   enable = lib.mkForce true;
  #   maxGenerations = 10;
  #   style.interface.branding = "ALTERNITY";
  #   extraEntries = ''
  #     /Windows
  #       protocol: efi
  #       path: boot():/EFI/Microsoft/Boot/bootmgfw.efi
  #   '';
  # };

  # Loading Screen
  boot.plymouth = {
    enable = lib.mkDefault true;
    theme = "hexagon_dots";
    themePackages = with pkgs; [
      (adi1090x-plymouth-themes.override {
        selected_themes = [ "hexagon_dots" ];
      })
    ];
  };

  # Extra boot options
  boot = {
    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "splash"
      "boot.shell_on_fail"
      "loglevel=3"
      "rd.systemd.show_status=false"
      "rd.udev.log_level=3"
      "udev.log_priority=3"
    ];
  };

  # Sound options
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # xserver
  services.xserver = {
    enable = lib.mkDefault true;
    videoDrivers = [ "amdgpu" ];
    xkb = {
      layout = "us";
      variant = "";
    };
  };

  # CUPS for printing documents
  services.printing = {
    enable = true;
    drivers = with pkgs; [
      gutenprint
      splix
    ];
  };

  environment.systemPackages = with pkgs; [
    docker-compose
    gparted
    ntfs3g
    devenv
    polkit_gnome
  ];

  programs.dconf.enable = true;

  fonts = {
    fontconfig = {
      enable = true;
      defaultFonts = {
        sansSerif = [ "Adwaita Sans" ];
      };
    };
    packages = with pkgs; [
      corefonts
      adwaita-fonts
    ];
  };

  programs.localsend = {
    enable = true;
    openFirewall = true;
  };

  programs.firefox.enable = lib.mkDefault true;

  programs.appimage = {
    enable = lib.mkDefault true;
    binfmt = true;
  };

  # Wait for umbriel update for RemoteDesktop or use KDE
  # programs.kdeconnect = {
  #   enable = true;
  #   openFirewall = true;
  # };

  # Secret Service
  services.gnome.gnome-keyring.enable = true; # IMPORTANT
  security.polkit.enable = true;
  services.udisks2.enable = true;
  services.dbus.enable = true;

  system.stateVersion = "26.11";
}
