let
  ################
  #-=# INFRA  #=-#
  ################
  infra = {
    site = {
      id = 50; # site/company id, range 1-256
      name = "home"; # site/company name
      displayName = "Home Lab - Paepcke";
      type = "private"; # private, business, validation, mobile
      domain = {
        tld = "corp";
        name = infra.site.name;
        extern = "paepcke.de";
      };
      networkrange = {
        oct1 = 10; # prefix
        oct2 = infra.site.id; # result => scope <intranet> 10.50.0.0/16
      };
      cloudName = {
        admin = "IT-ADMIN-HOMECLOUD";
        user = "HOMECLOUD PAEPCKE";
      };
    };
    locale = {
      tz = "Europe/Berlin";
      keymap = "us"; # de
      lang = "en"; # de
      uppercase = "EN"; # DE
      prefix = "en_EN";
      prefix2 = "en-EN";
      LC = {
        global = "C.UTF-8";
        regional = "de_DE.UTF-8";
        server = "C.UTF-8";
      };
    };
    nix = {
      version = "26.11";
      cache = {
        local = {
          url = infra.cache.url;
          key = infra.cache.key.pub;
        };
        internet = {
          url = "https://cache.nixos.org";
          key = "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=";
        };
        external = {
          url = "https://cache.dbt.corp";
          key = "cache:mL2YcFgIlzAMAsMzHXYXc3YjPJuI8+AFTtmjcr0Og+o=";
        };
        external1 = {
          url = "https://cache1.dbt.corp";
          key = "cache1:J1lI6NHgXPSPTzRhc1ahmIo/xA5ZOgYcZVhul2uAzPU=";
        };
        external2 = {
          url = "https://cache2.dbt.corp";
          key = "cache2:WaC36EGol4K7+6JGKxWzM0E0LJDRXM5CidhJQqYhlaw=";
        };
      };
    };
    email.domain = {
      intern = infra.domain.user;
      extern = infra.site.domain.extern;
    };
    me = {
      uid = 60100;
      name = "me";
      displayname = "admin account me";
      projects = "/nix/persist/projects";
    };
    backup = {
      uid = 50100;
      sshKey = "ssh-ed25519 ***locked***";
    };
    samba.uid = 50200;
    shellAliases = {
      "e" = "vim";
      "b" = "sudo btop";
      "d" = "sudo dmesg --follow";
      "l" = "ls -la";
      "n" = "cd /etc/nixos && ls -la";
      "h" = "htop --tree --highlight-changes";
      "cron.list" = "systemctl list-timers --all";
      "service.log.clean" = "sudo journalctl --vacuum-time=1d";
      "service.log.follow" = "sudo journalctl --follow -u $(systemctl list-units --type=service --all | fzf | sed 's/●/ /g' | cut --fields 3 --delimiter ' ')";
      "service.log.today" = "sudo journalctl --pager-end --since today -u $(systemctl list-units --type=service --all | fzf | sed 's/●/ /g' | cut --fields 3 --delimiter ' ')";
      "service.start" = "sudo systemctl start $(systemctl list-units --type=service --all | fzf | sed 's/●/ /g' | cut --fields 3 --delimiter ' ')";
      "service.stop" = "sudo systemctl stop $(systemctl list-units --type=service | fzf | sed 's/●/ /g' | cut --fields 3 --delimiter ' ')";
      "service.status" = "sudo systemctl status $(systemctl list-units --type=service | fzf | sed 's/●/ /g' | cut --fields 3 --delimiter ' ')";
      "service.restart" = "sudo systemctl restart $(systemctl list-units --type=service --all | fzf | sed 's/●/ /g' | cut --fields 3 --delimiter ' ')";
      "log.boot" = "sudo dmesg --follow --human --kernel --userspace";
      "log.system" = "sudo journalctl --follow --priority=7 --lines=2500";
      "time.status" = "timedatectl timesync-status";
      "info" = "fastfetch";
      "info.nvme.extern" = "sudo smartctl --all /dev/sda";
      "info.nvme.intern" = "sudo smartctl --all /dev/nvme0";
      "ocommit" = "go run paepcke.de/ocommit/cmd/ocommit@latest";
      "portal" = "sudo -v && xdg-open http://$(ip --oneline route get 1.1.1.1 | awk '{print $3}') && sudo systemctl restart systemd-resolved";
      "ll" = "eza --all --long --total-size --group-directories-first --header --git --git-repos --sort=filename";
      "la" = "eza --all --long --total-size --group-directories-first --header --git --git-repos --sort=size";
      "lg" = "eza --all --long --total-size --group-directories-first --header --git --git-repos --sort=filename --group";
      "lt" = "eza --all --long --total-size --group-directories-first --header --git --git-repos --sort=filename --tree";
      "lo" = "eza --all --long --total-size --group-directories-first --header --git --git-repos --sort=filename --octal-permissions";
      "li" = "eza --all --long --total-size --group-directories-first --header --git --git-repos --sort=inode --inode";
    };
    admin = {
      users = {
        groups.mp.gid = infra.admin.users.users.mp.uid;
        users = {
          mp = {
            description = "mp";
            group = "mp";
            uid = 60110;
            createHome = true;
            isNormalUser = true;
            extraGroups = ["users" "wheel"];
            hashedPassword = "$y$j9T$--fail--";
            openssh.authorizedKeys.keys = [
              "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIG50evljqeCBDwrkkB0FXf9A2BtCKYnDYHOnHZvpmRLNAAAABHNzaDo= me@ops"
              "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIAGsgOTEwxqUCKC49pwuQHXyhb+jjIBUzFdwRsjS9iMkAAAABHNzaDo= git@paepcke.de"
            ];
          };
        };
      };
      name = "admin";
      displayname = "admin";
      sshKeys = infra.admin.users.users.mp.openssh.authorizedKeys.keys;
      email = "it@${infra.email.domain.intern}";
    };
    backup = {
      one = "ops4.${infra.domain.admin}";
      two = "ops5.${infra.domain.admin}";
      email = "backup@${infra.email.domain.intern}";
      sshKeys = ["ssh-ed25519@openssh.com [...]="];
    };
    storage = {
      persist = "/nix/persist";
      cache = "${infra.storage.persist}/cache";
      state = "/var/lib";
    };
    systemd.hardening.go = {
      AmbientCapabilities = ["CAP_NET_BIND_SERVICE"];
      CapabilityBoundingSet = ["CAP_NET_BIND_SERVICE"];
      DynamicUser = true;
      LockPersonality = true;
      MemoryDenyWriteExecute = true;
      NoNewPrivileges = true;
      NonBlocking = true;
      PrivateDevices = true;
      ProtectClock = true;
      ProtectControlGroups = true;
      ProtectHome = true;
      ProtectHostname = true;
      ProtectKernelLogs = true;
      ProtectKernelModules = true;
      ProtectKernelTunables = true;
      ProtectSystem = "strict";
      Restart = "on-failure";
      RestrictAddressFamilies = ["AF_UNIX" "AF_INET" "AF_INET6"];
      RestrictNamespaces = true;
      RestrictRealtime = true;
      SystemCallArchitectures = "native";
      SystemCallFilter = ["@system-service" "@chown" "~@aio" "~@keyring" "~@memlock" "~@setuid" "~@timer"];
      KillMode = "process";
    };
    kernel = {
      fs = {
        base = ["ext4" "overlayfs" "tmpfs" "cp210x"];
        client = infra.kernel.fs.base ++ ["exfat" "vfat"];
        server = infra.kernel.fs.base ++ [];
      };
      params = {
        base = [
          "efi=disable_early_pci_dma"
          "iommu.passthrough=0"
          "iommu=force"
          "iommu.strict=1"
          "init_on_alloc=0"
          "kernel.dmesg_restrict=1"
          "kernel.kexec_load_disabled=1"
          "kernel.kptr_restrict=2"
          "kernel.sysrq=0"
          "kernel.unprivileged_bpf_disabled=1"
          "net.core.bpf_jit_harden=2"
          "random.trust_cpu=off"
          "randomize_kstack_offset=on"
          "page_alloc.shuffle=1"
          "vdso32=0"
          "vsyscall=none"
        ];
        client = infra.kernel.params.base ++ ["ipv6.disable=1"];
        server = infra.kernel.params.base ++ [];
      };

      modBlacklist = ''
        install algif_aead /bin/false"
        install esp4 /bin/false
        install esp6 /bin/false
        install ipx /bin/false
        install sctp /bin/false
        install sctp_diag /bin/false
        install rds /bin/false
        install rds_rdma /bin/false
        install rds_tcp /bin/false
        install rxrpc /bin/false
        install tipc /bin/false
        install tipc_diag /bin/false
        install x25 /bin/false
      '';
      # install usb_f_rndis /bin/false
      # install rndis_host /bin/false
      # "usb_f_rndis" "rndis_host"
      # "pn533" "pn533_usb" "nfc"
      blacklist = ["affs" "af_alg" "algif_hash" "algif_skcipher" "algif_rng" "algif_aead" "bcm43xx" "brcm80211" "befs" "bfs" "esp4" "esp6" "freevxfs" "hpfs" "jfs" "joydev" "ipx" "minix" "nilfs2" "omfs" "qnx4" "qnx6" "k10temp" "rxrpc" "sctp" "sctp_diag" "ssb" "tipc" "tipc_diag" "rds" "rds_rdma" "rds_tcp" "x25"];
      whitelist = {
        base = ["aesni_intel" "ahci" "ccm" "cmac" "dm_crypt" "dm_mod" "nvme" "thunderbolt" "overlay" "sd_mod" "uas" "usbhid" "usb_storage" "xhci_pci"];
        # client = infra.kernel.whitelist.base ++ ["cifs" "exfat" "uas" "usb_storage" "usbhid" "vfat" "i2c-dev" "ddcci-backlight"];
        client = infra.kernel.whitelist.base ++ ["cifs" "exfat" "uas" "usb_storage" "usbhid" "vfat"];
        server = infra.kernel.whitelist.base ++ ["bridge" "loop" "macvlan"];
      };
      sysctl = {
        base = {
          "abi.vsyscall32" = 0;
          "net.core.rmem_max" = 16777216;
          "net.core.wmem_max" = 16777216;
          "net.core.default_qdisc" = "fq";
          "net.ipv4.conf.all.accept_redirects" = 0;
          "net.ipv4.conf.all.secure_redirects" = 0;
          "net.ipv4.conf.all.rp_filter" = 1;
          "net.ipv4.conf.all.accept_source_route" = 0;
          "net.ipv4.conf.all.send_redirects" = 0;
          "net.ipv4.conf.default.send_redirects" = 0;
          "net.ipv4.conf.default.accept_redirects" = 0;
          "net.ipv4.conf.default.secure_redirects" = 0;
          "net.ipv4.conf.default.rp_filter" = 1;
          "net.ipv4.icmp_echo_ignore_broadcasts" = 1;
          "net.ipv4.icmp_ignore_bogus_error_responses" = 1;
          "net.ipv4.ip_forward" = 0;
          "net.ipv4.tcp_congestion_control" = "bbr";
          "net.ipv4.tcp_fastopen" = 3;
          "net.ipv4.tcp_rfc1337" = 1;
          "net.ipv4.tcp_syncookies" = 1;
          "net.ipv4.tcp_rmem" = 16777216;
          "net.ipv4.tcp_wmem" = 16777216;
          "net.ipv6.conf.all.disable_ipv6" = 1;
          "net.ipv6.conf.all.accept_source_route" = 0;
          "net.ipv6.conf.all.accept_redirects" = 0;
          "net.ipv6.conf.default.disable_ipv6" = 1;
          "net.ipv6.conf.default.accept_redirects" = 0;
          "kernel.ftrace_enabled" = 0;
          "kernel.kptr_restrict" = 2;
          "kernel.perf_event_paranoid" = "3";
          "kernel.perf_cpu_time_max_percent" = "1";
          "kernel.perf_event_max_sample_rate" = "1";
          "kernel.unprivileged_bpf_disabled" = "1";
          "vm.dirty_writeback_interval" = 1000;
          "vm.unprivileged_userfaultfd" = 0;
          "vm.overcommit_memory" = 1;
        };
        server =
          infra.kernel.sysctl.base
          // {
            "net.ipv4.ip_forward" = 1;
            "net.core.bpf_jit_enable" = 0;
            "kernel.user_ptrace" = 0;
            "kernel.user_ptrace_self" = 0;
            "kernel.yama.ptrace_scope" = 3;
          };
        client =
          infra.kernel.sysctl.base
          // {
            "vm.swappiness" = 100;
            "vm.page-cluster" = 0;
          };
      };
    };
    wg.ts.create = "2026-05-14T00:00:00+00:00";
    sources = {
      prefix = infra.sources.mirror;
      github = "github:";
      git-mirror = "git+${infra.git-mirror.url}/";
      local = "git+file://${infra.git-mirror.storage}/";
      repos = {
        agenix.url = "${infra.sources.prefix}ryan/agenix.git?ref=main";
        disko.url = "${infra.sources.prefix}nix-community/disko.git?ref=master";
        nixpkgs.url = "${infra.sources.prefix}nixos/nixpkgs.git?ref=nixos-unstable";
        home-manager.url = "${infra.sources.prefix}nix-community/home-manager.git?ref=master";
        home-manager.inputs.nixpkgs.follows = "nixpkgs";
      };
    };
    true = "true";
    false = "false";
    none = "none";
    one = "1";
    log = {
      trace = "trace";
      debug = "debug";
      info = "info";
      warn = "warn";
    };
    localhost = {
      name = "localhost";
      ip = "127.0.0.1";
      cidr = "127.0.0.1/32";
      port = {
        offset = 7000;
        offset2 = 8000;
        metric = 9000;
      };
    };
    container.interface = "br0";
    id = {
      admin = 0;
      bridge = 70;
      container = 80;
      user = 6;
      remote = 66;
      virtual = 99;
    };
    vlan = {
      admin = infra.id.admin;
      bridge = infra.id.bridge;
      container = infra.id.container;
      user = infra.id.user;
      remote = infra.id.remote;
      virtual = infra.id.virtual;
    };
    net = {
      prefix = "${toString infra.site.networkrange.oct1}.${toString infra.site.networkrange.oct2}";
      admin = "${infra.net.prefix}.${toString infra.id.admin}";
      bridge = "${infra.net.prefix}.${toString infra.id.bridge}";
      container = "${infra.net.prefix}.${toString infra.id.container}";
      user = "${infra.net.prefix}.${toString infra.id.user}";
      remote = "${infra.net.prefix}.${toString infra.id.remote}";
      virtual = "${infra.net.prefix}.${toString infra.id.virtual}";
    };
    cidr = {
      netmask = 23;
      admin = "${infra.net.admin}.0/${toString infra.cidr.netmask}"; # 10.50.0.0/23
      bridge = "${infra.net.bridge}.0/${toString infra.cidr.netmask}"; # 10.50.70.0/23
      container = "${infra.net.container}.0/${toString infra.cidr.netmask}"; # 10.50.80.0/23
      user = "${infra.net.user}.0/${toString infra.cidr.netmask}"; # 10.50.6.0/23
      remote = "${infra.net.remote}.0/${toString infra.cidr.netmask}"; # 10.50.66.0/23
      clients = "${infra.cidr.user} ${infra.cidr.remote}";
      all = "${infra.cidr.admin} ${infra.cidr.container} ${infra.cidr.user} ${infra.cidr.remote} ${infra.cidr.podman} ${infra.localhost.cidr}";
      allArray = [infra.cidr.admin infra.cidr.container infra.cidr.user infra.cidr.remote infra.cidr.podman infra.localhost.cidr];
      clientsArray = [infra.cidr.user infra.cidr.remote infra.localhost.cidr];
      podman = "10.88.0.0/16";
    };
    domain = {
      tld = infra.site.domain.tld;
      domain = "${infra.domain.tld}"; # corp
      user = "${infra.site.name}.${infra.domain.tld}"; # home.corp
      admin = "${infra.zonename.admin}.${infra.domain.user}"; # admin.home.corp
      bridge = "${infra.zonename.bridge}.${infra.domain.user}"; # container.home.corp
      container = "${infra.zonename.container}.${infra.domain.user}"; # container.home.corp
      remote = "${infra.zonename.remote}.${infra.domain.user}"; # remote.home.corp
      virtual = "${infra.zonename.virtual}.${infra.domain.user}"; # virtual.home.corp
    };
    zonename = {
      admin = "admin";
      bridge = "bridge";
      container = "container";
      user = "user";
      remote = "remote";
      virtual = "virtual";
    };
    namespace = {
      prefix = "";
      admin = "0${infra.namespace.prefix}${toString infra.id.admin}-${infra.zonename.admin}";
      bridge = "${infra.namespace.prefix}${toString infra.id.bridge}-${infra.zonename.bridge}";
      container = "${infra.namespace.prefix}${toString infra.id.container}-${infra.zonename.container}";
      user = "0${infra.namespace.prefix}${toString infra.id.user}-${infra.zonename.user}";
      remote = "${infra.namespace.prefix}${toString infra.id.remote}-remote";
    };
    port = {
      dhcp = 67;
      dns = 53;
      cockpit = 6443;
      https = 443;
      smtp = 25;
      ntp = 123;
      ssh = 6622;
      ssh-mgmt = 6623;
      http = 80;
      imap = 143;
      jmap = 143;
      syslog = 514;
      ldap = 3890;
      smb = {
        quic = 443;
        tcp = 445;
      };
      proxy = 3128;
      rdp = 3389;
      vnc = 5900;
      webapps = [infra.port.http infra.port.https];
    };
    proxies = {
      http = [];
      https = [];
    };
    caldav = {
      name = "caldav";
      fqdn = "${infra.caldav.name}.${infra.domain.user}";
    };
    container.bridge = {
      ip = "${infra.net.container}.1";
      netdev = "br0";
    };
    opn = {
      standby = ["01"];
      infra = ["02" "03"];
      firewall = ["11" "12" "13"];
      adminport = {
        https = "8443";
        ssh = "6622";
      };
      logo = "${infra.res.url}/icon/png/borg.png";
    };
    modem = {
      tag = "internet terminator modem web gui";
      logo = "${infra.res.url}/icon/png/avm-fritzbox.png";
      m01 = {
        name = "modem11.${infra.domain.admin}";
        url = "https://${infra.modem.m01.name}/";
        logo = infra.modem.logo;
        tag = "[Glasfaser] [TELEKOM DEUTSCHLAND LAN]";
      };
      m02 = {
        name = "modem12.${infra.domain.admin}";
        url = "https://${infra.modem.m02.name}/";
        logo = infra.modem.logo;
        tag = "[Glasfaser] [TELEKOM CORP LINK]";
      };
      m03 = {
        name = "modem13.${infra.domain.admin}";
        url = "https://${infra.modem.m03.name}/";
        logo = infra.modem.logo;
        tag = "[Glasfaser] [VODAFONE]";
      };
      m04 = {
        name = "modem14.${infra.domain.admin}";
        url = "https://${infra.modem.m04.name}/";
        logo = infra.modem.logo;
        tag = "[DSL] [O2]";
      };
    };
    proxy = {
      one.uri = "${infra.net.user}.11:${toString infra.port.proxy}";
      two.uri = "${infra.net.user}.12:${toString infra.port.proxy}";
      three.uri = "${infra.net.user}.13:${toString infra.port.proxy}";
    };
    print = {
      app = "cups";
      url = "http://localhost:631/";
      logo = "${infra.res.url}/icon/png/printer.png";
    };
    go.cache = "${infra.storage.cache}/go";
    git.client.conf = {
      commit.gpgsign = false;
      init.defaultBranch = "main";
      safe.directory = "*";
      gpg.format = "ssh";
      http = {
        sslVerify = true;
        sslVersion = "tlsv1.3";
        postBuffer = 1048576000;
      };
      protocol = {
        file.allow = "always";
        git.allow = "never";
        ssh.allow = "always";
        http.allow = "never";
        https.allow = "always";
      };
      signing = {
        format = "ssh";
        signByDefault = false;
        key = "~/.ssh/id_ed25519_sk";
      };
    };
    ssh = {
      knownHosts = {
        github = {
          extraHostNames = ["github.com" "api.github.com" "git.github.com"];
          publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl";
        };
        gitlab = {
          extraHostNames = ["gitlab.com" "api.gitlab.com" "git.gitlab.com"];
          publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAfuCHKVTjquxvt6CM6tdG4SLp1Btn/nOeHHE5UOzRdf";
        };
        codeberg = {
          extraHostNames = ["codeberg.org" "api.codeberg.org" "git.codeberg.org"];
          publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIVIC02vnjFyL+I4RHfvIGNtOgJMe769VTF1VR4EB3ZB";
        };
        sourcehut = {
          extraHostNames = ["sr.ht" "api.sr.ht" "git.sr.ht"];
          publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMZvRd4EtM7R+IHVMWmDkVU3VLQTSwQDSAvW0t2Tkj60";
        };
      };
    };
    sshd.settings = {
      AddressFamily = "inet";
      AllowAgentForwarding = false;
      AllowGroups = null;
      AllowUsers = ["me" "backup" "mp"];
      AuthenticationMethods = "publickey";
      AuthorizedPrincipalsFile = "none";
      ChallengeResponseAuthentication = "no";
      ClientAliveInterval = "30";
      ClientAliveCountMax = "3";
      PerSourceMaxStartups = "12";
      PerSourceNetBlockSize = "32:128";
      Compression = "no";
      GatewayPorts = "no";
      HostKey = "/etc/ssh/ssh_host_ed25519_key";
      KbdInteractiveAuthentication = false;
      Ciphers = ["chacha20-poly1305@openssh.com"];
      KexAlgorithms = ["curve25519-sha256" "curve25519-sha256@libssh.org"];
      LogLevel = "INFO"; # INFO, VERBOSE, DEBUG
      LoginGraceTime = "2m";
      Macs = null; #
      MaxStartups = "10:30:100";
      PasswordAuthentication = false;
      PermitRootLogin = "no";
      PrintMotd = false;
      PubkeyAuthOptions = "touch-required";
      PubkeyAuthentication = "yes";
      RekeyLimit = "512M, 1h";
      StrictModes = true;
      UseDns = false;
      # UsePAM = false;
      X11Forwarding = false;
    };
    go.env = {
      CGO_ENABLED = "0";
      GOAMD64 = "v3";
      GOARCH = "amd64";
      GOFIPS140 = "off";
      GOHOSTARCH = "amd64";
      GOCACHE = "/nix/persist/cache/go/cache";
      GOMODCACHE = "/nix/persist/cache/go/mod-cache";
      GOHOSTOS = "linux";
      GOEXPERIMENT = "simd";
      GOOS = "linux";
      GOPROXY = "https://goproxy.dbt.corp,https://proxy.golang.org"; # direct
      GOSUMDB = "sum.golang.org+033de0ae+Ac4zctda0e5eza+HJyk9SxEdh+s3Ux18htTTAD8OuAn8";
      GOTELEMETRY = "off";
      GOTELEMETRYDIR = "/dev/null";
      GOTOOLCHAIN = "auto";
    };
    thunderbird = {
      settings = infra.firefox.settings;
      policy = {
        # Certificates.Install."mailCA.der" = "/etc/mailCA.pem";
        DisableTelemetry = true;
        HardwareAcceleration = false;
        NetworkPrediction = false;
        RequestedLocales = "de";
        Preferences = infra.firefox.settings;
        DNSOverHTTPS = {
          Enabled = false;
          Locked = true;
        };
        ExtensionSettings = {
          "*".installation_mode = "blocked";
          "uBlock0@raymondhill.net" = {
            installation_mode = "force_installed";
            install_url = "https://addons.thunderbird.net/thunderbird/downloads/latest/ublock-origin/latest.xpi";
          };
        };
        Proxy = {
          Mode = "none"; # XXX "none" | "system" | "manual" | "autoDetect" | "autoConfig"
          AutoConfigURL = infra.wpad.url;
        };
        SearchEngines = {
          Default = "${infra.search.label}";
          Add = [
            {
              Name = "${infra.search.label}";
              Alias = "ds";
              Description = "Internal-Search-Engine";
              Method = "GET";
              URLTemplate = infra.search.urls.search;
              SuggestURLTemplate = infra.search.urls.suggest;
              IconURL = infra.search.logo;
            }
          ];
        };
      };
    };
    firefox = {
      policy = {
        BackgroundAppUpdate = false;
        CaptivePortal = false;
        DisableAccounts = true;
        DisableBuiltinPDFViewer = false;
        DisableTelemetry = true;
        DisableDeveloperTools = false;
        DisableEncryptedClientHello = false;
        DisableFeedbackCommands = true;
        DisableFirefoxAccounts = true;
        DisableFirefoxScreenshots = true;
        DisableFirefoxStudies = true;
        DisableForgetButton = false;
        DisableFormHistory = false;
        DisableMasterPasswordCreation = false;
        DisablePasswordReveal = false;
        DisablePocket = true;
        DisablePrivateBrowsing = false;
        DisableProfileImport = true;
        DisableProfileRefresh = true;
        DisableSafeMode = false;
        DisableSecurityBypass.InvalidCertificate = false;
        DisplayBookmarksToolbar = "always";
        DNSOverHTTPS.Enabled = false;
        DontCheckDefaultBrowser = true;
        GoToIntranetSiteForSingleWordEntryInAddressBar = false;
        Homepage = {
          URL = infra.portal.url;
          Locked = true;
          StartPage = "Start";
        };
        NetworkPrediction = false;
        NewTabPage = false;
        OfferToSaveLogins = false;
        OfferToSaveLoginsDefault = false;
        OverrideFirstRunPage = "";
        OverridePostUpdatePage = "";
        PasswordManagerEnabled = false;
        PostQuantumKeyAgreementEnabled = true;
        ShowHomeButton = true;
        SkipTermsOfUse = true;
        SSLVersionMax = "tls1.3";
        SSLVersionMin = "tls1.2";
        StartDownloadsInTempDirectory = true;
        TranslateEnabled = false;
        Permissions.Autoplay.BlockNewRequests = true;
        ExtensionSettings = {
          "*".installation_mode = "blocked";
          "uBlock0@raymondhill.net" = {
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
            adminSettings = {
              userSettings = {
                uiTheme = "dark";
                uiAccentCustom = true;
                uiAccentCustom0 = "#8300ff";
                cloudStorageEnabled = false;
              };
            };
          };
        };
        PrintingEnabled = true;
        Proxy = {
          Mode = "none"; # XXX "none" | "system" | "manual" | "autoDetect" | "autoConfig"
          AutoConfigURL = infra.wpad.url;
        };
        SearchEngines = {
          Default = "${infra.search.label}";
          Add = [
            {
              Name = "${infra.search.label}";
              Alias = "ds";
              Description = "Internal-Search-Engine";
              Method = "GET";
              URLTemplate = infra.search.urls.search;
              SuggestURLTemplate = infra.search.urls.suggest;
              IconURL = infra.search.logo;
            }
          ];
        };
        SanitizeOnShutdown = {
          Cache = true;
          Cookies = false;
          Downloads = true;
          FormData = true;
          History = true;
          Sessions = false;
          SiteSettings = false;
          OfflineApps = false;
        };
      };
      settings = {
        "browser.ai.control.default" = "blocked";
        "browser.ai.control.linkPreviewKeyPoints" = "blocked";
        "browser.ai.control.pdfjsAltText" = "blocked";
        "browser.ai.control.sidebarChatbot" = "blocked";
        "browser.ai.control.smartTabGroups" = "blocked";
        "browser.ai.control.smartWindow" = "blocked";
        "browser.aboutConfig.showWarning" = false;
        "browser.cache.disk.enable" = false;
        "browser.cache.disk_cache_ssl" = false;
        "browser.compactmode.show" = true;
        "browser.fullscreen.autohide" = false;
        "browser.ml.chat.enabled" = false;
        "browser.ml.chat.menu" = false;
        "browser.ml.chat.shortcuts" = false;
        "browser.ml.chat.sidebar" = false;
        "browser.ml.enabled" = false;
        "browser.ml.linkPreview.enable" = false;
        "browser.ml.modelHubRootUrl" = "";
        "browser.newtabpage.activity-stream.feeds.telemetry" = false;
        "browser.newtabpage.activity-stream.telemetry" = false;
        "browser.ping-centre.telemetry" = false;
        "browser.policies.runOncePerModification.setDefaultSearchEngine" = "${infra.search.label}";
        "browser.safebrowsing.downloads.enabled" = false;
        "browser.safebrowsing.enabled" = false;
        "browser.safebrowsing.malware.enabled" = false;
        "browser.search.region" = infra.locale.lang;
        "browser.search.update" = false;
        "browser.sessionstore.privacy_level" = 2;
        "browser.sessionstore.restore_on_demand" = false;
        "browser.sessionstore.resume_from_crash" = false;
        "browser.sessionstore.resuming_after_os_restart" = false;
        "browser.startup.homepage" = "${infra.portal.url}";
        "browser.tabs.groups.smart.enabled" = false;
        "browser.urlbar.quicksuggest.enabled" = false;
        "browser.urlbar.shortcuts.bookmarks" = true;
        "browser.urlbar.shortcuts.history" = true;
        "browser.urlbar.shortcuts.tabs" = true;
        "browser.urlbar.speculativeConnect.enabled" = false;
        "browser.urlbar.suggest.addons" = false;
        "browser.urlbar.suggest.bookmark" = true;
        "browser.urlbar.suggest.calculator" = true;
        "browser.urlbar.suggest.clipboard" = true;
        "browser.urlbar.suggest.engines" = true;
        "browser.urlbar.suggest.history" = true;
        "browser.urlbar.suggest.openpage" = false;
        "browser.urlbar.suggest.pocket" = false;
        "browser.urlbar.suggest.quickaction" = false;
        "browser.urlbar.suggest.recentsearches" = false;
        "browser.urlbar.suggest.remotetab" = false;
        "browser.urlbar.suggest.topsites" = false;
        "browser.urlbar.suggest.trending" = false;
        "browser.urlbar.suggest.weather" = false;
        "browser.urlbar.suggest.yelp" = false;
        "browser.urlbar.trimHttps" = false;
        "browser.urlbar.trimURLs" = false;
        "browser.urlbar.unifiedSearchButton.always" = true;
        "browser.urlbar.unitConversion.enabled" = true;
        "cookiebanners.service.mode" = 2;
        "cookiebanners.service.mode.privateBrowsing" = 2;
        "datareporting.dau.cachedUsageProfileGroupID" = "";
        "datareporting.healthreport.service.enabled" = false;
        "datareporting.healthreport.uploadEnabled" = false;
        "datareporting.policy.dataSubmissionEnabled" = false;
        "datareporting.sessions.current.clean" = true;
        "devtools.onboarding.telemetry.logged" = false;
        "distribution.searchplugins.defaultLocale" = infra.locale.lang;
        "dom.push.connection.enabled" = false;
        "dom.push.enabled" = false;
        "dom.push.indicate_aesgcm_support.enabled" = true;
        "dom.push.serverURL" = "";
        "general.autoScroll" = true;
        "general.useragent.compatMode.firefox" = true;
        "geo.enabled" = false;
        "geo.provider.geoclue.always_high_accuracy" = false;
        "geo.provider.network.url" = "";
        "geo.provider.use_corelocation" = false;
        "geo.provider.use_geoclue" = false;
        "geo.provider.use_gpsd" = false;
        "gfx.canvas.accelerated" = false;
        "intl.locale.requested" = infra.locale.lang;
        "network.connectivity-service.DNS_HTTPS.domain" = "";
        "network.connectivity-service.DNSv4.domain" = "";
        "network.connectivity-service.DNSv6.domain" = "";
        "network.connectivity-service.IPv4.url" = "";
        "network.connectivity-service.IPv6.url" = "";
        "network.connectivity-service.enabled" = false;
        "network.dns.disableIPv6" = true;
        "network.dns.echconfig.enabled" = true;
        "network.dns.http3.echconfig.enabled" = true;
        "network.dns.preferIPv6" = false;
        "network.dns.prefetch_via_proxy" = true;
        "network.proxy.type" = 0;
        "network.trr.mode" = 0;
        "network.wifi.scanning_period" = 0;
        "privacy.clearOnShutdown.cookies" = false;
        "privacy.clearOnShutdown.history" = false;
        "privacy.firstparty.isolate" = true;
        "privacy.privacy.resistFingerprinting.exemptedDomains" = "*.${infra.domain.tld}";
        "privacy.resistFingerprinting" = false;
        "privacy.trackingprotection.emailtracking.enabled" = true;
        "privacy.trackingprotection.socialtracking.enabled" = true;
        "security.tls.ech.grease_http3" = true;
        "security.tls.enable_0rtt_data" = false;
        "security.tls.enable_certificate_compression_abridged" = false;
        "security.tls.enable_certificate_compression_brotli" = false;
        "security.tls.enable_certificate_compression_zlib" = false;
        "security.tls.enable_certificate_compression_zstd" = false;
        "security.tls.enable_delegated_credentials" = false;
        "security.tls.enable_kyber" = true;
        "security.tls.enable_post_handshake_auth" = false;
        "security.tls.grease_http3_enable" = true;
        "security.tls.hello_downgrade_check" = true;
        "security.tls.version.enable-deprecated" = false;
        "security.tls.version.fallback-limit" = 4;
        "security.tls.version.max" = 4; # 1.3
        "security.tls.version.min" = 3; # 1.2
        "toolkit.telemetry.archive.enabled" = false;
        "toolkit.telemetry.bhrPing.enabled" = false;
        "toolkit.telemetry.enabled" = false;
        "toolkit.telemetry.firstShutdownPing.enabled" = false;
        "toolkit.telemetry.hybridContent.enabled" = false;
        "toolkit.telemetry.newProfilePing.enabled" = false;
        "toolkit.telemetry.prompted" = "2";
        "toolkit.telemetry.rejected" = true;
        "toolkit.telemetry.reportingpolicy.firstRun" = false;
        "toolkit.telemetry.server" = "";
        "toolkit.telemetry.shutdownPingSender.enabled" = false;
        "toolkit.telemetry.unified" = false;
        "toolkit.telemetry.unifiedIsOptIn" = false;
        "toolkit.telemetry.updatePing.enabled" = false;
        "webgl.forbid-hardware" = true;
      };
    };
    smb.global = {
      # QUIC: https://learn.microsoft.com/en-us/windows-server/storage/file-server/smb-over-quic?tabs=windows-admin-center%2Cpowershell2%2Cwindows-admin-center1
      # "additional dns hostnames" = infra.smbgate.alias; FQDN alias
      # "client use kerberos = "required"; ADS integrated only
      # "kerberos encryption types" = "strong"; ADS integrated only
      # "interfaces" = "${infra.smbgate.lock.interface} ${infra.cidr.user}";
      # "hosts allow" = infra.cidr.user;
      "bind interfaces only" = "yes";
      "case sensitive" = "yes";
      "disable spools" = "yes";
      "deadtime" = "5";
      "guest account" = "nobody";
      "hostname lookups" = "no";
      "hosts deny" = "0.0.0.0/0";
      "invalid users" = ["me" "root"];
      "load printers" = "no";
      "passwd program" = "/run/wrappers/bin/passwd %u";
      "printing" = "bsd";
      "printcap name" = "/dev/null";
      "server role" = "STANDALONE";
      "security" = "user";
      "smb3 directory leases" = "auto";
      "smb3 unix extensions" = "yes";
      "map to guest" = "bad user";
      "unicode" = "yes";
      "unix charset" = "UTF-8";
      "unix password sync" = "no";
      "use sendfile" = "yes";
      "workgroup" = "WORKGROUP";
      # SERVER HARDENING
      "server signing" = "mandatory";
      "server string" = "SMB Security GateWay %h : %v";
      "server smb encrypt" = "required";
      "server smb transports" = "tcp"; # target: quic
      "server smb3 encryption algorithms" = "AES-128-GCM, AES-256-GCM";
      "server smb3 signing algorithms" = "AES-128-GMAC";
      "server max protocol" = "SMB3_11";
      "server min protocol" = "SMB3_11";
      # CLIENT HARDENING
      "client ipc signing" = "required";
      "client protection" = "encrypt";
      "client smb encrypt" = "required";
      "client smb transports" = "tcp"; # target: quic
      "client smb3 encryption algorithms" = "AES-128-GCM, AES-256-GCM";
      "client smb3 signing algorithms" = "AES-128-GMAC";
      "client max protocol" = "SMB3_11";
      "client min protocol" = "SMB3_11";
      # QUIC TLS
      "tls enabled" = "no";
      "tls cafile" = "tls/ca.pem";
    };
    smbgate = {
      id = 24;
      name = "smbgate";
      hostname = infra.smbgate.name;
      domain = infra.domain.user;
      fqdn = "${infra.smbgate.hostname}.${infra.smbgate.domain}";
      ip = "${infra.net.user}.${toString infra.smbgate.id}";
      localbind.port.http = infra.localhost.port.offset + infra.smbgate.id;
      lock.interface = "user-vlan@br0";
      url = "https://${infra.smbgate.fqdn}";
      logo = "${infra.res.url}/icon/png/samba-server.png";
      # XXX samba users need statefull init - do additional: sudo sh ; smbpasswd -a <user>
      users = {
        "it" = {
          initialHashedPassword = null;
          openssh.authorizedKeys.keys = ["ssh-ed25519 AAA-#locked#-"];
          description = "samba user for it share";
          group = "it";
          createHome = false;
          extraGroups = ["users"];
          isNormalUser = true;
        };
        "ti" = {
          initialHashedPassword = null;
          openssh.authorizedKeys.keys = ["ssh-ed25519 AAA-#locked#-"];
          description = "samba user for ti share";
          group = "ti";
          createHome = false;
          extraGroups = ["users"];
          isNormalUser = true;
        };
      };
      groups = {
        "it".members = ["it"];
        "ti".members = ["it"];
      };
      shares = {
        "it" = {
          "browseable" = "no";
          "comment" = "IT DataExchange";
          "path" = "/nix/persist/mnt/it";
          "writable" = "yes";
          "read only" = "no";
          "guest ok" = "no";
          "create mask" = "0644";
          "directory mask" = "0755";
          "force user" = "it";
          "force group" = "it";
          "valid users" = "it";
        };
        "ti" = {
          "browseable" = "no";
          "comment" = "TI DataExchange";
          "path" = "/nix/persist/mnt/ti";
          "writable" = "yes";
          "read only" = "no";
          "guest ok" = "no";
          "create mask" = "0644";
          "directory mask" = "0755";
          "force user" = "ti";
          "force group" = "i";
          "valid users" = "ti";
        };
      };
      mountpoints = [
        "d /nix/persist/mnt/it 0770 it it - -"
        "d /nix/persist/mnt/ti 0770 ti ti - -"
      ];
    };
    smtp = {
      id = 25;
      hostname = "smtp";
      domain = infra.smtp.user.domain;
      ip = infra.smtp.user.ip;
      fqdn = infra.smtp.user.fqdn;
      uri = infra.smtp.user.uri;
      admin = {
        domain = infra.domain.admin;
        namespace = infra.namespace.admin;
        fqdn = "${infra.smtp.hostname}.${infra.smtp.admin.domain}";
        ip = "${infra.net.admin}.${toString infra.smtp.id}";
        uri = "smtp://${infra.smtp.admin.fqdn}:${toString infra.port.smtp}";
        access.cidr = infra.cidr.admin;
      };
      user = {
        domain = infra.domain.user;
        namespace = infra.namespace.user;
        fqdn = "${infra.smtp.hostname}.${infra.smtp.domain}";
        ip = "${infra.net.user}.${toString infra.smtp.id}";
        uri = "smtp://${infra.smtp.user.fqdn}:${toString infra.port.smtp}";
        access.cidr = infra.cidr.user;
      };
      external = {
        domain = infra.site.domain.extern;
        fqdn = "${infra.smtp.hostname}.${infra.smtp.external.domain}";
        ip = "192.168.21.125"; #
        uri = "smtp://${infra.smtp.external.ip}:${toString infra.port.smtp}";
        uriTcp = "tcp://${infra.smtp.external.ip}:${toString infra.port.smtp}";
        access.cidr = infra.cidr.user;
      };
    };
    # auto configure imap, jmap, smtp, thunderbird
    # https://www.ietf.org/archive/id/draft-ietf-mailmaint-autoconfig-00.html#name-formal-definition
    autoconfig = {
      id = 26;
      hostname = "autoconfig";
      localbind.port.http = infra.localhost.port.offset + infra.autoconfig.id;
      admin = {
        domain = infra.domain.admin;
        fqdn = "${infra.autoconfig.hostname}.${infra.autoconfig.admin.domain}";
        ip = "${infra.net.admin}.${toString infra.autoconfig.id}";
        auth = {
          authentication = "password-cleartext"; # password-cleartext; none; other see doc
          id = "%EMAILADDRESS%"; #   %EMAILADDRESS% ;  %EMAILLOCALPART%
          socketType = "plain"; # SSL ; STARTTLS ; plain
        };
      };
      user = {
        domain = infra.domain.user;
        fqdn = "${infra.autoconfig.hostname}.${infra.autoconfig.user.domain}";
        ip = "${infra.net.user}.${toString infra.autoconfig.id}";
        auth = {
          authentication = "password-cleartext";
          id = "%EMAILADDRESS%";
          socketType = "plain";
        };
      };
      external = {
        domain = infra.email.domain.extern;
        fqdn = "${infra.autoconfig.hostname}.${infra.autoconfig.external.domain}";
        ip = "${infra.net.user}.${toString infra.autoconfig.id}";
        auth = {
          authentication = "password-cleartext";
          id = "%EMAILADDRESS%";
          socketType = "plain";
        };
      };
    };
    webmail = {
      id = 27;
      hostname = "webmail";
      domain = infra.domain.user;
      fqdn = "${infra.webmail.hostname}.${infra.webmail.domain}";
      ip = "${infra.net.user}.${toString infra.webmail.id}";
      localbind.port.http = infra.localhost.port.offset + infra.webmail.id;
    };
    winstart = {
      id = 28;
      name = "winstart";
      hostname = infra.winstart.name;
      domain = infra.domain.user;
      fqdn = "${infra.winstart.hostname}.${infra.winstart.domain}";
      ip = "${infra.net.user}.${toString infra.winstart.id}";
      url = "https://${infra.winstart.fqdn}";
      logo = "${infra.res.url}/icon/png/microsoft-windows.png";
    };
    winupdate = {
      id = 29;
      name = "winupdate";
      hostname = infra.winupdate.name;
      domain = infra.domain.user;
      fqdn = "${infra.winupdate.hostname}.${infra.winupdate.domain}";
      ip = "${infra.net.user}.${toString infra.winupdate.id}";
      url = "https://${infra.winupdate.fqdn}";
      logo = "${infra.res.url}/icon/png/microsoft-windows.png";
    };
    git = {
      id = 30;
      app = "forgejo";
      name = "git";
      hostname = infra.git.name;
      domain = infra.domain.user;
      fqdn = "${infra.git.hostname}.${infra.git.domain}";
      ip = "${infra.net.user}.${toString infra.git.id}";
      localbind.port.http = infra.localhost.port.offset + infra.git.id;
      url = "https://${infra.git.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.git.app}.png";
    };
    git-mirror = {
      id = 31;
      app = "cgit";
      name = "git-mirror";
      hostname = infra.git-mirror.name;
      domain = infra.domain.user;
      fqdn = "${infra.git-mirror.hostname}.${infra.git-mirror.domain}";
      ip = "${infra.net.user}.${toString infra.git.id}";
      localbind.port.http = infra.localhost.port.offset + infra.git-mirror.id;
      storage = "${infra.storage.cache}/${infra.git-mirror.name}";
      repos = [
        "nixos/nixpkgs#https://github.com/nixos/nixpkgs"
        "nix-community/home-manager#https://github.com/nix-community/home-manager"
        "nix-community/disko#https://github.com/nix-community/disko"
        "ryantm/agenix#https://github.com/ryantm/agenix"
        "paepckehh/nixos#https://github.com/paepckehh/nixos"
      ];
      url = "https://${infra.git-mirror.fqdn}";
      logo = "${infra.res.url}/icon/png/git.png";
    };
    # git mirror 1/2/3 31; 32; 33;
    zdash = {
      id = 34;
      app = "zdash";
      name = "zdash";
      localbind.port.http = infra.localhost.port.offset + infra.zdash.id;
    };
    go-mod-proxy01 = {
      id = 40;
      name = "go-mod-proxy01";
      hostname = infra.go-mod-proxy01.name;
      domain = infra.domain.user;
      fqdn = "${infra.go-mod-proxy01.hostname}.${infra.go-mod-proxy01.domain}";
      ip = "${infra.net.user}.${toString infra.go-mod-proxy01.id}";
      url = "https://${infra.go-mod-proxy01.fqdn}";
      logo = "${infra.res.url}/icon/png/golang.png";
    };
    go-mod-proxy02 = {
      id = 41;
      name = "go-mod-proxy02";
      hostname = infra.go-mod-proxy02.name;
      domain = infra.domain.user;
      fqdn = "${infra.go-mod-proxy02.hostname}.${infra.go-mod-proxy02.domain}";
      ip = "${infra.net.user}.${toString infra.go-mod-proxy02.id}";
      url = "https://${infra.go-mod-proxy02.fqdn}";
      logo = "${infra.res.url}/icon/png/golang.png";
    };
    dns = {
      id = 53;
      name = "dns";
      resolver = {
        local = "127.0.0.${toString infra.port.dns}";
        admin = {
          primary = "${infra.net.admin}.${toString infra.dns.id}";
          secondary = "${infra.net.admin}.${toString infra.dns.id}";
        };
        user = {
          primary = "${infra.net.user}.${toString infra.dns.id}";
          secondary = "${infra.net.user}.${toString infra.dns.id}";
        };
      };
      hostname = infra.dns.name;
      domain = infra.domain.user;
      fqdn = "${infra.dns.hostname}.${infra.dns.domain}";
      port = infra.port.dns;
      ip = "${infra.net.user}.${toString infra.dns.id}";
      access = infra.cidr.all;
      accessArray = infra.cidr.allArray;
      upstream = ["192.168.80.1" "192.168.90.250" "192.168.100.250" "192.168.40.250" "10.20.6.2" "10.20.0.2"]; # XXX
      contact = "it.${infra.smtp.external.domain}";
    };
    adguard = {
      id = infra.dns.id;
      app = "adguard-home";
      name = "adguard";
      hostname = infra.adguard.name;
      domain = infra.domain.admin;
      fqdn = "${infra.adguard.hostname}.${infra.adguard.domain}";
      ip = "${infra.net.admin}.${toString infra.adguard.id}";
      localbind.port.http = infra.localhost.port.offset + infra.adguard.id;
      filter_lists = [
        "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts"
        "https://easylist.to/easylist/easylist.txt"
        "https://easylist.to/easylistgermany/easylistgermany.txt"
        "https://easylist-downloads.adblockplus.org/antiadblockfilters.txt"
        "https://secure.fanboy.co.nz/fanboy-annoyance.txt"
      ];
      user_rules = [
        "@@||bahn.de^$important"
        "@@||config.teams.microsoft.com^$important"
        "@@||config.teams.trafficmanager.net^$important"
        "||use-application-dns.net" # switch firefox doh off
        "||skype.com"
        "||footprintdns.com"
        "||lenovo.com"
        "||lenovomm.com"
        "||chifsr.lenovomm.com"
        "||ads.mozilla.org"
        "||ipv6.msftncsi.com"
        "||ipv6.msftconnecttest.com"
        "||detectportal.firefox.com"
        "||telemetry.firefox.com"
        "||services.mozilla.com"
        "||teamviewer.com"
        "||adobe.com"
        "||adobe.io"
        "||mtalk.google.com"
        "||trace.svc.ui.com"
        "||ping.ui.com"
      ];
      upstream_dns = [
        "sdns://AQcAAAAAAAAADjIzLjE0MC4yNDguMTAwIFa3zBQNs5jjEISHskpY7WSNK4sLj_qrbFiLk5tSBN1uGTIuZG5zY3J5cHQtY2VydC5kbnNjcnkucHQ"
        "sdns://AQcAAAAAAAAADzE0Ny4xODkuMTQwLjEzNiCL7wgLXnE-35sDhXk5N1RNpUfWmM2aUBcMFlst7FPdnRkyLmRuc2NyeXB0LWNlcnQuZG5zY3J5LnB0"
        "sdns://AQcAAAAAAAAADDIzLjE4NC40OC4xOSCwg3q2XK6z70eHJhi0H7whWQ_ZWQylhMItvqKpd9GtzRkyLmRuc2NyeXB0LWNlcnQuZG5zY3J5LnB0"
        "sdns://AQcAAAAAAAAADzE3Ni4xMTEuMjE5LjEyNiDzuja5nmAyDvA5jakqkuLQEtb245xsAhNwJYDLkKraKhkyLmRuc2NyeXB0LWNlcnQuZG5zY3J5LnB0"
      ];
      url = "https://${infra.adguard.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.adguard.app}.png";
    };
    cache = {
      id = 55;
      app = "ncps";
      name = "cache";
      hostname = infra.cache.name;
      domain = infra.domain.user;
      fqdn = "${infra.cache.hostname}.${infra.cache.domain}";
      ip = "${infra.net.user}.${toString infra.cache.id}";
      access.cidr = infra.cidr.all;
      localbind.port.http = infra.localhost.port.offset + infra.cache.id;
      url = "https://${infra.cache.fqdn}";
      processor = "cpu"; # cpu, rocm, cuda, vulcan
      cacheSize = "32G";
      storage = "${infra.storage.cache}/${infra.cache.app}";
      key = {
        url = "${infra.cache.url}/pubkey";
        pub = "cache:aFde6/c1Vz93N1XGGrvt/7NlUNdAyV35CgBUXKzyhyU=";
      };
    };
    it = {
      id = 56;
      name = "it";
      hostname = infra.it.name;
      domain = infra.domain.user;
      fqdn = "${infra.it.hostname}.${infra.it.domain}";
      ip = "${infra.net.user}.${toString infra.it.id}";
      localbind.port.http = infra.localhost.port.offset + infra.it.id;
    };
    proxmox = {
      id = 57;
      app = "proxmox";
      name = infra.proxmox.app;
      hostname = infra.proxmox.name;
      domain = infra.domain.admin;
      fqdn = "${infra.proxmox.hostname}.${infra.proxmox.domain}";
      ip = "${infra.net.admin}.${toString infra.proxmox.id}";
      localbind.port.http = infra.localhost.port.offset + infra.proxmox.id;
      url = "https://${infra.proxmox.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.proxmox.app}.png";
    };
    ldap = {
      id = 86;
      app = "lldap";
      name = "ldap";
      hostname = infra.ldap.name;
      domain = infra.domain.admin;
      fqdn = "${infra.ldap.hostname}.${infra.ldap.domain}";
      ip = "${infra.net.admin}.${toString infra.ldap.id}";
      port = infra.port.ldap;
      url = "http://${infra.ldap.ip}:${toString infra.ldap.port}";
      uri = "ldap://${infra.ldap.ip}:${toString infra.ldap.port}";
      uriHost = "ldap://${infra.ldap.ip}";
      base = "dc=${infra.zonename.user},dc=${infra.domain.tld}";
      baseDN = "ou=people,${infra.ldap.base}";
      bind = {
        dn = "uid=bind,${infra.ldap.baseDN}";
        pwd = "startbind"; # public bind
      };
    };
    iam = {
      id = infra.ldap.id;
      app = "lldap";
      name = "iam";
      hostname = infra.iam.name;
      domain = infra.domain.user;
      fqdn = "${infra.iam.hostname}.${infra.iam.domain}";
      ip = "${infra.net.user}.${toString infra.iam.id}";
      ports = infra.port.webapps;
      access.cidr = infra.cidr.all;
      localbind.port.http = infra.localhost.port.offset + infra.iam.id;
      url = "https://${infra.iam.fqdn}";
      logo = "${infra.res.url}/icon/png/nextcloud-contacts.png";
    };
    sso = {
      id = 87;
      app = "authelia";
      app2 = "Authelia";
      name = "sso";
      hostname = infra.sso.name;
      site = infra.site.name;
      domain = infra.domain.user;
      fqdn = "${infra.sso.hostname}.${infra.sso.domain}";
      ip = "${infra.net.user}.${toString infra.sso.id}";
      localbind.port.http = infra.localhost.port.offset + infra.sso.id;
      url = "https://${infra.sso.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.sso.app}.png";
      prefix = "Anmeldung ${infra.sso.app2}";
      oidc = {
        consent = "implicit";
        discoveryUri = "${infra.sso.url}/.well-known/openid-configuration";
        grant = "authorization_code";
        hash = "$pbkdf2-sha512$310000$c8p78n7pUMln0jzvd4aK4Q$JNRBzwAo0ek5qKn50cFzzvE9RXV88h1wJn5KGiHrD0YKtZaR/nCb2CJPOsKaPK0hjf.9yHxzQGZziziccp6Yng";
        policy = "two_factor";
        method = "S256";
        response.code = "code";
        secret = "insecure_secret";
        scope = "openid profile groups email";
        scopes = ["openid" "profile" "groups" "email"];
        auth = {
          basic = "client_secret_basic"; # paperless, openweb-ui, miniflux
          post = "client_secret_post"; # nextcloud
        };
      };
    };
    srv = {
      id = 100;
      app = "nixos";
      name = "srv";
      hostname = infra.srv.name;
      hostID = "20f1f3ac";
      interface.main = "enp3s0";
      cockpit = false;
      sshd = false;
      reverseproxy = true;
      admin = {
        domain = infra.domain.admin;
        fqdn = "${infra.srv.hostname}.${infra.srv.admin.domain}";
        ip = "${infra.net.admin}.${toString infra.srv.id}";
      };
      user = {
        domain = infra.domain.user;
        fqdn = "${infra.srv.hostname}.${infra.srv.user.domain}";
        ip = "${infra.net.user}.${toString infra.srv.id}";
      };
      remote = {
        domain = infra.domain.remote;
        fqdn = "${infra.srv.hostname}.${infra.srv.remote.domain}";
        ip = "192.168.80.100";
      };
      virtual = {
        domain = infra.domain.virtual;
        fqdn = "${infra.srv.hostname}.${infra.srv.virtual.domain}";
        ip = "${infra.net.user}.${toString infra.srv.id}";
      };
    };
    srv2 = {
      id = 102;
      app = "nixos";
      name = "srv2";
      hostname = infra.srv2.name;
      cockpit = true;
      sshd = true;
      reverseproxy = false;
      admin = {
        domain = infra.domain.admin;
        fqdn = "${infra.srv2.hostname}.${infra.srv2.admin.domain}";
        ip = "${infra.net.admin}.${toString infra.srv2.id}";
      };
      user = {
        domain = infra.domain.user;
        fqdn = "${infra.srv2.hostname}.${infra.srv2.user.domain}";
        ip = "${infra.net.user}.${toString infra.srv2.id}";
      };
      remote = {
        domain = infra.domain.remote;
        fqdn = "${infra.srv2.hostname}.${infra.srv2.remote.domain}";
        ip = "192.168.80.102";
      };
      virtual = {
        domain = infra.domain.virtual;
        fqdn = "${infra.srv2.hostname}.${infra.srv.virtual.domain}";
        ip = "${infra.net.user}.${toString infra.srv2.id}";
      };
    };
    syslog = {
      id = infra.srv.id;
      app = "syslog-ng";
      name = "syslog";
      hostname = infra.syslog.name;
      admin = {
        domain = infra.domain.admin;
        fqdn = "${infra.syslog.hostname}.${infra.syslog.admin.domain}";
        ip = "${infra.net.admin}.${toString infra.syslog.id}";
      };
      user = {
        domain = infra.domain.user;
        fqdn = "${infra.syslog.hostname}.${infra.syslog.user.domain}";
        ip = "${infra.net.user}.${toString infra.syslog.id}";
      };
      remote = {
        domain = infra.domain.remote;
        fqdn = "${infra.syslog.hostname}.${infra.syslog.remote.domain}";
        ip = "192.168.80.100";
      };
      virtual = {
        domain = infra.domain.virtual;
        fqdn = "${infra.syslog.hostname}.${infra.syslog.virtual.domain}";
        ip = "${infra.net.virtual}.${toString infra.syslog.id}";
      };
    };
    pki = {
      id = 108;
      name = "pki";
      hostname = infra.pki.name;
      domain = infra.domain.admin;
      fqdn = "${infra.pki.hostname}.${infra.pki.domain}";
      ip = "${infra.net.admin}.${toString infra.pki.id}";
      url = "https://${infra.pki.fqdn}";
      certs = {
        defaultTLSCertDuration = "1440h0m0s";
        rootCA = {
          content = ''
            ### X509 CERT
          '';
          name = "rootCA.crt";
          path = "/etc/${infra.pki.certs.rootCA.name}";
        };
      };
      acme = {
        contact = infra.admin.email;
        url = "https://${infra.pki.fqdn}/acme/acme/directory";
      };
    };
    ai = {
      id = 109;
      app = "open-webui";
      name = "ai";
      hostname = infra.ai.name;
      domain = infra.domain.user;
      fqdn = "${infra.ai.hostname}.${infra.ai.domain}";
      ip = "${infra.net.user}.${toString infra.ai.id}";
      worker.one = "http://127.0.0.1:11434";
      worker.two = "http://aiworker01.${infra.domain.user}:11434";
      localbind = {
        proto = infra.localhost.proto;
        port.http = infra.localhost.port.offset + infra.ai.id;
      };
      token = "!!Start!!Fake!!"; # internal fake init, replace in app context with real (r)age
      url = "https://${infra.ai.fqdn}";
      logo = "${infra.res.url}/icon/png/ollama.png";
    };
    status = {
      id = 110;
      app = "status";
      name = "status";
      hostname = infra.status.name;
      domain = infra.domain.user;
      fqdn = "${infra.status.hostname}.${infra.status.domain}";
      ip = "${infra.net.user}.${toString infra.status.id}";
      localbind.port.http = infra.localhost.port.offset + infra.status.id;
      url = "https://${infra.status.fqdn}";
      logo = "${infra.res.url}/icon/png/healthchecks.png";
    };
    kuma = {
      id = 111;
      app = "uptimekuma";
      name = "kuma";
      hostname = infra.kuma.name;
      domain = infra.domain.user;
      fqdn = "${infra.kuma.hostname}.${infra.kuma.domain}";
      ip = "${infra.net.user}.${toString infra.kuma.id}";
      localbind.port.http = infra.localhost.port.offset + infra.kuma.id;
      url = "https://${infra.kuma.fqdn}";
      logo = "${infra.res.url}/icon/png/healthchecks.png";
    };
    wiki = {
      id = 112;
      app = "mediawiki";
      name = "wiki";
      hostname = infra.wiki.name;
      domain = infra.domain.user;
      fqdn = "${infra.wiki.hostname}.${infra.wiki.domain}";
      ip = "${infra.net.user}.${toString infra.wiki.id}";
      localbind.port.http = infra.localhost.port.offset + infra.wiki.id;
      url = "https://${infra.wiki.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.wiki.app}.png";
    };
    prometheus = {
      id = 113;
      app = "prometheus";
      app2 = "Prometheus";
      name = infra.prometheus.app;
      hostname = infra.prometheus.name;
      domain = infra.domain.admin;
      fqdn = "${infra.prometheus.hostname}.${infra.prometheus.domain}";
      ip = "${infra.net.admin}.${toString infra.prometheus.id}";
      url = "https://${infra.prometheus.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.prometheus.app}.png";
      localbind.port = {
        http = infra.localhost.port.offset + infra.prometheus.id;
        alertmananger = infra.localhost.port.offsetMetric + infra.prometheus.id;
      };
      storage = "${infra.storage.cache}/${infra.prometheus.app}";
      db.retenetion = "365d";
      exporter = {
        node = {
          port = 9100;
          targets = [
            "localhost:9100"
          ];
        };
        smartctl = {
          port = 9101;
          devices = ["/dev/nvme0"];
          targets = [
            "localhost:9101"
          ];
        };
      };
    };
    grafana = {
      id = 114;
      app = "grafana";
      name = infra.grafana.app;
      hostname = infra.grafana.name;
      domain = infra.domain.user;
      fqdn = "${infra.grafana.hostname}.${infra.grafana.domain}";
      ip = "${infra.net.user}.${toString infra.grafana.id}";
      localbind.port.http = infra.localhost.port.offset + infra.grafana.id;
      url = "https://${infra.grafana.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.grafana.app}.png";
    };
    opnborg = {
      id = 115;
      name = "opnborg";
      hostname = infra.opnborg.name;
      domain = infra.domain.admin;
      fqdn = "${infra.opnborg.hostname}.${infra.opnborg.domain}";
      ip = "${infra.net.admin}.${toString infra.opnborg.id}";
      access.cidr = infra.cidr.admin;
      localbind.port.http = infra.localhost.port.offset + infra.opnborg.id;
      url = "https://${infra.opnborg.fqdn}";
      logo = "${infra.res.url}/icon/png/borgmatic.png";
    };
    cloud = {
      id = 117;
      name = "cloud";
      hostname = infra.cloud.name;
      domain = infra.domain.user;
      fqdn = "${infra.cloud.hostname}.${infra.cloud.domain}";
      ip = "${infra.net.user}.${toString infra.cloud.id}";
      url = "https://${infra.cloud.fqdn}";
      forward.url = infra.nextcloud.url;
    };
    nextcloud = {
      id = 117;
      app = "nextcloud";
      name = "nextcloud";
      hostname = infra.nextcloud.name;
      domain = infra.domain.user;
      fqdn = "${infra.nextcloud.hostname}.${infra.nextcloud.domain}";
      ip = "${infra.net.user}.${toString infra.nextcloud.id}";
      port = infra.port.webapps;
      localbind.port.http = infra.localhost.port.offset + infra.nextcloud.id;
      url = "https://${infra.nextcloud.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.nextcloud.name}-blue.png";
    };
    wpad = {
      id = 118;
      name = "wpad";
      hostname = infra.wpad.name;
      domain = infra.domain.user;
      fqdn = "${infra.wpad.hostname}.${infra.wpad.domain}";
      ip = "${infra.net.user}.${toString infra.wpad.id}";
      access.cidr = infra.cidr.user;
      logo = "${infra.res.url}/icon/png/haproxy.png";
      url = "https://${infra.wpad.fqdn}";
      content = ''
        header Content-Type application/x-ns-proxy-autoconfig
        respond <<HTML
        function FindProxyForURL(url, host) {
        url = url.toLowerCase();
        host = host.toLowerCase();
        /* Debitor internal IT  */
        if (shExpMatch(host, "127.0.0.1" ))                    {return "DIRECT";}
        if (shExpMatch(host, "*/localhost*" ))                 {return "DIRECT";}
        if (dnsDomainIs(host,".corp"))                         {return "DIRECT";}
        /* Windows Update Dumpster */
        if (dnsDomainIs(host,".msn.com"))                      {return "PROXY 10.20.6.12:3128";}
        if (dnsDomainIs(host,".windows.com"))                  {return "PROXY 10.20.6.12:3128";}
        if (dnsDomainIs(host,".windowsupdate.com"))            {return "PROXY 10.20.6.12:3128";}
        return 'PROXY ${infra.proxy.one.uri}; PROXY ${infra.proxy.two.uri}; PROXY ${infra.proxy.three.uri}; DIRECT';
        }
        HTML 200
      '';
    };
    search = {
      id = 119;
      uid = 976;
      app = "searxng";
      label = "searX";
      name = "search";
      hostname = infra.search.name;
      domain = infra.domain.user;
      fqdn = "${infra.search.hostname}.${infra.search.domain}";
      ip = "${infra.net.user}.${toString infra.search.id}";
      port = infra.port.webapps;
      localbind.port.http = infra.localhost.port.offset + infra.search.id;
      query.url = "${infra.search.url}/search?q=<query>";
      urls = {
        search = "${infra.search.url}/search?q={searchTerms}";
        suggest = "${infra.search.url}/autocompleter?q={searchTerms}";
      };
      url = "https://${infra.search.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.search.app}.png";
    };
    ops2.id = 120;
    ops3.id = 121;
    paperless-ai = {
      id = 123;
      app = "paperless-ai";
      name = infra.paperless-ai.app;
      hostname = infra.paperless-ai.name;
      domain = infra.domain.user;
      fqdn = "${infra.paperless-ai.hostname}.${infra.paperless-ai.domain}";
      ip = "${infra.net.user}.${toString infra.paperless-ai.id}";
      localbind.port.http = infra.localhost.port.offset + infra.paperless-ai.id;
      access.cidr = infra.cidr.user;
      logo = "${infra.res.url}/icon/png/${infra.paperless-ai.name}.png";
      url = "https://${infra.paperless-ai.fqdn}";
    };
    vault = {
      id = 124;
      app = "vaultwarden";
      name = "vault";
      hostname = infra.vault.name;
      domain = infra.domain.user;
      fqdn = "${infra.vault.hostname}.${infra.vault.domain}";
      ip = "${infra.net.user}.${toString infra.vault.id}";
      localbind.port.http = infra.localhost.port.offset + infra.vault.id;
      url = "https://${infra.vault.fqdn}";
      logo = "${infra.res.url}/icon/png/bitwarden.png";
    };
    paperless = {
      id = 125;
      app = "paperless";
      name = infra.paperless.app;
      hostname = infra.paperless.name;
      domain = infra.domain.user;
      fqdn = "${infra.paperless.hostname}.${infra.paperless.domain}";
      ip = "${infra.net.user}.${toString infra.paperless.id}";
      localbind.port.http = infra.localhost.port.offset + infra.paperless.id;
      url = "https://${infra.paperless.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.paperless.name}.png";
    };
    ops4.id = 126;
    matrix = {
      id = 127;
      app = "tuwunel";
      name = "matrix";
      ldap = false;
      self-register = {
        enable = true;
        password = "start";
      };
      externalHostname = infra.matrix.fqdn;
      hostname = infra.matrix.name;
      domain = infra.domain.user;
      fqdn = "${infra.matrix.hostname}.${infra.matrix.domain}";
      ip = "${infra.net.user}.${toString infra.matrix.id}";
      access.cidr = "${infra.cidr.user}";
      localbind.port.http = infra.localhost.port.offset + infra.matrix.id;
      url = "https://${infra.matrix.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.matrix.app}.png";
    };
    matrix-web = {
      id = 128;
      app = "element";
      name = "matrix-web";
      hostname = infra.matrix-web.name;
      domain = infra.domain.user;
      fqdn = "${infra.matrix-web.hostname}.${infra.matrix-web.domain}";
      ip = "${infra.net.user}.${toString infra.matrix-web.id}";
      access.cidr = infra.cidr.user;
      localbind.port.http = infra.localhost.port.offset + infra.matrix-web.id;
      url = "https://${infra.matrix-web.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.matrix-web.app}.png";
    };
    ops5.id = 129;
    readeck = {
      id = 130;
      app = "readeck";
      name = infra.readeck.app;
      hostname = infra.readeck.name;
      domain = infra.domain.user;
      fqdn = "${infra.readeck.hostname}.${infra.readeck.domain}";
      ip = "${infra.net.user}.${toString infra.readeck.id}";
      localbind.port.http = infra.localhost.port.offset + infra.readeck.id;
      url = "https://${infra.readeck.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.readeck.app}.png";
    };
    portal = {
      id = 135;
      app = "homer";
      name = "start";
      hostname = infra.portal.name;
      domain = infra.domain.user;
      fqdn = "${infra.portal.hostname}.${infra.portal.domain}";
      ip = "${infra.net.user}.${toString infra.portal.id}";
      localbind.port.http = infra.localhost.port.offset + infra.portal.id;
      url = "https://${infra.portal.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.portal.app}.png";
    };
    res = {
      id = 141;
      app = "caddy";
      name = "res";
      hostname = infra.res.name;
      domain = infra.domain.user;
      fqdn = "${infra.res.hostname}.${infra.res.domain}";
      ip = "${infra.net.user}.${toString infra.res.id}";
      www.root = "/var/lib/caddy/res";
      url = "https://${infra.res.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.res.app}.png";
    };
    imap = {
      id = 143;
      hostname = "imap";
      admin = {
        domain = infra.domain.user;
        fqdn = "${infra.imap.hostname}.${infra.imap.admin.domain}";
        ip = "${infra.net.user}.${toString infra.imap.id}";
      };
      user = {
        domain = infra.domain.user;
        fqdn = "${infra.imap.hostname}.${infra.imap.user.domain}";
        ip = "${infra.net.user}.${toString infra.imap.id}";
      };
    };
    webacme = {
      id = 151;
      app = "cert-warden";
      name = "webacme";
      hostname = infra.webacme.name;
      domain = infra.domain.admin;
      fqdn = "${infra.webacme.hostname}.${infra.webacme.domain}";
      ip = "${infra.net.admin}.${toString infra.webacme.id}";
      localbind.port.http = infra.localhost.port.offset + infra.webacme.id;
      url = "https://${infra.webacme.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.webacme.app}.png";
    };
    webpki = {
      id = 152;
      app = "mkcert-web";
      name = "webpki";
      hostname = infra.webpki.name;
      domain = infra.domain.admin;
      fqdn = "${infra.webpki.hostname}.${infra.webpki.domain}";
      ip = "${infra.net.admin}.${toString infra.webpki.id}";
      localbind.port.http = infra.localhost.port.offset + infra.webpki.id;
      url = "https://${infra.webpki.fqdn}";
      logo = "${infra.res.url}/icon/png/cert-manager.png";
    };
    vaultls = {
      id = 153;
      app = "vaultls";
      name = infra.vaultls.app;
      hostname = infra.vaultls.name;
      domain = infra.domain.user;
      namespace = infra.namespace.user;
      fqdn = "${infra.vaultls.hostname}.${infra.vaultls.domain}";
      ip = "${infra.net.user}.${toString infra.vaultls.id}";
      localbind.port.http = infra.localhost.port.offset + infra.vaultls.id;
      api = "a2Ni8SCUuCboDfAa5VGZ8ByPxb2k6hM//babfp/2F+A=";
      db = "9ME/zzODKjHOMKmUYhSccHFxZ5Q+sWqJrCCu+yfalIs=";
      oidc = {
        secret = "insecure_secret";
        callback.url = "${infra.vaultls.url}/api/auth/oidc/callback";
      };
      url = "https://${infra.vaultls.fqdn}";
      logo = "${infra.res.url}/icon/png/vault.png";
    };
    translate = {
      id = 154;
      app = "libretranslate";
      name = "translate";
      hostname = infra.translate.name;
      domain = infra.domain.user;
      fqdn = "${infra.translate.hostname}.${infra.translate.domain}";
      ip = "${infra.net.user}.${toString infra.translate.id}";
      localbind.port.http = infra.localhost.port.offset + infra.translate.id;
      container.ip = "${infra.net.container}.${toString infra.translate.id}";
      logo = "${infra.res.url}/icon/png/${infra.translate.app}.png";
      url = "https://${infra.translate.fqdn}";
    };
    test = {
      id = 155;
      app = "test";
      name = "test";
      hostname = infra.test.name;
      domain = infra.domain.user;
      fqdn = "${infra.test.hostname}.${infra.test.domain}";
      ip = "${infra.net.user}.${toString infra.test.id}";
      url = "https://${infra.test.fqdn}";
      logo = "${infra.res.url}/icon/png/caddy.png";
    };
    grist = {
      id = 156;
      app = "grist";
      name = infra.grist.app;
      hostname = infra.grist.name;
      domain = infra.domain.user;
      fqdn = "${infra.grist.hostname}.${infra.grist.domain}";
      ip = "${infra.net.user}.${toString infra.grist.id}";
      localbind.port.http = infra.localhost.port.offset + infra.grist.id;
      url = "https://${infra.grist.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.grist.app}.png";
    };
    meshtastic-web = {
      id = 157;
      app = "meshtastic";
      name = "${infra.meshtastic-web.app}-web";
      hostname = infra.meshtastic-web.name;
      domain = infra.domain.user;
      fqdn = "${infra.meshtastic-web.hostname}.${infra.meshtastic-web.domain}";
      ip = "${infra.net.user}.${toString infra.meshtastic-web.id}";
      localbind.port.http = infra.localhost.port.offset + infra.meshtastic-web.id;
      url = "https://${infra.meshtastic-web.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.meshtastic-web.app}.png";
    };
    glance = {
      id = 158;
      app = "glance";
      name = infra.glance.app;
      hostname = infra.glance.name;
      domain = infra.domain.user;
      fqdn = "${infra.glance.hostname}.${infra.glance.domain}";
      ip = "${infra.net.user}.${toString infra.glance.id}";
      localbind.port.http = infra.localhost.port.offset + infra.glance.id;
      url = "https://${infra.glance.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.glance.app}.png";
    };
    immich = {
      id = 159;
      app = "immich";
      name = infra.immich.app;
      hostname = infra.immich.name;
      domain = infra.domain.user;
      fqdn = "${infra.immich.hostname}.${infra.immich.domain}";
      ip = "${infra.net.user}.${toString infra.immich.id}";
      container.ip = "${infra.net.container}.${toString infra.immich.id}";
      localbind.port.http = infra.localhost.port.offset + infra.immich.id;
      url = "https://${infra.immich.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.immich.app}.png";
    };
    ente = {
      id = 160;
      app = "ente";
      name = infra.ente.app;
      hostname = infra.ente.name;
      domain = infra.domain.user;
      fqdn = "${infra.ente.hostname}.${infra.ente.domain}";
      ip = "${infra.net.user}.${toString infra.ente.id}";
      localbind.port.http = infra.localhost.port.offset + infra.ente.id;
      url = "https://${infra.ente.fqdn}";
      logo = "${infra.res.url}/icon/png/ente-photos.png";
    };
    miniflux = {
      id = 161;
      app = "miniflux";
      name = infra.miniflux.app;
      hostname = infra.miniflux.name;
      domain = infra.domain.user;
      fqdn = "${infra.miniflux.hostname}.${infra.miniflux.domain}";
      ip = "${infra.net.user}.${toString infra.miniflux.id}";
      localbind.port.http = infra.localhost.port.offset + infra.miniflux.id;
      url = "https://${infra.miniflux.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.miniflux.app}.png";
    };
    navidrome = {
      id = 162;
      app = "navidrome";
      name = infra.navidrome.app;
      hostname = infra.navidrome.name;
      domain = infra.domain.user;
      fqdn = "${infra.navidrome.hostname}.${infra.navidrome.domain}";
      ip = "${infra.net.user}.${toString infra.navidrome.id}";
      localbind.port.http = infra.localhost.port.offset + infra.navidrome.id;
      url = "https://${infra.navidrome.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.navidrome.app}.png";
    };
    chef = {
      id = 163;
      app = "chef";
      name = infra.chef.app;
      hostname = infra.chef.name;
      domain = infra.domain.user;
      fqdn = "${infra.chef.hostname}.${infra.chef.domain}";
      ip = "${infra.net.user}.${toString infra.chef.id}";
      localbind.port.http = infra.localhost.port.offset + infra.chef.id;
      url = "https://${infra.chef.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.chef.app}.png";
    };
    onlyoffice = {
      id = 164;
      app = "onlyoffice";
      name = infra.onlyoffice.app;
      hostname = infra.onlyoffice.name;
      domain = infra.domain.user;
      fqdn = "${infra.onlyoffice.hostname}.${infra.onlyoffice.domain}";
      ip = "${infra.net.user}.${toString infra.onlyoffice.id}";
      localbind.port.http = infra.localhost.port.offset + infra.onlyoffice.id;
      container.ip = "${infra.net.container}.${toString infra.onlyoffice.id}";
      url = "https://${infra.onlyoffice.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.onlyoffice.app}.png";
    };
    ollama01 = {
      id = 165;
      app = "ollama01";
      name = infra.ollama01.app;
      hostname = infra.ollama01.name;
      domain = infra.domain.admin;
      fqdn = "${infra.ollama01.hostname}.${infra.ollama01.domain}";
      ip = "${infra.net.user}.${toString infra.ollama01.id}";
      storage = "${infra.storage.cache}/ollama/models";
      models = [];
      localbind.port.http = infra.localhost.port.offset + infra.ollama01.id;
    };
    rackula = {
      id = 170;
      app = "rackula";
      name = infra.rackula.app;
      hostname = infra.rackula.name;
      domain = infra.domain.admin;
      fqdn = "${infra.rackula.hostname}.${infra.rackula.domain}";
      ip = "${infra.net.user}.${toString infra.rackula.id}";
      localbind.port.http = infra.localhost.port.offset + infra.rackula.id;
      url = "https://${infra.rackula.fqdn}";
      logo = "${infra.res.url}/icon/png/mcmyadmin.png";
    };
    bentopdf = {
      id = 171;
      app = "bentopdf";
      name = infra.bentopdf.app;
      hostname = infra.bentopdf.name;
      domain = infra.domain.user;
      fqdn = "${infra.bentopdf.hostname}.${infra.bentopdf.domain}";
      ip = "${infra.net.user}.${toString infra.bentopdf.id}";
      localbind.port.http = infra.localhost.port.offset + infra.bentopdf.id;
      url = "https://${infra.bentopdf.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.bentopdf.app}.png";
    };
    web-check = {
      id = 172;
      app = "web-check";
      name = infra.web-check.app;
      hostname = infra.web-check.name;
      domain = infra.domain.user;
      fqdn = "${infra.web-check.hostname}.${infra.web-check.domain}";
      ip = "${infra.net.user}.${toString infra.web-check.id}";
      localbind.port.http = infra.localhost.port.offset + infra.web-check.id;
      url = "https://${infra.web-check.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.web-check.app}.png";
    };
    databasement = {
      id = 173;
      app = "databasement";
      name = infra.databasement.app;
      hostname = infra.databasement.name;
      domain = infra.domain.admin;
      fqdn = "${infra.databasement.hostname}.${infra.databasement.domain}";
      ip = "${infra.net.admin}.${toString infra.databasement.id}";
      localbind.port.http = infra.localhost.port.offset + infra.databasement.id;
      url = "https://${infra.databasement.fqdn}";
      logo = "${infra.res.url}/icon/png/webdb.png";
    };
    jellyfin = {
      id = 174;
      app = "jellyfin";
      name = infra.jellyfin.app;
      hostname = infra.jellyfin.name;
      domain = infra.domain.user;
      fqdn = "${infra.jellyfin.hostname}.${infra.jellyfin.domain}";
      ip = "${infra.net.user}.${toString infra.jellyfin.id}";
      localbind.port.http = infra.localhost.port.offset + infra.jellyfin.id;
      url = "https://${infra.jellyfin.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.jellyfin.app}.png";
    };
    kimai = {
      id = 175;
      app = "kimai";
      name = infra.kimai.app;
      hostname = infra.kimai.name;
      domain = infra.domain.user;
      fqdn = "${infra.kimai.hostname}.${infra.kimai.domain}";
      ip = "${infra.net.user}.${toString infra.kimai.id}";
      localbind.port.http = infra.localhost.port.offset + infra.kimai.id;
      url = "https://${infra.kimai.fqdn}";
      logo = "${infra.res.url}/icon/png/nextcloud-timemanager.png";
    };
    erpnext = {
      id = 176;
      app = "erpnext";
      name = infra.erpnext.app;
      hostname = infra.erpnext.name;
      domain = infra.domain.user;
      fqdn = "${infra.erpnext.hostname}.${infra.erpnext.domain}";
      ip = "${infra.net.user}.${toString infra.erpnext.id}";
      localbind.port.http = infra.localhost.port.offset + infra.erpnext.id;
      url = "https://${infra.erpnext.fqdn}";
      logo = "${infra.res.url}/icon/png/espocrm.png";
    };
    networking-toolbox = {
      id = 176;
      app = "networking-toolbox";
      name = infra.networking-toolbox.app;
      hostname = infra.networking-toolbox.name;
      domain = infra.domain.user;
      fqdn = "${infra.networking-toolbox.hostname}.${infra.networking-toolbox.domain}";
      ip = "${infra.net.user}.${toString infra.networking-toolbox.id}";
      localbind.port.http = infra.localhost.port.offset + infra.networking-toolbox.id;
      url = "https://${infra.networking-toolbox.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.networking-toolbox.app}.png";
    };
    wiki-go = {
      id = 177;
      app = "wiki-go";
      name = infra.wiki-go.app;
      hostname = infra.wiki-go.name;
      domain = infra.domain.user;
      fqdn = "${infra.wiki-go.hostname}.${infra.wiki-go.domain}";
      ip = "${infra.net.user}.${toString infra.wiki-go.id}";
      localbind.port.http = infra.localhost.port.offset + infra.wiki-go.id;
      url = "https://${infra.wiki-go.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.wiki-go.name}.png";
    };
    coturn = {
      id = 178;
      app = "coturn";
      name = infra.coturn.app;
      hostname = infra.coturn.name;
      domain = infra.domain.user;
      fqdn = "${infra.coturn.hostname}.${infra.coturn.domain}";
      ip = "${infra.net.user}.${toString infra.coturn.id}";
      localbind.port.http = infra.localhost.port.offset + infra.coturn.id;
      url = "https://${infra.coturn.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.coturn.name}.png";
    };
    websurfx = {
      id = 179;
      app = "websurfx";
      name = infra.websurfx.app;
      hostname = infra.websurfx.name;
      domain = infra.domain.user;
      fqdn = "${infra.websurfx.hostname}.${infra.websurfx.domain}";
      ip = "${infra.net.user}.${toString infra.websurfx.id}";
      localbind.port.http = infra.localhost.port.offset + infra.websurfx.id;
      url = "https://${infra.websurfx.fqdn}";
      logo = "${infra.res.url}/icon/png/searxng.png";
    };
    timetrack = {
      id = 180;
      app = "timetrack";
      name = infra.timetrack.app;
      hostname = infra.timetrack.name;
      domain = infra.domain.user;
      fqdn = "${infra.timetrack.hostname}.${infra.timetrack.domain}";
      ip = "${infra.net.user}.${toString infra.timetrack.id}";
      localbind.port.http = infra.localhost.port.offset + infra.timetrack.id;
      url = "https://${infra.timetrack.fqdn}";
      logo = "${infra.res.url}/icon/png/nextcloud-timemanager.png";
    };
    donetick = {
      id = 181;
      app = "donetick";
      name = infra.donetick.app;
      hostname = infra.donetick.name;
      domain = infra.domain.user;
      fqdn = "${infra.donetick.hostname}.${infra.donetick.domain}";
      ip = "${infra.net.user}.${toString infra.donetick.id}";
      localbind.port.http = infra.localhost.port.offset + infra.donetick.id;
      url = "https://${infra.donetick.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.donetick.app}.png";
    };
    zipline = {
      id = 182;
      app = "zipline";
      name = infra.zipline.app;
      hostname = infra.zipline.name;
      domain = infra.domain.user;
      fqdn = "${infra.zipline.hostname}.${infra.zipline.domain}";
      ip = "${infra.net.user}.${toString infra.zipline.id}";
      localbind.port.http = infra.localhost.port.offset + infra.zipline.id;
      url = "https://${infra.zipline.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.zipline.app}.png";
    };
    dumbdrop = {
      id = 183;
      app = "dumbdrop";
      name = infra.dumbdrop.app;
      hostname = infra.dumbdrop.name;
      domain = infra.domain.user;
      fqdn = "${infra.dumbdrop.hostname}.${infra.dumbdrop.domain}";
      ip = "${infra.net.user}.${toString infra.dumbdrop.id}";
      localbind.port.http = infra.localhost.port.offset + infra.dumbdrop.id;
      url = "https://${infra.dumbdrop.fqdn}";
      logo = "${infra.res.url}/icon/png/dropbox.png";
    };
    undb = {
      id = 184;
      app = "undb";
      name = infra.undb.app;
      hostname = infra.undb.name;
      domain = infra.domain.user;
      fqdn = "${infra.undb.hostname}.${infra.undb.domain}";
      ip = "${infra.net.user}.${toString infra.undb.id}";
      localbind.port.http = infra.localhost.port.offset + infra.undb.id;
      url = "https://${infra.undb.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.undb.app}.png";
    };
    vikunja = {
      id = 185;
      app = "vikunja";
      name = infra.vikunja.app;
      hostname = infra.vikunja.name;
      domain = infra.domain.user;
      fqdn = "${infra.vikunja.hostname}.${infra.vikunja.domain}";
      ip = "${infra.net.user}.${toString infra.vikunja.id}";
      localbind.port.http = infra.localhost.port.offset + infra.vikunja.id;
      url = "https://${infra.vikunja.fqdn}";
      logo = "${infra.res.url}/icon/png/${infra.vikunja.app}.png";
    };
    bichon = {
      id = 186;
      app = "bichon";
      name = infra.bichon.app;
      hostname = infra.bichon.name;
      domain = infra.domain.user;
      fqdn = "${infra.bichon.hostname}.${infra.bichon.domain}";
      ip = "${infra.net.user}.${toString infra.bichon.id}";
      localbind.port.http = infra.localhost.port.offset + infra.bichon.id;
      url = "https://${infra.bichon.fqdn}";
      logo = "${infra.res.url}/icon/png/twake-mail.png";
    };
    rdpgate = {
      id = 187;
      app = "rdpgw";
      name = "rdpgate";
      hostname = infra.rdpgate.name;
      admin = {
        domain = infra.domain.admin;
        fqdn = "${infra.rdpgate.hostname}.${infra.rdpgate.admin.domain}";
        ip = "${infra.net.admin}.${toString infra.rdpgate.id}";
        url = "https://${infra.rdpgate.admin.fqdn}";
      };
      user = {
        domain = infra.domain.user;
        fqdn = "${infra.rdpgate.hostname}.${infra.rdpgate.user.domain}";
        ip = "${infra.net.user}.${toString infra.rdpgate.id}";
        url = "https://${infra.rdpgate.user.fqdn}";
      };
      localbind.port.http = infra.localhost.port.offset + infra.rdpgw.id;
      logo = "${infra.res.url}/icon/png/rdp.png";
    };
    guacamole = {
      id = 188;
      app = "guacamole";
      name = infra.guacamole.app;
      hostname = infra.guacamole.name;
      domain = infra.domain.user;
      fqdn = "${infra.guacamole.hostname}.${infra.guacamole.domain}";
      ip = "${infra.net.user}.${toString infra.guacamole.id}";
      localbind.port.http = infra.localhost.port.offset + infra.guacamole.id;
      url = "https://${infra.guacamole.fqdn}";
      logo = "${infra.res.url}/icon/png/guacamole.png";
    };
    rustdesk = {
      id = 190;
      app = "rustdesk";
      name = infra.rustdesk.app;
      hostname = infra.rustdesk.name;
      domain = infra.domain.user;
      fqdn = "${infra.rustdesk.hostname}.${infra.rustdesk.domain}";
      ip = "${infra.net.user}.${toString infra.rustdesk.id}";
      localbind.port.http = infra.localhost.port.offset + infra.rustdesk.id;
      url = "https://${infra.rustdesk.fqdn}";
      logo = "${infra.res.url}/icon/png/rustdesk.png";
    };
    crush = {
      id = 191;
      app = "crush";
      name = infra.crush.app;
      hostname = infra.crush.name;
      domain = infra.domain.user;
      fqdn = "${infra.crush.hostname}.${infra.crush.domain}";
      ip = "${infra.net.user}.${toString infra.crush.id}";
      localbind.port.http = infra.localhost.port.offset + infra.crush.id;
      url = "https://${infra.crush.fqdn}";
      logo = "${infra.res.url}/icon/png/crush.png";
    };
    dssync = {
      id = 192;
      app = "dssync";
      name = infra.dssync.app;
      hostname = infra.dssync.name;
      domain = infra.domain.user;
      fqdn = "${infra.dssync.hostname}.${infra.dssync.domain}";
      ip = "${infra.net.user}.${toString infra.dssync.id}";
      remote.url = "https://192.168.22.101:8443";
      url = "https://${infra.dssync.fqdn}";
      logo = "${infra.res.url}/icon/png/dssync.png";
    };
    openpaq = {
      id = 193;
      app = "openpaq";
      name = infra.openpaq.app;
      hostname = infra.openpaq.name;
      domain = infra.domain.user;
      fqdn = "${infra.openpaq.hostname}.${infra.openpaq.domain}";
      ip = "${infra.net.user}.${toString infra.openpaq.id}";
      localbind.port.http = infra.localhost.port.offset + infra.openpaq.id;
      url = "https://${infra.openpaq.fqdn}/version";
      logo = "${infra.res.url}/icon/png/osmapp.png";
    };
    osm = {
      id = 194;
      app = "osp";
      name = infra.osm.app;
      hostname = infra.osm.name;
      domain = infra.domain.user;
      fqdn = "${infra.osm.hostname}.${infra.osm.domain}";
      ip = "${infra.net.user}.${toString infra.osm.id}";
      localbind.port.http = infra.localhost.port.offset + infra.osm.id;
      url = "https://${infra.osm.fqdn}/search";
      logo = "${infra.res.url}/icon/png/osmapp.png";
    };
    auftraggeber = {
      id = 200;
      app = "auftraggeber";
      name = infra.auftraggeber.app;
      hostname = infra.auftraggeber.name;
      domain = infra.domain.user;
      fqdn = "${infra.auftraggeber.hostname}.${infra.auftraggeber.domain}";
      ip = "${infra.net.user}.${toString infra.auftraggeber-portal.id}";
      localbind.port.http = infra.localhost.port.offset + infra.auftraggeber.id;
      url = "https://${infra.auftraggeber.fqdn}";
      logo = "${infra.res.url}/icon/png/protondb.png";
    };
    agent = {
      id = 201;
      app = "agent";
      name = infra.agent.app;
      hostname = infra.agent.name;
      domain = infra.domain.user;
      fqdn = "${infra.agent.hostname}.${infra.agent.domain}";
      ip = "${infra.net.user}.${toString infra.agent.id}";
      localbind.port.http = infra.localhost.port.offset + infra.agent.id;
      url = "https://${infra.agent.fqdn}";
      logo = "${infra.res.url}/icon/png/protondb.png";
    };
    contact = {
      id = 202;
      app = "contact";
      name = infra.contact.app;
      hostname = infra.contact.name;
      domain = infra.domain.user;
      fqdn = "${infra.contact.hostname}.${infra.contact.domain}";
      ip = "${infra.net.user}.${toString infra.contat.id}";
      localbind.port.http = infra.localhost.port.offset + infra.contact.id;
      url = "https://${infra.contact.fqdn}";
      logo = "${infra.res.url}/icon/png/protondb.png";
    };
  };
in {infra = infra;}
