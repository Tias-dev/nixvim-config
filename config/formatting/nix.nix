{
  config,
  lib,
  pkgs,
  ...
}: {
  plugins.conform-nvim = lib.mkIf config.nix.enable {
    settings = {
      formatters_by_ft = {
        nix = ["alejandra"];
      };
    };
  };
  extraPackages = with pkgs; [alejandra];
}
