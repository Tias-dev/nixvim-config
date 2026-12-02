{
  config,
  lib,
  pkgs,
  ...
}: {
  plugins.conform-nvim = lib.mkIf config.qt.enable {
    settings = {
      formatters_by_ft = {
        qml = ["qmlformat"];
      };
    };
  };
  extraPackages = with pkgs; [kdePackages.qtdeclarative];
}
