{
  ...
}:

{
  config = {
    zramSwap = {
      enable = true;

      algorithm = "zstd";
      memoryPercent = 100;
      priority = 1000;
      swapDevices = 1;
    };
  };
}
