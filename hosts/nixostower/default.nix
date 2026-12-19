# default for desktop at appartment
{pkgs, ...}:

{
  imports = [
    ./hardware-configuration.nix 
    ../../modules/nixos 
  ];

  networking.hostName = "nixostower";

  #put the bootloader settings from generated conf on desktop 
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  #luks settings
  boot.initrd.luks.devices."luks-e0f933cb-bdf7-43fb-a324-939dc7b91232".device = "/dev/disk/by-uuid/e0f933cb-bdf7-43fb-a324-939dc7b91232";


  #loading graphics driver
  hardware.amdgpu.initrd.enable = true;
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  #jacks for guitar/audiointerface
  services.pipewire.jack.enable = true;
  security.rtkit.enable = true;

  #OBS setup
  programs.obs-studio = {
    enable = true;
    enableVirtualCamera = true;
    plugins = with pkgs.obs-studio-plugins; [
      obs-pipewire-audio-capture
    ];
  };

  #tower specific packages
  home-manager.users.spyue = {pkgs, pkgs-unstable, ...}: {
    imports = [../../modules/home];

    xdg.desktopEntries.grimoire = {
      name = "Grimoire";
      comment = "Deadlock mod manager";
      exec = "/home/spyue/Apps/grimoire/Grimoire.AppImage";
      terminal = false;
      categories = [ "Game" ];
    };

    xdg.desktopEntries.guitarix = {
      name = "Guitarix";
      comment = "Virtual guitar amplifier";
      exec = "${pkgs.pipewire.jack}/bin/pw-jack guitarix";
      terminal = false;
      categories = [ "Audio" ];
    };

    home.shellAliases.guitarix = "${pkgs.pipewire.jack}/bin/pw-jack guitarix";

    home.packages = with pkgs; [
      (btop.override { rocmSupport = true; })

      pkgs-unstable.vesktop 
      prismlauncher
      deadlock-mod-manager
      kdePackages.kdenlive
      shipwright
      dolphin-emu
      osu-lazer-bin
    ];
  };

  #add state version once initialized 
  system.stateVersion = "26.05";
}
