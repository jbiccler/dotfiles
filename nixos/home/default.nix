{ config, pkgs, lib, lazyvim, nvimConfig, luciole, ... }:

let
  # The dotfiles repository is kept at ~/dotfiles; Home Manager links the
  # existing configuration directories from there instead of copying them.
  dotfiles = "${config.home.homeDirectory}/dotfiles";
  link = path: config.lib.file.mkOutOfStoreSymlink path;
in

{
  imports = [
	  lazyvim.homeManagerModules.default
	  luciole.homeModules.default
  ];

  home.username = "jaron";
  home.homeDirectory = "/home/jaron";
  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    bat
    eza
    en-croissant
    fastfetch
    fd
    fish
    fzf
    go
    google-chrome
    herdr
    kitty
    lazygit
    megasync
    opencode
    qbittorrent
    ripgrep
    rustup
    starship
    typst
    yazi
    zed-editor
    zoxide
    zsh
  ];

  programs.luciole = {
    enable = true;
    settings = {
      browser = {
        view_mode = "grid";
        show_hidden = true;
      };
    };
  };

  # LazyVim is managed by pfassina/lazyvim-nix. It generates and manages
  # ~/.config/nvim from the existing configuration directory in the repo.
  programs.lazyvim = {
    enable = true;
    installCoreDependencies = true;
    configFiles = builtins.unsafeDiscardStringContext (toString nvimConfig);
    extraPackages = with pkgs; [
      gcc
      gnumake
      nodejs
      python3
      unzip
    ];
    extras = {
      lang.nix.enable = true;
      lang.python = {
        enable = true;
        installDependencies = true;        # Install ruff
        installRuntimeDependencies = false; # Install python3
      };
      lang.rust = {
        enable = true;
        installDependencies = true;        # Install gopls, gofumpt, etc.
        installRuntimeDependencies = false; # Install go compiler
      };
      lang.clangd = {
        enable = true;
        installDependencies = true;     
      };
      lang.cmake = {
        enable = true;
        installDependencies = true;     
      };
      lang.git = {
        enable = true;
        installDependencies = true;     
      };
      lang.docker = {
        enable = true;
        installDependencies = true;     
      };
      lang.markdown = {
        enable = true;
        installDependencies = true;     
      };
      lang.toml = {
        enable = true;
        installDependencies = true;     
      };
      lang.json = {
        enable = true;
        installDependencies = true;     
      };
      lang.go = {
        enable = true;
        installDependencies = true;     
      };
      lang.typst = {
        enable = true;
        installDependencies = true;     
      };
    };
  };

  programs.neovim = {
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };

  # Configurations already present in this dotfiles repository.
  # Only packages from pkglist.txt (plus the desktop configs used by the
  # NixOS desktop module) are linked here. Neovim is configured by lazyvim-nix
  # above instead of being linked directly.
  home.file = {
    # fastfetch
    ".config/fastfetch".source = link "${dotfiles}/fastfetch/.config/fastfetch";

    # fish
    ".config/fish".source = link "${dotfiles}/fish/.config/fish";

    # herdr (herdr-bin in pkglist.txt)
    ".config/herdr".source = link "${dotfiles}/herdr/.config/herdr";

    # kitty
    ".config/kitty".source = link "${dotfiles}/kitty/.config/kitty";

    # starship
    ".config/starship.toml".source = link "${dotfiles}/starship/.config/starship.toml";
    ".config/starship/starship.toml".source = link "${dotfiles}/starship/.config/starship/starship.toml";

    # zed
    ".config/zed".source = link "${dotfiles}/zed/.config/zed";

    # zsh
    ".zshrc".source = link "${dotfiles}/zsh/.zshrc";

    # Desktop configuration used by the NixOS Umbriel/Noctalia modules.
    ".config/umbriel".source = link "${dotfiles}/umbriel/.config/umbriel";
    ".config/noctalia".source = link "${dotfiles}/noctalia/.config/noctalia";
  };
}
