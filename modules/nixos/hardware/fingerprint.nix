{
  config,
  inputs,
  lib,
  ...
}:
let
  inherit (lib) mkIf;
  inherit (lib.kgrid) mkBoolOpt;

  cfg = config.kgrid.hardware.fingerprint;
in
{
  # TODO: Implement fingerprint reader support
  options.kgrid.hardware.fingerprint = {
    enable = mkBoolOpt false "Enable fingerprint support";
  };
}
