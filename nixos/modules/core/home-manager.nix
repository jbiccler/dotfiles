{ config, pkgs, lib, lazyvim, nvimConfig, ... }:

{
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;

    # Preserve existing files/symlinks (for example from an earlier Stow
    # setup) instead of failing the first Home Manager activation.
    backupFileExtension = "backup";

    extraSpecialArgs = { inherit lazyvim nvimConfig; };
    users.jaron = import ../../home/default.nix;
  };
}
