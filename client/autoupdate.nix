{
  lib,
  pkgs,
  ...
}: {
  #####################
  #-=# ENVIRONMENT #=-#
  #####################
  environment.etc."scripts/autoupdate.sh".text = builtins.readFile ./resources/autoupdate.sh;

  ###############
  #-= SYSTEM #=-#
  ###############
  system.autoUpgrade.enable = lib.mkForce false;

  #############
  #-=# NIX #=-#
  #############
  nix.gc.automatic = lib.mkForce false;
  nix.optimise.automatic = lib.mkForce false;

  ################
  #-= SYSTEMD #=-#
  ################
  systemd = {
    services = {
      nix-autoupdate = {
        description = "nixos autoupdater";
        after = ["network-online.target"];
        wants = ["network-online.target"];
        wantedBy = ["multi-user.target"];
        serviceConfig = {
          User = "root";
          Type = "oneshot";
          RemainAfterExit = false;
          ExecStart = "/run/current-system/sw/bin/sh /etc/scripts/autoupdate.sh";
        };
      };
    };
    timers = {
      nix-autoupdate-every-hour = {
        wantedBy = ["timers.target"];
        timerConfig = {
          OnBootSec = "120m";
          OnUnitActiveSec = "60m";
          Persistent = false;
          Unit = "nix-autoupdate.service";
        };
      };
    };
  };
}
