{ config, pkgs, lib, ... }:

{
  imports = [
    ./hardware-configuration.nix

    ../../modules/core/boot.nix
    ../../modules/core/nix.nix
    ../../modules/core/locale.nix
    ../../modules/core/networking.nix
    ../../modules/core/users.nix
    ../../modules/core/audio.nix
    ../../modules/core/bluetooth.nix
    ../../modules/core/fonts.nix
    ../../modules/core/desktop.nix
    ../../modules/core/home-manager.nix

    ../../modules/hardware/laptop.nix
    ../../modules/hardware/nvidia-optimus.nix

    ../../modules/packages/system.nix
    ../../modules/packages/windscribe.nix
  ];

  networking.hostName = "laptop-jaron";

  # The NixOS release this machine was first installed with.
  system.stateVersion = "26.11";
}
