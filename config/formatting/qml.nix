{
  config,
  lib,
  pkgs,
  ...
}: {
  autoCmd = lib.mkIf config.qt.enable [
    {
      event = "FileType";
      pattern = ["qml"];
      callback = {
        __raw = ''
          function(args)
            vim.schedule(function()
              if vim.api.nvim_buf_is_valid(args.buf) then
                vim.bo[args.buf].indentexpr = ""
              end
            end)
          end
        '';
      };
    }
  ];
  plugins.conform-nvim = lib.mkIf config.qt.enable {
    settings = {
      formatters_by_ft = {
        qml = ["qmlformat"];
      };
    };
  };
  extraPackages = with pkgs; [kdePackages.qtdeclarative];
}
