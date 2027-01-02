{ lib, pkgs, ... }:
let
  nas = "192.168.180.210";

  common = {
    repository = "sftp:nas-backup:/backups/solstheim";
    passwordFile = "/etc/restic/password";
  };

  # These use SQLite, which is not safe to copy while it is being written to
  stoppedServices = lib.concatStringsSep " " [
    "forgejo.service"
    "karakeep-web.service"
    "karakeep-workers.service"
  ];

  databaseDumps = [
    "mysql-backup.service"
    "postgresqlBackup.service"
  ];

  alert = [ "backup-alert@%N.service" ];
in
{
  programs.ssh = {
    knownHosts.${nas}.publicKey =
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICc7R6w25XZHt24cVr5V6SNGAzSpcFHIP69dCp5ZmR6K";
    extraConfig = ''
      Host nas-backup
        HostName ${nas}
        User restic
        IdentityFile /etc/restic/id_ed25519
        IdentitiesOnly yes
        BatchMode yes
        ConnectTimeout 15
        ServerAliveInterval 15
    '';
  };

  services = {
    postgresqlBackup = {
      enable = true;
      # Started by the restic job, so that every snapshot has a fresh dump
      startAt = [ ];
    };

    mysqlBackup = {
      enable = true;
      databases = [ "grimmory" ];
      singleTransaction = true;
    };

    # The NAS copies the repository off-site at 03:00, so both jobs have to be
    # finished by then
    restic.backups = {
      nas = common // {
        initialize = true;
        paths = [
          "/var/backup/mysql"
          "/var/backup/postgresql"
          "/var/lib/forgejo"
          "/var/lib/grimmory"
          "/var/lib/karakeep"
          "/var/lib/paperless"
        ];
        exclude = [
          "/var/lib/forgejo/data/indexers"
          "/var/lib/paperless/index"
          "/var/lib/paperless/log"
        ];
        backupPrepareCommand = "systemctl stop ${stoppedServices}";
        backupCleanupCommand = "systemctl start ${stoppedServices}";
        timerConfig = {
          OnCalendar = "01:00";
          Persistent = true;
        };
      };

      # Separate from the backup to keep the downtime of the services short
      nas-maintenance = common // {
        createWrapper = false;
        pruneOpts = [
          "--keep-daily 7"
          # By default, snapshots with different paths are counted separately,
          # so old ones would never expire after a change to the paths
          "--group-by host"
        ];
        runCheck = true;
        timerConfig.OnCalendar = "02:00";
      };
    };
  };

  # Started by the restic job, like the PostgreSQL dump
  systemd.timers.mysql-backup.enable = false;

  systemd.services = {
    restic-backups-nas = {
      wants = databaseDumps;
      after = databaseDumps;
      onFailure = alert;
      serviceConfig.TimeoutStartSec = "45min";
    };
    restic-backups-nas-maintenance = {
      onFailure = alert;
      serviceConfig.TimeoutStartSec = "45min";
    };
    mysql-backup.onFailure = alert;
    postgresqlBackup.onFailure = alert;

    "backup-alert@" = {
      description = "Send a notification about %i";
      wants = [ "network-online.target" ];
      after = [ "network-online.target" ];
      path = [ pkgs.curl ];
      scriptArgs = "%i";
      # Anyone who knows the topic can read it, so its URL is kept out of the
      # repository and the process list
      script = ''
        printf 'url = "%s"\n' "$(cat "$CREDENTIALS_DIRECTORY/ntfy-url")" |
          curl --config - --fail --silent --show-error --output /dev/null \
            --max-time 20 --retry 5 --retry-all-errors \
            --header "Title: Backup job failed" \
            --header "Priority: high" \
            --header "Tags: warning" \
            --data "$1"
      '';
      serviceConfig = {
        Type = "oneshot";
        DynamicUser = true;
        LoadCredential = "ntfy-url:/etc/ntfy/url";
      };
    };
  };
}
