{
  lib,
  config,
  ...
}: {
  options.frontend.enable = lib.mkEnableOption "frontend develop suite";
  config = {
    frontend.enable = lib.mkDefault (false || config.all-langs.enable);
    html.enable = lib.mkIf config.frontend.enable true;
    css.enable = lib.mkIf config.frontend.enable true;
    typescript.enable = lib.mkIf config.frontend.enable true;
  };
}
