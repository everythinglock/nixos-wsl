{
  plugins.snacks = {
    enable = true;

    settings = {
      explorer.enabled = true;
      picker.enabled = true;

      dashboard = {
        enabled = true;
        sections = [
          { section = "header"; }
          { section = "keys"; gap = 1; padding = 1; }
        ];
        preset = {
          keys = [
            { icon = " "; key = "n"; desc = "New file"; action = ":ene | startinsert"; }
            { icon = " "; key = "f"; desc = "Find file"; action.__raw = "function() Snacks.picker.files() end"; }
            { icon = " "; key = "g"; desc = "Find text"; action.__raw = "function() Snacks.picker.grep() end"; }
            { icon = " "; key = "r"; desc = "Recent files"; action.__raw = "function() Snacks.picker.recent() end"; }
            { icon = " "; key = "q"; desc = "Quit"; action = ":qa"; }
          ];
        };
      };

      notifier.enabled = true;
      indent.enabled = true;
      input.enabled = true;
      scroll.enabled = true;
      statuscolumn.enabled = true;
      bigfile.enabled = true;
      quickfile.enabled = true;
      words.enabled = true;
      zen.enabled = true;
    };
  };

  # ---------- Snacks 全局快捷键 ----------
  keymaps = [
    {
      key = "<leader>ff";
      mode = "n";
      action.__raw = "function() Snacks.picker.files() end";
      options.desc = "Find files (Snacks)";
    }
    {
      key = "<leader>fg";
      mode = "n";
      action.__raw = "function() Snacks.picker.grep() end";
      options.desc = "Find text (Snacks)";
    }
    {
      key = "<leader>fr";
      mode = "n";
      action.__raw = "function() Snacks.picker.recent() end";
      options.desc = "Recent files (Snacks)";
    }
    {
      key = "<leader>fb";
      mode = "n";
      action.__raw = "function() Snacks.picker.buffers() end";
      options.desc = "Find buffers (Snacks)";
    }
    {
      key = "<leader>fh";
      mode = "n";
      action.__raw = "function() Snacks.picker.help() end";
      options.desc = "Help tags (Snacks)";
    }
    {
      key = "<leader>fk";
      mode = "n";
      action.__raw = "function() Snacks.picker.keymaps() end";
      options.desc = "Keymaps (Snacks)";
    }
    {
      key = "<leader>fe";
      mode = "n";
      action.__raw = "function() Snacks.explorer() end";
      options.desc = "File explorer (Snacks)";
    }
    {
      key = "<leader>fz";
      mode = "n";
      action.__raw = "function() Snacks.zen() end";
      options.desc = "Toggle zen mode (Snacks)";
    }
  ];
}
