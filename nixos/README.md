# NixOS configuration

Flake-based, modular NixOS configuration for my laptop.

## Layout

```
flake.nix                          # Flake inputs and nixosConfigurations
hosts/
  laptop/
    default.nix                    # Host module: imports the modules it needs
    hardware-configuration.nix     # Filesystems, swap, bootloader, kernel modules
modules/
  core/                            # Shared system configuration
    boot.nix
    nix.nix
    locale.nix
    networking.nix
    users.nix
    audio.nix
    bluetooth.nix
    fonts.nix
    desktop.nix                    # Umbriel + Noctalia + noctalia-greeter
    home-manager.nix               # Home Manager user configuration
  hardware/
    laptop.nix                     # Laptop services, Intel graphics, firmware
    nvidia-optimus.nix             # NVIDIA GeForce 930M + Intel HD 5500 PRIME
  packages/
    system.nix                     # Packages from pkglist.txt
    windscribe.nix                 # Enables the windscribe flake module
home/
  default.nix                      # Home Manager links to existing dotfiles
```

## Usage

[`nh`](https://github.com/nix-community/nh) (the Nix CLI helper) is enabled
system-wide through `programs.nh`. 

```sh
# Build and switch the laptop configuration
nh os switch

# Build and make it the default boot entry
nh os boot

# Build and activate without making it the default
nh os test

# Build without activating
nh os build

# Update flake inputs, then switch
nh os switch --update

# Search nixpkgs packages or NixOS/home-manager options
nh search ripgrep
nh search options programs.lazyvim
```

The equivalent raw NixOS command for switching is:

```sh
sudo nixos-rebuild switch --flake .#laptop
```

`programs.nh.clean` enables the `nh-clean` systemd timer. It runs
`nh clean all --keep 3 --keep-since 7d` weekly, cleaning old system/user
generations and collecting Nix store garbage. This replaces the previous
`nix.gc` timer.

Install from a NixOS ISO (review `hardware-configuration.nix` first if the
partition UUIDs have changed):

```sh
sudo nixos-install --flake .#laptop
```

`flake.lock` pins nixpkgs to the current `nixos-26.11` revision. Update it
deliberately with `nix flake update` or `nh os switch --update` when you want
newer packages.

After installing, set a real password for `jaron` (the initial password is
`changeme`):

```sh
passwd
```

Home Manager links the existing configurations from `~/dotfiles` into the
home directory (using out-of-store symlinks), so edits in this repository
remain live. This covers `fastfetch`, `fish`, `herdr`, `kitty`, `nvim`,
`starship`, `zed`, and `zsh`, plus the Umbriel and Noctalia desktop configs.
`stow` is still installed, but is no longer required for these paths.

## Neovim

Neovim uses [pfassina/lazyvim-nix](https://github.com/pfassina/lazyvim-nix).
The existing LazyVim configuration is read from `nvim/.config/nvim` and
materialized into `~/.config/nvim` by the Home Manager module. Home Manager
also makes Neovim the default editor and provides extra build tools such as
compilers, Node.js, Python and unzip.

## Desktop

- **WM:** Umbriel (`programs.umbriel`)
- **Shell:** Noctalia (`programs.noctalia`), launched by `umbriel` via
  `~/.config/umbriel/config.toml` (`autostart = ["noctalia"]`)
- **Login screen:** Noctalia Greeter via
  `services.displayManager.noctalia-greeter` (greetd backend), defaulting to
  the `Umbriel` session and user `jaron`

## Windscribe

Windscribe is provided by the
[`ParkerrDev/nixpkgs-windscribe`](https://github.com/ParkerrDev/nixpkgs-windscribe)
flake. It is wired into the flake as an input and its NixOS module is enabled
with `services.windscribe.enable = true`.

## Adding a host

1. Copy `hosts/laptop/` to `hosts/<new-host>/`.
2. Adjust `hardware-configuration.nix`, `networking.hostName`, and imported
   modules as needed.
3. Add `new-host = mkHost "new-host";` to `nixosConfigurations` in
   `flake.nix`.
