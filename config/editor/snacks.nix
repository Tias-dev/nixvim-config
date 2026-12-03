{keyLib, ...}: {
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
    (keyLib.baseDesc "<leader>ud" "<cmd>lua Snacks.dim()<CR>" "Toggle dim")
    (keyLib.baseDesc "<leader>uz" "<cmd>lua Snacks.zen()<CR>" "Toggle zen")
  ];
}
