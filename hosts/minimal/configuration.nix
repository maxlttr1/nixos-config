{ lib, pkgs, ... }:

{
  custom.boot.enable = lib.mkForce false;
  custom.clamav.enable = lib.mkForce false;
  # custom.flatpak.enable = true;
  custom.networkManager.enable = lib.mkForce true;
  custom.ssh.enable = true;
  custom.syncthing.enable = true;

  boot.kernelPackages = lib.mkForce pkgs.linuxPackages;
  boot.kernelParams = lib.mkForce [ ];
}
