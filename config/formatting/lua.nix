{
  config,
  lib,
  pkgs,
  ...
}: {
  plugins.conform-nvim = lib.mkIf config.lua.enable {
    settings = {
      formatters_by_ft = {
        lua = ["stylua"];
      };
    };
  };
  extraPackages = with pkgs; [stylua];
}
