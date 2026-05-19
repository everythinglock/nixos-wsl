{
  plugins.luasnip.enable = true;

  plugins.blink-cmp = {
    enable = true;
    settings = {
      completion = {
        menu.border = "rounded";
        documentation = {
          window.border = "rounded";
        };
      };
      keymap = {
        preset = "none";
        # 自定义键映射
        "<C-n>" = [
          "select_next"
          "fallback"
        ];
        "<C-p>" = [
          "select_prev"
          "fallback"
        ];
        "<C-e>" = [ "hide" ];
        "<C-space>" = [ "show" ]; # 手动触发补全
        "<C-y>" = [ "accept" ]; # 专门用来“上屏”的键
        # 回车：blink 完全不处理，直接交给 Neovim 换行
        "<CR>" = [ "fallback" ];
        "<Tab>" = [
          "snippet_forward"
          "fallback"
        ];
        "<S-Tab>" = [
          "snippet_backward"
          "fallback"
        ];
      };

      # 补全源
      sources.default = [
        "path"
        "snippets"
        "lsp"
        "buffer"
      ];
      snippets.preset = "luasnip";
    };
  };
}
