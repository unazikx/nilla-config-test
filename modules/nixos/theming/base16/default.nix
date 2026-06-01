{
  inputs,
  ...
}:

{
  imports = [
    inputs.base16nix.result.nixosModule
  ];
}
