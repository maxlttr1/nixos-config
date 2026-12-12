{
  lib,
  config,
  pkgs,
  settings,
  ...
}:

{
  options = {
    custom.borgbackup.enable = lib.mkEnableOption "Enable Borg backup job";
  };

  config = lib.mkIf config.custom.borgbackup.enable {
    systemd.tmpfiles.rules = [
      # "d /tmp 1777 root root 10d"
      "d ${config.services.borgbackup.jobs."borgbackup-job-home-stack-sdb".repo} 0700 ${
        config.services.borgbackup.jobs."borgbackup-job-home-stack-sdb".user
      } ${config.services.borgbackup.jobs."borgbackup-job-home-stack-sdb".user} -"
      "d ${config.services.borgbackup.jobs."borgbackup-job-home-stack-sdc".repo} 0700 ${
        config.services.borgbackup.jobs."borgbackup-job-home-stack-sdc".user
      } ${config.services.borgbackup.jobs."borgbackup-job-home-stack-sdc".user} -"
    ];

    services.borgbackup.jobs = {
      "borgbackup-job-home-stack-sdb" = {
        user = "root";
        paths = "/var/lib/docker/volumes";
        exclude = [
          "/var/lib/docker/volumes/shared*"
          "/var/lib/docker/volumes/nextcloud*"
          "re:^/var/lib/docker/volumes/[a-f0-9]{64}$"
        ];
        encryption = {
          mode = "repokey-blake2";
          passCommand = "cat ${config.sops.secrets."borgbackup/borgbackup-job-home-stack".path}";
        };
        repo = "/mnt/sdb/borgbackup-job-home-stack";
        compression = "auto,zstd";
        startAt = "daily";
        prune.keep = {
          daily = 7;
          weekly = 4;
          monthly = 3;
        };
        persistentTimer = true;
        postHook = ''
          ${pkgs.borgbackup}/bin/borg compact ${
            config.services.borgbackup.jobs."borgbackup-job-home-stack-sdb".repo
          }
        '';
      };
      "borgbackup-job-home-stack-sdc" = {
        user = "root";
        paths = "/var/lib/docker/volumes";
        exclude = [
          "/var/lib/docker/volumes/shared*"
          "/var/lib/docker/volumes/nextcloud*"
          "re:^/var/lib/docker/volumes/[a-f0-9]{64}$"
        ];
        encryption = {
          mode = "repokey-blake2";
          passCommand = "cat ${config.sops.secrets."borgbackup/borgbackup-job-home-stack".path}";
        };
        repo = "/mnt/sdc/borgbackup-job-home-stack";
        compression = "auto,zstd";
        startAt = "daily";
        prune.keep = {
          daily = 7;
          weekly = 4;
          monthly = 3;
        };
        persistentTimer = true;
        postHook = ''
          ${pkgs.borgbackup}/bin/borg compact ${
            config.services.borgbackup.jobs."borgbackup-job-home-stack-sdc".repo
          }
        '';
      };
    };

    services.rsync = {
      enable = true;
      jobs."Nextcloud-backup" = {
        sources = [ "/mnt/sdb/Nextcloud-backup" ];
        destination = "/mnt/sdc/Nextcloud-backup";
        timerConfig = {
          OnCalendar = "daily";
          Persistent = true;
        };
        settings = {
          archive = true;
          hard-links = true;
          acls = true;
          xattrs = true;
          numeric-ids = true;
          info = "progress2";
          delete = false;
        };
      };
    };
  };
}
