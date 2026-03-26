{ config, lib, pkgs, ... }:

let
  fcitx5-skin-ori = pkgs.stdenv.mkDerivation {
    pname = "fcitx5-skin-ori";
    version = "master";
    src = pkgs.fetchFromGitHub {
      owner = "Reverier-Xu";
      repo = "Ori-fcitx5";
      rev = "master";
      sha256 = "sha256-46O/wCRphjVkYCbr29QqyiGBG27u3UG2DnrInZSQkIA=";
    };
    installPhase = ''
      mkdir -p $out/share/fcitx5/themes
      cp -r Ori* $out/share/fcitx5/themes/
    '';
  };
in
{
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.waylandFrontend = true;
    fcitx5.addons = with pkgs; [
      fcitx5-gtk
      kdePackages.fcitx5-qt
      kdePackages.fcitx5-configtool
      fcitx5-fluent
      fcitx5-skin-ori
      (fcitx5-rime.override { rimeDataPkgs = [ rime-ice ]; })
    ];
  };

  environment.sessionVariables = {
    GTK_IM_MODULE = lib.mkForce "";
    QT_IM_MODULE = lib.mkForce "";
    XMODIFIERS = "@im=fcitx";
  };
}
