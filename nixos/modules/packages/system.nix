{ config, pkgs, lib, ... }:

{
  environment.systemPackages = with pkgs; [
    # pkglist.txt
    bat
    btop
    eza
    fastfetch
    fd
    fish
    fzf
    herdr # herdr-bin in pkglist.txt
    htop
    kitty
    lazygit
    megasync # megasync-bin in pkglist.txt (unfree)
    neovim
    # otf-geist-mono-nerd is installed via modules/core/fonts.nix
    qbittorrent
    ripgrep
    starship
    stow
    # windscribe-v2-bin is installed by the windscribe NixOS module
    yazi
    zed-editor # zed in pkglist.txt
    zoxide
    zsh

    # Small set of essentials for bootstrapping/administration.
    curl
    file
    git
    lm_sensors
    pciutils
    unzip
    usbutils
    wget
  ];
}
