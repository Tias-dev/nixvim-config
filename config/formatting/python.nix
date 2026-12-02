{
  config,
  lib,
  pkgs,
  ...
}: {
  options = {
    autopep8.experimental.enable = lib.mkEnableOption "experimental";
  };
  config = {
    plugins.conform-nvim = lib.mkIf config.nix.enable {
      settings = {
        formatters_by_ft = {
          python = [
            "isort"
            "black"
            (
              if config.autopep8.experimental.enable
              then "autopep8Experimental"
              else "autopep8"
            )
          ];
        };
        formatters = {
          autopep8Experimental = lib.mkIf config.python.enable {
            "inherit" = false;
            command = "autopep8";
            args = ["--experimental" "-"];
          };
        };
      };
    };
    extraPackages = with pkgs; [isort black python3Packages.autopep8];
  };
}
