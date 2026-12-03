{
  config,
  lib,
  ...
}:
let
  inherit (lib) mkIf;
  inherit (lib.kgrid) mkBoolOpt;

  cfg = config.kgrid.programs.graphical.editors.emacs;
in
{
  options.kgrid.programs.graphical.editors.emacs = {
    enable = mkBoolOpt false "Enable emacs";
  };

  config = mkIf cfg.enable {
    home.file = {
      ".spacemacs" = {
        source = ./.spacemacs;
      };
    };

    programs.emacs = {
      enable = true;
    };
  };
}
