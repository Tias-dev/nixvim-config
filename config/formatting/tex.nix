{
  config,
  lib,
  pkgs,
  ...
}: {
  plugins.conform-nvim = lib.mkIf config.tex.enable {
    settings = {
      formatters_by_ft = {
        latex = ["tex-fmt"];
      };
    };
  };
  extraPackages = with pkgs; [tex-fmt];
}
