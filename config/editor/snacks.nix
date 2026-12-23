{
  keyLib,
  lib,
  ...
}: {
  plugins.snacks = {
    enable = true;
    settings = {
      bigfile.enable = true;
      indent.enable = true;
      scope.enable = true;
      dim.enable = true;
      zen.enable = true;
    };
  };
  keymaps = [
    (keyLib.baseDesc "<leader>ud" (lib.nixvim.mkRaw "function() if Snacks.dim.enabled() then Snacks.dim.disable() else Snacks.dim.enable() end end") "Toggle dim")
    (keyLib.baseDesc "<leader>uz" "<cmd>lua Snacks.zen.zen()<CR>" "Toggle zen")
    (keyLib.baseDesc "<leader>uZ" "<cmd>lua Snacks.zen.zoom()<CR>" "Toggle Zoom")
  ];
}
