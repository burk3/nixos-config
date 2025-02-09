{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    powertop
  ];

  # should hybrid-sleep this puppy when battery goes below 5%, even while it's asleep?
  services.upower.enable = true;

  # powerrrrrr
  services.power-profiles-daemon.enable = false;
  services.tlp = {
    enable = true;
    settings = {
      PLATFORM_PROFILE_ON_AC = "performance";
      PLATFORM_PROFILE_ON_BAT = "low-power";

      CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
      CPU_ENERGY_PERF_POLICY_ON_BAT = "power";

      CPU_SCALING_GOVERNOR_ON_AC = "powersave";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

      CPU_BOOST_ON_AC = 1;
      CPU_BOOST_ON_BAT = 0;
    };
  };
}
