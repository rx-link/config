{
  config,
  lib,
  ...
}:
let
  inherit (lib) mkIf;
  inherit (lib.kgrid) mkBoolOpt;

  cfg = config.kgrid.programs.graphical.editors.zed;
in
{
  options.kgrid.programs.graphical.editors.zed = {
    enable = mkBoolOpt false "Enable Zed editor";
  };

  config = mkIf cfg.enable {
    programs.zed-editor = {
      extensions = [
        "nix"
        "toml"
        "ruby"
        "nvim-nightfox"
      ];

      userSettings = {
        theme = {
          mode = "system";
          dark = "Carbonfox - blurred";
        };
      };
    };
  };
}
