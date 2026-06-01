{
  systemInfo,
  inputs,
  lib,
  ...
}:

{
  imports = [
    inputs.hjem.result.nixosModules.default
    (lib.mkAliasOptionModule
      [ "hj" ]
      [
        "hjem"
        "users"
        systemInfo.userName
      ]
    )
  ];

  config = {
    hjem = {
      users."${systemInfo.userName}" = {
        directory = "/home/alice";
      };

      clobberByDefault = true;
    };
  };
}
