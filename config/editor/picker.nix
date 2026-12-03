{keyLib, ...}: {
  plugins.snacks = {
    settings.picker.enable = true;
  };
  keymaps = with keyLib; [
    (baseDesc "<leader>ff" "<cmd>lua Snacks.picker.files()<cr>" "Find files")
    (baseDesc "<leader>fb" "<cmd>lua Snacks.picker.buffers()<cr>" "Find buffers")
    (baseDesc "<leader>fB" "<cmd>lua Snacks.picker.buffers({hidden = true, nofile = true})<cr>" "Find buffers (all)")

    (baseDesc "<leader>fr" "<cmd>lua Snacks.picker.recent({filter = {cwd = true}})<cr>" "Recent (cwd)")
    (baseDesc "<leader>fR" "<cmd>lua Snacks.picker.recent()<cr>" "Recent")

    (baseDesc "<leader>sc" "<cmd>lua Snacks.picker.commands()<cr>" "Search commands")
    (baseDesc "<leader>sC" "<cmd>lua Snacks.picker.command_history()<cr>" "Search command history")
    (baseDesc "<leader>sk" "<cmd>lua Snacks.picker.keymaps()<cr>" "Search keymaps")
    (baseDesc "<leader>sg" "<cmd>lua Snacks.picker.grep()<cr>" "Grep")
    (baseDesc "<leader>sw" "<cmd>lua Snacks.picker.grep_word()<cr>" "Grep current word")
    (baseDesc "<leader>sd" "<cmd>lua Snacks.picker.diagnostics()<cr>" "Search diagnostics")
    (baseDesc "<leader>sD" "<cmd>lua Snacks.picker.diagnostics_buffer()<cr>" "Search buffer diagnostics")

    (baseDesc "<leader>ss" "<cmd>lua Snacks.picker.lsp_symbols()<cr>" "Lsp symbols")
    (baseDesc "<leader>sS" "<cmd>lua Snacks.picker.lsp_workspace_symbols()<cr>" "Lsp workspace symbols")
    (baseDesc "<leader>sR" "<cmd>lua Snacks.picker.resume()<cr>" "Restore last search")
    (baseDesc "<leader>sr" "<cmd>lua Snacks.picker.registers()<cr>" "Search registers")

    (baseDesc "<leader>sb" "<cmd>lua Snacks.picker.lines()<cr>" "Pick buffer lines")
    (baseDesc "<leader>sB" "<cmd>lua Snacks.picker.grep_buffers()<cr>" "Grep opened buffers")
    (baseDesc "gr" "<cmd>lua Snacks.picker.lsp_references()<cr>" "Goto references")
  ];
}
