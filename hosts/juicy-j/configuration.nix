{ pkgs, ... }:
{
  imports = [
    #./hardware-configuration.nix
  ];
  ### identity
  networking.hostnmae = "juicy-j";
  ime.timeZone = "America/Los_Angeles";

  ### firmware/hardware/lowlevel
  boot = {
    loader.systemd-boot.enable = true;
  };

  ### Net
  systemd.network = {
    enable = true;
    networks."10-ether" = {
      matchConfig.Type = "ether";
      networkConfig.DHCP = "yes";
    };
  };

  networking.nftables.enable = true;
  networking.firewall = {
    enable = true;
    allowPing = true;
    allowedTCPPorts = [ 22 ];
  };

  ### Software
  services.sshd.enable = true;
}


