{ config, pkgs, lib, ... }:

{
  boot.tmp.cleanOnBoot = true;
  boot.kernelParams = [
    "quiet"
    "loglevel=3"
  ];
}
