{
  description = "Modular flake-based NixOS configuration for my machines";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    windscribe = {
      url = "github:ParkerrDev/nixpkgs-windscribe";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lazyvim = {
      url = "github:pfassina/lazyvim-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Existing LazyVim configuration lives in the dotfiles repository.
    nvimConfig = {
      url = "path:/home/jaron/dotfiles/nvim/.config/nvim";
      flake = false;
    };
    # Do not add nixpkgs.follows here: overriding an input changes the
    # derivation hash and causes binary cache misses on noctalia.cachix.org.
    luciole.url = "github:noctalia-dev/luciole";
  };

  outputs =
    { self, nixpkgs, home-manager, windscribe, lazyvim, nvimConfig, luciole }:
    let
      system = "x86_64-linux";

      # Every host lives at ./hosts/<name>/default.nix.
      # Add additional machines by adding their folder and adding an entry below.
      mkHost =
        host:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit self lazyvim nvimConfig luciole; };
          modules = [
            home-manager.nixosModules.home-manager
            windscribe.nixosModules.windscribe
            ./hosts/${host}/default.nix
          ];
        };
    in
    {
      nixosConfigurations = {
        laptop = mkHost "laptop";
      };
    };
}
