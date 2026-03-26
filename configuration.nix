{ config, lib, pkgs, inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./nvidia.nix
    ./desktop.nix
    ./fcitx5.nix 
  ];

  # boot
  boot.loader.systemd-boot = {
    enable = true;
    configurationLimit = 6;
  };
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  boot.supportedFilesystems = [ "ntfs" ];
  fileSystems."/mnt/windows" = {
    device = "/dev/disk/by-uuid/389A46F09A46A9E8";
    fsType = "ntfs3";
    options = [
      "rw"
      "uid=1000"
      "gid=100"
      "umask=000"
      "nofail"
    ];
  };

  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  # nix pkg
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };
  nix.settings = {
    auto-optimise-store = true;
    substituters = [ "https://mirror.sjtu.edu.cn/nix-channels/store" ];
    experimental-features = [ "nix-command" "flakes" ];
    trusted-users = [ "root" "sout" ];
  };
  nixpkgs.config.allowUnfree = true;

  systemd.services.nix-daemon.serviceConfig.Environment = [
    "http_proxy=http://127.0.0.1:7890"
    "https_proxy=http://127.0.0.1:7890"
  ];

  # net/work
  networking.hostName = "soutnix";
  networking.networkmanager.enable = true;
  time.timeZone = "Asia/Shanghai";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.supportedLocales = [ "en_US.UTF-8/UTF-8" "zh_CN.UTF-8/UTF-8" ];

  # wheel
  users.users.sout = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" ];
    shell = pkgs.fish;
    packages = with pkgs; [ tree ];
  };

  # pg/flake
  programs.fish.enable = true;
  programs.firefox.enable = true;
  programs.clash-verge = {
    enable = true;
    tunMode = true;
    serviceMode = true;
    autoStart = true;
  };

  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc
    zlib
    fuse3
    icu
    nss
    openssl
    curl
    expat
  ];

  # programs.ssh.startAgent = true;

  # environment.systemPackages = with pkgs; [
  #   # term & editor
  #   alacritty vim neovim micro zed-editor helix vscode
  #   # cli
  #   wget jq starship fastfetch nil gemini-cli steam-run git ripgrep fd
  #   direnv nix-direnv
  #   # gui
  #   firefox gparted flclash fuzzel qq obs-studio vlc gedit splayer
  #
  #   # dev
  #   rustc cargo rustfmt
  #   zig zls
  #   clang gcc
  #
  #   # Flake Inputs
  #   inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
  # ];
  
  environment.systemPackages = with pkgs; [
    alacritty vim neovim micro helix
    wget jq starship fastfetch git fd ripgrep
    firefox gparted flclash fuzzel gedit
  ];

  system.stateVersion = "25.11"; 
}
