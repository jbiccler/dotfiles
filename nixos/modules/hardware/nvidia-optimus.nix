{ config, pkgs, lib, ... }:

{
  # Intel HD Graphics 5500 + NVIDIA GeForce 930M (GM108M, Maxwell).
  # Maxwell is supported by the 580 LTSB driver, not by newer branches.
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    branch = "legacy_580";
    open = false;
    gsp.enable = false;
    modesetting.enable = true;
    powerManagement.enable = true;

    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };

      # Bus IDs from `lspci`: 00:02.0 (Intel) and 09:00.0 (NVIDIA).
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:9:0:0";
    };
  };
}
