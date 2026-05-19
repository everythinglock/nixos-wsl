{
  plugins.noice = {
    enable = true;
    lazyLoad.settings.event = "DeferredUIEnter";
    settings = {
      lsp = {
        hover.enabled = true;
        signature.enabled = true;
        override = {
          "vim.lsp.handlers[\"textDocument/hover\"]" = true;
          "vim.lsp.handlers[\"textDocument/signatureHelp\"]" = true;
        };
      };
      presets = {
        bottom_search = true;
        command_palette = true;
        long_message_to_split = true;
        inc_rename = false;
        lsp_doc_border = true;
      };
    };
  };
  keymaps = [
    {
      key = "<leader>nm";
      mode = "n";
      action = "<cmd>NoiceSnacks<cr>";
      options.desc = "Noice Messages";
    }
    {
      key = "<leader>nl";
      mode = "n";
      action = "<cmd>NoiceLast<cr>";
      options.desc = "Noice Last";
    }
    {
      key = "<leader>nh";
      mode = "n";
      action = "<cmd>NoiceHistory<cr>";
      options.desc = "Noice History";
    }
  ];
}
