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
  # SATA/AHCI laptop storage and USB/SD controllers.
  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "ahci"
    "usb_storage"
    "sd_mod"
    "sdhci_pci"
  ];

  # Intel HD Graphics 5500 (Broadwell) early KMS.
  boot.initrd.kernelModules = [ "i915" ];

  boot.kernelModules = [
    "kvm-intel"
    "iwlwifi"
    "r8169"
  ];

  boot.extraModulePackages = [ ];

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/18b4709d-de2a-48e4-88ed-c9f8fd96cf69";
    fsType = "ext4";
    options = [ "noatime" ];
  };

  fileSystems."/home" = {
    device = "/dev/disk/by-uuid/c34b7d2d-252b-4cc8-91e8-7420acd04f84";
    fsType = "ext4";
    options = [ "noatime" ];
  };

  fileSystems."/boot/efi" = {
    device = "/dev/disk/by-uuid/28D3-1590";
    fsType = "vfat";
    options = [ "umask=0077" ];
  };

  swapDevices = [
    { device = "/dev/disk/by-uuid/c2854047-48c1-4e9c-9237-979bbeb1e5e9"; }
  ];

  # Hibernate/resume using the existing swap partition.
  boot.resumeDevice = "/dev/disk/by-uuid/c2854047-48c1-4e9c-9237-979bbeb1e5e9";

  # Existing CachyOS installation uses GRUB on the EFI system partition.
  # os-prober keeps other OSes (Windows/CachyOS) available in the menu.
  boot.loader = {
    efi = {
      canTouchEfiVariables = true;
      efiSysMountPoint = "/boot/efi";
    };
    grub = {
      enable = true;
      device = "nodev";
      efiSupport = true;
      useOSProber = true;
      configurationLimit = 10;
    };
  };

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
}
