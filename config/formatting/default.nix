{
  keyLib,
  pkgs,
  lib,
  config,
  ...
}: {
  options = {
    format.on_save.enable = lib.mkEnableOption "format on save";
  };
  config = {
    format.on_save.enable = lib.mkDefault true;
    plugins.conform-nvim = {
      enable = true;
      settings =
        {
          formatters_by_ft =
            {
              "_" = [
                "trim_whitespace"
                "trim_newlines"
              ];
            }
            // rec {
              json = ["prettier"];
              yaml = json;
              xml = json;
            }
            // rec {
              xml = ["prettier"];
              javascript = xml;
              javascriptreact = xml;
              typescript = xml;
              typescriptreact = xml;
              css = xml;
              html = xml;
            };
        }
        // (lib.optionalAttrs config.format.on_save.enable {
          format_on_save = {
            lsp_format = "fallback";
            timeout_ms = 500;
          };
          format_after_save = {
            lsp_format = "fallback";
          };
        });
    };

    keymaps = [
      (keyLib.baseDesc "<leader>cf" ''<cmd>lua require("conform").format()<cr>'' "Format code")
    ];

    extraPackages = with pkgs; [prettier];
  };
}
