{ config, pkgs, lib, ... }:

{
  # Required for megasync (and the NVIDIA driver/microcode packages).
  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    auto-optimise-store = true;
    # Pre-built Luciole binaries.
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
  };

  # nh is the Nix CLI helper. The host-specific flake path is set in the
  # host configuration.
  programs.nh = {
    enable = true;

    # Replaces nix.gc: weekly `nh clean all` cleans old system/user
    # generations, then runs garbage collection on the Nix store.
    clean = {
      enable = true;
      dates = "weekly";
      extraArgs = "--keep 3 --keep-since 7d";
    };
  };
}
