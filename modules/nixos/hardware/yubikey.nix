{
  config,
  inputs,
  lib,
  ...
}:
let
  inherit (lib) mkIf;
  inherit (lib.kgrid) mkBoolOpt;

  cfg = config.kgrid.hardware.yubikey;
in
{
  # TODO: Implement yubikey support
  options.kgrid.hardware.fingerprint = {
    enable = mkBoolOpt false "Enable yubikey support";
  };
}
