{ settings, ... }:

{
  custom.autoFlakeUpdate.enable = true;
  custom.borgbackup.enable = true;
  custom.doco-cd.enable = true;
  custom.intel.enable = true;
  custom.ssh.enable = true;
  custom.swap = {
    swapFile = {
      enable = true;
      sizeGiB = 8;
    };
    zramSwap.enable = true;
  };
  custom.syncthing.enable = true;

  /*
    fileSystems."/mnt/sdb" = {
      device = "/dev/mapper/sdb-crypted";
      fsType = "ext4";
      options = [
        "nofail"
        "nosuid"
        "nodev"
        "noatime"
        "noexec"
      ];
    };

    fileSystems."/mnt/sdc" = {
      device = "/dev/mapper/sdc-crypted";
      fsType = "ext4";
      options = [
        "nofail"
        "nosuid"
        "nodev"
        "noatime"
        "noexec"
      ];
    };

    environment.etc.crypttab.text = ''
      sdb-crypted UUID=bdd53395-58e0-48cd-9077-0509588b7b78 /root/luks-keyfile-sdb
      sdc-crypted UUID=d0adb292-85fe-4b2e-8930-28b9c3d349c9 /root/luks-keyfile-sdc
    '';
  */
}
