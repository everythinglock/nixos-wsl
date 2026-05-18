{
  plugins.blink-cmp = {
    enable = true;

    settings = {
      sources = {
        default = [ "lsp" "path" "buffer" "snippets" ];
      };

      keymap = {
        preset = "default";
      };

      appearance = {
        use_nvim_cmp_as_default = false;
        nerd_font_variant = "mono";
      };

      completion = {
        documentation = {
          auto_show = true;
          auto_show_delay_ms = 300;
        };
        ghost_text = {
          enabled = true;
        };
      };
    };
  };

  # 片段引擎 + 预置片段库
  plugins.luasnip.enable = true;
  plugins.friendly-snippets.enable = true;

  # 全局快捷键
  keymaps = [
    {
      key = "<C-Space>";
      mode = "i";
      action = "<cmd>lua require('blink.cmp').complete()<cr>";
      options.desc = "Trigger completion";
    }
    {
      key = "<C-e>";
      mode = "i";
      action = "<cmd>lua require('blink.cmp').cancel()<cr>";
      options.desc = "Cancel completion";
    }
    {
      key = "<C-k>";
      mode = "i";
      action = "<cmd>lua vim.lsp.buf.signature_help()<cr>";
      options.desc = "Signature help";
    }
  ];
}
