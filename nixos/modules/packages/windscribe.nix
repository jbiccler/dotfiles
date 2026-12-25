{ config, pkgs, lib, ... }:

{
  # Package and NixOS module come from the ParkerrDev/nixpkgs-windscribe flake
  # input (wired up in flake.nix). The module installs the Windscribe client,
  # helper daemon, setgid engine wrapper and helper runtime tools.
  services.windscribe.enable = true;
}
