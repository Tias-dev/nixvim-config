{
  config,
  lib,
  pkgs,
  ...
}: let
  sql-formatter-substituted = pkgs.writeShellScriptBin "sql-formatter-wrapped" ''
    sed 's/@/__dog_substituter__/g' | ${lib.getExe pkgs.sql-formatter} -l postgresql | sed 's/__dog_substituter__/@/g'
  '';
in {
  plugins.conform-nvim = lib.mkIf config.sql.enable {
    settings = {
      formatters_by_ft = {
        sql = ["sql-formatter"];
      };
      formatters = {
        sql-formatter = lib.mkIf config.sql.enable {
          command = "${lib.getExe sql-formatter-substituted}";
        };
      };
    };
  };
}
