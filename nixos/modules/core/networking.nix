{ config, pkgs, lib, ... }:

{
  networking.networkmanager.enable = true;
  networking.firewall.enable = true;

  # Let NetworkManager manage Wi-Fi (iwlwifi) and wired (r8169) connections.
  networking.networkmanager.wifi.powersave = false;
}
