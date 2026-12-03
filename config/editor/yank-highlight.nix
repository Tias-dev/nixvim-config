{keyLib, ...}: {
  plugins.yanky = {
    enable = true;
    lazyLoad.settings = {
      event = "DeferredUIEnter";
    };
    settings = {
      highlight = {
        on_put = true;
        on_yank = true;
        timer = 150;
      };
      preserve_cursor_position = {
        enabled = true;
      };
    };
  };
  keymaps = [
    (keyLib.base "p" "<Plug>(YankyPutAfter)")
    (keyLib.base "P" "<Plug>(YankyPutBefore)")
    (keyLib.base "gp" "<Plug>(YankyGPutAfter)")
    (keyLib.base "gP" "<Plug>(YankyGPutBefore)")

    (keyLib.base "<c-p>" "<Plug>(YankyPreviousEntry)")
    (keyLib.base "<c-n>" "<Plug>(YankyNextEntry)")
    (keyLib.baseDesc "<leader>p" "<cmd>lua Snacks.picker.yanky()<cr>" "Open yank history")
  ];
}
