{ config, pkgs, inputs, ... }:

{
  imports = [
    ./zed.nix
  ];

  home.username = "sout";
  home.homeDirectory = "/home/sout";

  home.packages = with pkgs; [
    # Term & Editor
    alacritty neovim micro helix vscode
    # CLI
    jq starship fastfetch nil gemini-cli steam-run ripgrep fd
    # GUI
    gparted flclash fuzzel qq obs-studio vlc gedit splayer
    # Dev
    rustc cargo rustfmt
    zig zls
    gcc
    godot godot-mono

    # Flake Inputs
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  programs.firefox.enable = true;

  programs.fish = {
    enable = true;
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.git = {
    enable = true;
    settings = {
        user = {
        name = "sout233";
        email = "sout233@163.com";
     };
    };
  };

  home.stateVersion = "25.11";

  programs.home-manager.enable = true;
}
