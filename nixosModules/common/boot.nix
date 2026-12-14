{
  lib,
  config,
  ...
}:

{
  options = {
    custom.boot.enable = lib.mkEnableOption "Enable bootloader configuration";
  };

  config = lib.mkIf config.custom.boot.enable {
    /*
      boot.loader.systemd-boot = {
      enable = true;
      configurationLimit = 10;
      };
      boot.loader.grub.enable = false;
    */

    /*
      environment.systemPackages = with pkgs; [
        sbctl
      ];
    */

    boot = {
      loader.timeout = 5;
      # initrd.verbose = false;
      /*
        kernelParams = [
          "quiet"
          "loglevel=3"
          "udev.log_level=3"
        ];
      */
    };

    boot.loader.systemd-boot = {
      enable = lib.mkForce false;
      consoleMode = "max";
      configurationLimit = 10;
      editor = false;
      bootCounting = {
        enable = true;
        tries = 2;
      };
    };

    boot.lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
      autoGenerateKeys.enable = true;
      autoEnrollKeys = {
        enable = true;
        autoReboot = true;
      };
    };
  };
}
