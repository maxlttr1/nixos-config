{ lib, config, ... }:

{
  options = {
    custom.systemd.enable = lib.mkEnableOption "Enable systemd config";
  };

  config = lib.mkIf config.custom.systemd.enable {
    services.journald.settings.Journal = {
      SystemMaxFileSize = "500M";
      SystemMaxFiles = 10;
      MaxRetentionSec = "7day";
      Audit = "no";
    };

    systemd.coredump.settings.Coredump = {
      MaxUse = "500M";
    };
  };
}
