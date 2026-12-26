{ config, pkgs, lib, ... }:

{
  fonts.enableDefaultPackages = true;

  fonts.packages = with pkgs; [
    # pkglist.txt: otf-geist-mono-nerd
    nerd-fonts.geist-mono
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
    noto-fonts
  ];

  fonts.fontconfig.defaultFonts.monospace = [
    "GeistMono Nerd Font"
    "DejaVu Sans Mono"
  ];
}
