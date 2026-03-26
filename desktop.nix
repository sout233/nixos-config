{ config, lib, pkgs, ... }:

{
  # DE/WM
  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  programs.niri.enable = true;

  # wayland base
  programs.dconf.enable = true;
  programs.xwayland.enable = true;
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [ xdg-desktop-portal-gnome xdg-desktop-portal-gtk ];
    config.common.default = [ "gnome" "gtk" ];
  };

  # audio & input
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };
  services.libinput.enable = true;

  # fonts
  fonts.packages = with pkgs; [
    jetbrains-mono
    sarasa-gothic
    maple-mono.NF-CN
  ];

  # de env
  environment.sessionVariables = {
    GDK_BACKEND = "wayland,x11";
    NIXOS_OZONE_WL = "1";
    WEBKIT_DISABLE_DMABUF_RENDERER = "0";
  };
}
