{
  config,
  pkgs,
  lib,
  inputs,
  infra,
  self,
  ...
}: {
  ################
  #-=# BUGFIX #=-#
  ################
  nixpkgs.overlays = [bugfix.nix];
  #############
  #-=# NIX #=-#
  #############
  nix = {
    enable = true;
    daemonCPUSchedPolicy = "idle";
    gc.automatic = lib.mkDefault false;
    optimise.automatic = lib.mkDefault false;
    settings = {
      auto-optimise-store = true;
      allowed-users = lib.mkForce ["@wheel"];
      build-dir = "/run/build";
      experimental-features = ["blake3-hashes" "local-overlay-store" "nix-command" "flakes" "verified-fetches"];
      http2 = lib.mkForce true;
      # http3 = lib.mkForce true;
      http-connections = lib.mkForce 10; # default: 25
      sandbox = lib.mkForce true;
      sandbox-build-dir = "/run/build";
      sandbox-fallback = lib.mkForce false;
      stalled-download-timeout = lib.mkDefault "8000";
      trusted-users = lib.mkForce ["@wheel"];
      trace-verbose = true;
      restrict-eval = lib.mkForce false;
      require-sigs = lib.mkForce true;
      preallocate-contents = lib.mkDefault true;
      keep-build-log = lib.mkDefault false;
      keep-derivations = lib.mkDefault false;
      keep-failed = lib.mkDefault false;
      max-jobs = lib.mkDefault "auto"; # default: 1
      allowed-uris = lib.mkDefault [];
      substituters = lib.mkDefault [];
      trusted-public-keys = lib.mkDefault ["cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="];
    };
  };

  #################
  #-=# NIXPKGS #=-#
  #################
  nixpkgs.config = {
    allowBroken = lib.mkDefault false;
    allowUnfree = lib.mkDefault true;
    permittedInsecurePackages = lib.mkDefault [];
  };

  ##############
  #-=# BOOT #=-#
  ##############
  boot = {
    blacklistedKernelModules = lib.mkDefault infra.kernel.blacklist;
    extraModprobeConfig = infra.kernel.modBlacklist;
    kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
    nixStoreMountOpts = lib.mkForce ["ro" "nodev" "nosuid"];
    runSize = "85%";
    supportedFilesystems = infra.kernel.fs.base;
    initrd = {
      availableKernelModules = infra.kernel.whitelist.base;
      compress = "zstd";
      supportedFilesystems = infra.kernel.fs.base;
      luks.mitigateDMAAttacks = lib.mkForce true;
      systemd.emergencyAccess = lib.mkForce false;
    };
    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot = {
        enable = lib.mkDefault true;
        consoleMode = "max";
        configurationLimit = 16;
        editor = lib.mkForce false;
      };
    };
    kernel.sysfs.kernel.mm.transparent_hugepage = {
      enabled = "always";
      defrag = "defer+madvise";
      shmem_enabled = "within_size";
      "hugepages-16kB".enabled = "always";
      "hugepages-32kB".enabled = "always";
      "hugepages-64kB".enabled = "always";
      "hugepages-128kB".enabled = "always";
      "hugepages-256kB".enabled = "always";
      "hugepages-512kB".enabled = "always";
      "hugepages-1024kB".enabled = "always";
    };
    tmp = {
      cleanOnBoot = true;
      tmpfsHugeMemoryPages = "within_size";
      tmpfsSize = "85%";
      useTmpfs = lib.mkForce true;
      useZram = lib.mkForce false;
    };
    zswap = {
      enable = true;
      compressor = "zstd";
      maxPoolPercent = 33;
    };
  };

  #############
  #-= SWAP #=-#
  #############
  swapDevices = lib.mkForce [
    {
      device = "/dev/disk/by-partlabel/disk-main-swap";
      randomEncryption.enable = true;
    }
  ];

  ###############
  #-= SYSTEM #=-#
  ###############
  system = {
    stateVersion = infra.nix.version; # fixed dummy target
    includeBuildDependencies = lib.mkForce false;
  };

  #############
  #-= TIME #=-#
  #############
  time = {
    timeZone = infra.locale.tz;
    hardwareClockInLocalTime = lib.mkForce false;
  };

  ################
  #-= CONSOLE #=-#
  ################
  console = {
    enable = lib.mkForce true;
    earlySetup = lib.mkForce true;
    keyMap = infra.locale.keymap;
  };

  #######################
  #-=# DOCUMENTATION #=-#
  #######################
  documentation = {
    doc.enable = lib.mkForce false;
    dev.enable = lib.mkForce false;
    info.enable = lib.mkForce false;
    nixos.enable = lib.mkForce false;
    man = {
      enable = lib.mkForce true;
      cache.enable = lib.mkForce true;
    };
  };

  ##################
  #-=# HARDWARE #=-#
  ##################
  hardware = {
    acpilight.enable = true;
    enableAllFirmware = lib.mkForce false;
    enableRedistributableFirmware = lib.mkForce true;
    uinput.enable = true;
  };

  ##################
  #-=# SECURITY #=-#
  ##################
  security = {
    pki.caCertificateBlacklist = ["Comodo AAA Services root"]; # "emSign ECC Root CA - G3" "emSign Root CA - C1" "emSign ECC Root CA - C3"
    auditd.enable = false;
    allowSimultaneousMultithreading = true;
    lockKernelModules = lib.mkForce false;
    protectKernelImage = lib.mkForce true;
    audit = {
      enable = lib.mkForce false;
      backlogLimit = 512;
      failureMode = "panic";
      rules = ["-a exit,always -F arch=b64 -S execve"];
    };
    apparmor = {
      enable = lib.mkForce true;
      enableCache = lib.mkDefault true;
      killUnconfinedConfinables = lib.mkForce true;
      packages = with pkgs; [apparmor-profiles];
    };
    sudo-rs = {
      enable = true;
      execWheelOnly = lib.mkForce true;
      wheelNeedsPassword = lib.mkDefault true;
      extraConfig = "Defaults   env_reset,timestamp_timeout=40,!pwfeedback";
    };
    pam = {
      u2f = {
        enable = true;
        control = "sufficient";
        settings = {
          cue = true;
          debug = false;
        };
      };
      services = {
        login = {
          failDelay = {
            enable = true;
            delay = 3500000;
          };
          logFailures = true;
          u2fAuth = true;
          unixAuth = true;
        };
        sudo = {
          failDelay = {
            enable = true;
            delay = 3500000;
          };
          logFailures = true;
          requireWheel = true;
          u2fAuth = true;
          unixAuth = true;
        };
      };
    };
  };

  ###############
  #-=# USERS #=-#
  ###############
  users = {
    mutableUsers = false;
    users = {
      root = {
        hashedPassword = lib.mkForce null; # disable
        openssh.authorizedKeys.keys = ["ssh-ed25519 AAA-#locked#-"];
      };
    };
  };

  ##############
  #-=# I18N #=-#
  ##############
  i18n = {
    defaultLocale = infra.locale.LC.global;
    extraLocaleSettings = {
      LC_ADDRESS = infra.locale.LC.regional;
      LC_IDENTIFICATION = infra.locale.LC.regional;
      LC_MEASUREMENT = infra.locale.LC.regional;
      LC_MONETARY = infra.locale.LC.regional;
      LC_NAME = infra.locale.LC.regional;
      LC_NUMERIC = infra.locale.LC.regional;
      LC_PAPER = infra.locale.LC.regional;
      LC_TELEPHONE = infra.locale.LC.regional;
      LC_TIME = infra.locale.LC.regional;
    };
  };

  #####################
  #-=# ENVIRONMENT #=-#
  #####################
  environment = {
    shells = [pkgs.bashInteractive];
    systemPackages = with pkgs; [
      cryptsetup
      git
      libargon2
      libsmbios
      util-linux
      lsof
      moreutils
      nix-output-monitor
      nvme-cli
      openssl
      rage
      ragenix
      pam_u2f
      smartmontools
      sbctl
    ];
    shellAliases = {
      "l" = "ls -la";
      "e" = "vim";
    };
    etc = {
      "build/nixpkgs-url".text = "${inputs.nixpkgs.outPath or "unknown"}\n";
      "build/branch".text = "${self.sourceInfo.branch or "main"}\n";
      "build/version".text = "${self.shortRev or self.dirtyShortRev or "dirty-uncommitted"}\n";
      "build/system".text = "${config.networking.hostName}\n";
      "fastfetch/config.jsonc".source = doc/fastfetch/ff.jsonc;
    };
  };

  ####################
  #-=# NETWORKING #=-#
  ####################
  networking = {
    enableIPv6 = false;
    useNetworkd = true;
    useHostResolvConf = lib.mkForce false;
    networkmanager = {
      enable = true;
      logLevel = "INFO";
      unmanaged = ["enp1s0f4u2u1"];
      wifi = {
        backend = "wpa_supplicant"; # wpa_supplicant
        scanRandMacAddress = true;
        macAddress = "random"; # permanent, stable, random
        powersave = true;
      };
    };
    wireless = {
      fallbackToWPA2 = false;
      scanOnLowSignal = true;
    };
    timeServers = lib.mkDefault ["0.europe.pool.ntp.org" "1.europe.pool.ntp.org" "2.europe.pool.ntp.org" "3.europe.pool.ntp.org"];
    nftables.enable = true;
    firewall = {
      enable = true;
      allowPing = true;
      checkReversePath = lib.mkDefault true;
      allowedTCPPorts = (
        if (config.services.openssh.enable == true)
        then [infra.port.ssh-mgmt]
        else []
      );
    };
  };

  #################
  #-=# SYSTEMD #=-#
  #################
  systemd = {
    enableEmergencyMode = lib.mkForce false;
    coredump.settings.Coredump = {
      Storage = "none";
      ProcessSizeMax = 0;
    };
    targets = {
      sleep.enable = true;
      suspend.enable = lib.mkForce false;
      hybrid-sleep.enable = lib.mkForce false;
      hibernate.enable = lib.mkForce false;
    };
    sleep.settings.Sleep = {
      AllowSuspend = "no";
      AllowHibernation = "no";
      AllowHybridSleep = "no";
      AllowSuspendThenHibernate = "no";
    };
  };

  #########################
  #-=# POWERMANAGEMENT #=-#
  #########################
  powerManagement = {
    enable = true;
    cpuFreqGovernor = "ondemand";
  };

  ##################
  #-=# SERVICES #=-#
  ##################
  services = {
    acpid.enable = lib.mkForce true;
    avahi.enable = lib.mkForce false;
    devmon.enable = lib.mkForce true;
    geoclue2.enable = lib.mkForce false;
    hardware.bolt.enable = true;
    udisks2.enable = lib.mkForce true;
    fwupd.enable = lib.mkForce false;
    smartd.enable = lib.mkDefault true;
    power-profiles-daemon.enable = true;
    logind.settings.Login.HandleHibernateKey = "ignore";
    libinput.enable = lib.mkForce true;
    resolved = {
      enable = true;
      settings.Resolve = {
        DNSSEC = false;
        LLMNR = false;
        MulticastDNS = false;
        Cache = "no-negative";
        RefuseRecordTypes = "AAAA";
        StaleRetentionSec = 600;
      };
    };
    journald.settings.Journal = {
      Audit = false;
      Storage = "volatile";
    };
    fstrim = {
      enable = true;
      interval = "weekly";
    };
    udev.extraRules = ''
      KERNEL=="ttyUSB*", SUBSYSTEM=="tty", GROUP="dialout", MODE="0660"
      KERNEL=="ttyACM*", SUBSYSTEM=="tty", GROUP="dialout", MODE="0660"
    '';
    openssh = {
      enable = lib.mkDefault false;
      settings = infra.sshd.settings;
      authorizedKeysInHomedir = false;
      allowSFTP = false;
      ports = [infra.port.ssh-mgmt];
      startWhenNeeded = true;
      generateHostKeys = true;
      hostKeys = lib.mkForce [
        {
          path = "/etc/ssh/ssh_host_ed25519_key";
          type = "ed25519";
        }
      ];
    };
  };
}
