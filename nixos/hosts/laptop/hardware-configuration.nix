# Hardware configuration for the current Toshiba Satellite P50-C laptop.
# Filesystem UUIDs and the EFI mount point are taken from the current system's
# /etc/fstab. Review these before installing if the disk layout changes.
{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}:

{
  nix.settings = {
    max-jobs = 2;
    cores = 3;
  };

  # SATA/AHCI laptop storage and USB/SD controllers.
  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "ehci_pci"
    "ahci"
    "usb_storage"
    "sd_mod"
    "sdhci_pci"
    "rtsx_pci_sdmmc"
  ];

  # Intel HD Graphics 5500 (Broadwell) early KMS.
  boot.initrd.kernelModules = [ "i915" ];

  boot.kernelModules = [
    "kvm-intel"
    "iwlwifi"
    "r8169"
  ];

  boot.extraModulePackages = [ ];

  fileSystems."/" =
    { device = "/dev/disk/by-uuid/cc324d8b-e9e0-49d5-b9ef-948643548a71";
      fsType = "ext4";
    };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/A2D6-56E1";
      fsType = "vfat";
      options = [ "fmask=0077" "dmask=0077" ];
    };

  swapDevices =
    [ { device = "/dev/disk/by-uuid/a8b3afea-3013-4306-998a-5882caa463a2"; }
    ];

  # Use the GRUB 2 boot loader.
  boot.loader = {
    timeout = 10;
    systemd-boot.enable = false;
    efi = {
      efiSysMountPoint = "/boot";
      canTouchEfiVariables = true;
    };

    grub = {
      enable = true;
      efiSupport = true;
      devices = ["nodev"];
      useOSProber = true;
      extraEntriesBeforeNixOS = false;
      extraEntries = ''
        menuentry "Reboot" {
          reboot
        }
        menuentry "Poweroff" {
          halt
        }
      '';
    };
  };

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
}
