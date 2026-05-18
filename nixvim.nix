# home.nix
{ config, pkgs, ... }:

{
  programs.nixvim = {
    enable = true;

    # ── 基础编辑器设置 ─────────────────────
    opts = {
      number = true;           # 显示行号
      relativenumber = true;   # 相对行号
      shiftwidth = 2;
      tabstop = 2;
      expandtab = true;        # 将 tab 转换为空格
      smartindent = true;
      wrap = false;
      swapfile = false;
      undofile = true;         # 持久撤销
      hlsearch = false;
      incsearch = true;
      termguicolors = true;
      scrolloff = 8;
      signcolumn = "yes";
      updatetime = 50;
    };

    # ── 主题（类似 kickstart 的 tokyonight）──
    colorschemes.tokyonight.enable = true;

    # ── 键位映射（部分使用 which-key 增强可发现性）──
    plugins.which-key.enable = true;

    keymaps = [
      # 快速保存
      {
        mode = "n";
        key = "<leader>w";
        action = "<cmd>w<CR>";
        options.desc = "Save file";
      }
      # 退出
      {
        mode = "n";
        key = "<leader>q";
        action = "<cmd>q<CR>";
        options.desc = "Quit";
      }
      # 移动分屏窗口
      {
        mode = "n";
        key = "<C-h>";
        action = "<C-w>h";
        options.desc = "Go to left window";
      }
      {
        mode = "n";
        key = "<C-j>";
        action = "<C-w>j";
        options.desc = "Go to lower window";
      }
      {
        mode = "n";
        key = "<C-k>";
        action = "<C-w>k";
        options.desc = "Go to upper window";
      }
      {
        mode = "n";
        key = "<C-l>";
        action = "<C-w>l";
        options.desc = "Go to right window";
      }
    ];

    # ── 插件：Telescope 模糊查找 ──────────
    plugins.telescope = {
      enable = true;
      keymaps = {
        # 查找文件
        "<leader>ff" = "find_files";
        # 查找文本（需要 ripgrep）
        "<leader>fg" = "live_grep";
        # 查找缓冲区
        "<leader>fb" = "buffers";
        # 查找帮助
        "<leader>fh" = "help_tags";
      };
    };

    # ── 插件：Treesitter 语法高亮 ─────────
    plugins.treesitter = {
      enable = true;
      settings = {
        highlight.enable = true;
        indent.enable = true;
      };
    };

    # ── 插件：LSP 与补全 ─────────────────
    plugins.lsp = {
      enable = true;
      servers = {
        # 示例：启用几个常见语言服务器
        lua_ls.enable = true;      # Lua
        nil_ls.enable = true;      # Nix
        pyright.enable = true;     # Python（需安装）
        rust_analyzer.enable = true; # Rust（需安装）
        # 更多服务器参考 nixvim 文档
      };
    };

    # nvim-cmp 自动补全（LSP 源、缓冲区、路径）
    plugins.cmp = {
      enable = true;
      autoEnableSources = true;
      settings = {
        sources = [
          { name = "nvim_lsp"; }
          { name = "path"; }
          { name = "buffer"; }
        ];
        mapping = {
          "<CR>" = "cmp.mapping.confirm({ select = true })";
          "<Tab>" = "cmp.mapping.select_next_item()";
          "<S-Tab>" = "cmp.mapping.select_prev_item()";
          "<C-d>" = "cmp.mapping.scroll_docs(-4)";
          "<C-f>" = "cmp.mapping.scroll_docs(4)";
          "<C-e>" = "cmp.mapping.abort()";
        };
      };
    };

    # ── 其他常用插件 ─────────────────────
    # 自动配对括号
    plugins.nvim-autopairs.enable = true;
    # 注释工具
    plugins.comment.enable = true;
    # Git 行内提示
    plugins.gitsigns.enable = true;
  };
}
