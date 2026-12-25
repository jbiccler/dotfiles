{ config, pkgs, lib, ... }:

{
  users.users.jaron = {
    isNormalUser = true;
    description = "Jaron";
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "audio"
      "input"
      "render"
      "lp"
      "kvm"
    ];
    shell = pkgs.fish;

    # Change this promptly after the first login with `passwd`.
    initialPassword = "changeme";
  };

  programs.fish.enable = true;
  programs.zsh.enable = true;
}
