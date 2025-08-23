{ pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./power.nix
    ./virt.nix
  ];
  ### identity
  networking.hostName = "freddie-kane"; # Define your hostname.
  time.timeZone = "America/Los_Angeles";

  ### nix
#  nix = {
#    settings = {
#      substituters = [ "ssh://eu.nixbuild.net" ];
#      trusted-public-keys = [ "nixbuild.net/GLER5I-1:2UGRxSmQWU22LD27+UepgZlASKaFyk4YOwXoH/Wln9U=" ];
#    };
#    distributedBuilds = true;
#    buildMachines = [
#      {
#        hostName = "eu.nixbuild.net";
#        system = "x86_64-linux";
#        maxJobs = 100;
#        supportedFeatures = [ "benchmark" "big-parallel" ];
#        sshKey = "/root/.ssh/nixbuild-dot-net";
#      }
#    }
#      hostName = "lil-debbie.lan";
#      maxJobs = 48;
#      sshUser = "nixbuilder";
#      sshKey = "/root/.ssh/id_ed25519";
#      system = "x86_64-linux";
#      protocol = "ssh-ng";
#      supportedFeatures = [ "nixos-test" "big-parallel" "kvm" ];
#    }
#    ];
#  };
  
  ### firmware/hardware/lowlevel
  boot = {
    lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
    };
    # loader.systemd-boot.enable = true;
    loader.systemd-boot.enable = lib.mkForce false;
    loader.efi.canTouchEfiVariables = true;
    initrd.systemd.enable = true;
    initrd.systemd.tpm2.enable = true;
  };

  services.hardware.bolt.enable = true;
  
  ### Net
  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.powersave = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  networking.nftables.enable = true;
  networking.firewall = {
    enable = true;

    allowPing = true;
    allowedTCPPorts = [ 8000 ];
  };

  ### Software
  services.xserver.desktopManager.gnome.enable = true;
}
    
