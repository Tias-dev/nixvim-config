{
  lib,
  config,
  pkgs,
  ...
}: {
  options.arduino.enable = lib.mkEnableOption "Arduino support";
  config = {
    arduino.enable = lib.mkDefault (false || config.all-langs.enable);
    lsp.servers.arduino_language_server = lib.mkIf config.arduino.enable {
      enable = true;
      config = {
        capabilities = {
          textDocument.semanticTokens = lib.nixvim.mkRaw "vim.NIL";
          workspace.semanticTokens = {
            refreshSupport = false;
          };
        };
      };
    };

    cpp.enable = lib.mkIf config.arduino.enable true;

    plugins.treesitter = lib.mkIf config.arduino.enable {
      grammarPackages = with config.plugins.treesitter.package.builtGrammars; [
        arduino
      ];
    };
    extraPackages = lib.mkIf config.arduino.enable (with pkgs; [
      arduino-cli
    ]);
  };
}
