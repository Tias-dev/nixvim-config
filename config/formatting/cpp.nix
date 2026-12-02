{
  config,
  lib,
  pkgs,
  ...
}: {
  plugins.conform-nvim = lib.mkIf config.cpp.enable {
    settings = {
      formatters_by_ft = rec {
        cpp = ["clang_format"];
        c = cpp;
      };
    };
  };
  extraPackages = with pkgs; [clang-tools];
}
