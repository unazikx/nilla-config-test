{
  ...
}:

{
  config = {
    services = {
      upower.enable = true;
    };

    powerManagement = {
      enable = true;
      powertop.enable = true;
      cpuFreqGovernor = "powersave";
    };
  };
}
