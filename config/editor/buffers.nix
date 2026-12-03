{keyLib, ...}: {
  keymaps = [
    (keyLib.baseDesc "<leader>Pb" "<cmd>GetBufferBaseName<cr>" "(buffer) Name")
    (keyLib.baseDesc "<leader>PB" "<cmd>GetBufferAbsPath<cr>" "(buffer) AbsPath")
    (keyLib.baseDesc "<leader>Pl" "<cmd>GetBufferBaseNameAndLine<cr>" "(buffer) Name + Line")
    (keyLib.baseDesc "<leader>PL" "<cmd>GetBufferAbsPathAndLine<cr>" "(buffer) AbsPath + Line")
  ];
  plugins.mini-clue.settings.clues = [
    {
      mode = "n";
      keys = "<leader>P";
      desc = "+Print";
    }
  ];
}
