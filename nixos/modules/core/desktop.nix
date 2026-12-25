{ config, pkgs, lib, ... }:

{
  # Wayland compositor: Umbriel.
  # Noctalia is the desktop shell; ~/.config/umbriel/config.toml has
  # `autostart = ["noctalia"]`, so Umbriel starts it with each session.
  programs.umbriel.enable = true;
  programs.noctalia.enable = true;

  # Login screen: greetd with noctalia-greeter. The nixpkgs module
  # installs the package, enables greetd/Polkit/AccountsService and points
  # greetd's default session at noctalia-greeter-session.
  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      session.default = "Umbriel";
      user.default = "jaron";
      keyboard = {
        layout = "us";
        variant = "altgr-intl";
        numlock = true;
      };
    };
  };

  services.xserver.enable = true;
  services.libinput.enable = true;
  services.udisks2.enable = true;
  services.gvfs.enable = true;

  xdg.portal.enable = true;
}
