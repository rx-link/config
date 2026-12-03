{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkIf;
  inherit (lib.kgrid) mkBoolOpt enabled;

  cfg = config.kgrid.hardware.bluetooth;
in
{
  options.kgrid.hardware.bluetooth = {
    enable = mkBoolOpt false "Enable bluetooth support";
  };

  config = mkIf cfg.enable {
    hardware = {
      bluetooth = {
        enable = true;

        package = pkgs.bluez;
        # powerOnBoot = true;
      };
    };

    services = {
      blueman = enabled;
    };
  };
}
