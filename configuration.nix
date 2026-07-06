# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`>

{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos"; # Define your hostname.

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Rome";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";
  console = {
    font = "Lat2-Terminus16";
    # keyMap = "us";
    useXkbConfig = true; # use xkb.options in tty.
  };
  users.users.user = {
    isNormalUser = true;
    extraGroups = [ "wheel" "NetworkManager" ]; # Enable ‘sudo’ for the >
    packages = with pkgs; [
      tree
    ];
  };

# nix garbage collector
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  }; 
 
  programs.hyprland = {
    enable = true;
    # withUWSM = true;
    xwayland.enable = true;
  };

  programs.firefox.enable = true;
  nixpkgs.config.allowUnfree = true;
  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and opt>
  environment.systemPackages = with pkgs; [
    # vim # Do not forget to add an editor to edit configuration.nix! Th>
    wget
    vscode
    firefox
    kitty
    wofi
    waybar
    hyprpaper
    dotnet-sdk_10
    psmisc
    (writeScriptBin "okpaint" ''
      #!/usr/bin/env bash
      cd /home/lorenzo/ok_paint
      ${nix}/bin/nix-shell --run "cd okpaint && dotnet run"
    '')
  ];
    system.stateVersion = "26.05";
}
