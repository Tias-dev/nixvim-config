{
  config,
  lib,
  ...
}: {
  options.qt.enable = lib.mkEnableOption "Qt support";
  config = {
    qt.enable = lib.mkDefault (false || config.all-langs.enable);
    lsp.servers.qmlls = lib.mkIf config.qt.enable {
      enable = true;
      config = {
        cmd = ["qmlls" "-E"];
      };
    };

    cpp.enable = lib.mkIf config.qt.enable true;

    plugins.treesitter = lib.mkIf config.qt.enable {
      grammarPackages = with config.plugins.treesitter.package.builtGrammars; [
        qmljs
      ];
    };
  };
}
