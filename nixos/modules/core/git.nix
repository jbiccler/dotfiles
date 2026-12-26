{ config, pkgs, lib, ... }:

{
  # System-wide Git configuration shared by all hosts.
  # Credentials are stored in the per-user Secret Service keyring instead of
  # plaintext in ~/.git-credentials.
  programs.git = {
    enable = true;
    package = pkgs.gitFull; # includes git-credential-libsecret
    config = {
      credential.helper = "libsecret";
      credential.useHttpPath = true;
    };
  };

  # Provide the Secret Service backend used by git-credential-libsecret.
  services.gnome.gnome-keyring.enable = true;

  # The graphical session is authenticated through greetd, so make sure the
  # keyring is unlocked and started for that PAM session as well.
  security.pam.services.greetd.enableGnomeKeyring = true;
}
