{ config, pkgs, lib, ... }:

{
  environment.systemPackages = with pkgs; [
    btop
    htop
    neovim
    stow
    firefox
    tmux

    curl
    file
    git
    lm_sensors
    pciutils
    unzip
    usbutils
    wget
    gcc
    clang
  ];
}
