{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkIf;
  inherit (lib.kgrid) mkBoolOpt;

  cfg = config.kgrid.hardware.audio;
in
{
  options.kgrid.hardware.audio = {
    enable = mkBoolOpt false "Enable audio support";
  };

  config = mkIf cfg.enable {
    # Real time audio for daws and processing
    environment.systemPackages = with pkgs; [
      crosspipe
      easyeffects
      pavucontrol

      yabridge
      yabridgectl
    ];

    # Enable sound with pipewire.
    security.rtkit.enable = true;

    services.pipewire = {
      enable = true;

      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;

      # If you want to use JACK applications, uncomment this
      # jack.enable = true;

      # use the example session manager (no others are packaged yet so this is enabled by default,
      # no need to redefine it in your config for now)
      # media-session.enable = true;
    };
  };
}
