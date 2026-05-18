{
  plugins.lsp = {
    enable = true;

# ---------- 服务器（示例）----------
    servers = {
      nil_ls.enable = true;           # Nix
        lua_ls.enable = true;           # Lua
        rust_analyzer = {               # rust
          enable = true;    
          installRustc = true;
          installCargo = true;
        };
      pyright.enable = true;          # Python
        ts_ls.enable = true;            # TypeScript/JavaScript
        html.enable = true;
      cssls.enable = true;
      jsonls.enable = true;
      yamlls.enable = true;
      bashls.enable = true;
      marksman.enable = true;         # Markdown
    };

# ---------- 诊断显示选项 ----------
    diagnostics = {
      virtual_text = true;
      signs = true;
      underline = true;
      update_in_insert = false;
    };
  };

# ---------- LSP 快捷键（模仿你提供的格式）----------
  keymaps = [
# ----- 定义跳转 -----
  {
    key = "gd";
    mode = "n";
    action = "<cmd>lua vim.lsp.buf.definition()<cr>";
    options.desc = "Go to definition";
  }
  {
    key = "gr";
    mode = "n";
    action = "<cmd>lua vim.lsp.buf.references()<cr>";
    options.desc = "Go to references";
  }
  {
    key = "gi";
    mode = "n";
    action = "<cmd>lua vim.lsp.buf.implementation()<cr>";
    options.desc = "Go to implementation";
  }
  {
    key = "K";
    mode = "n";
    action = "<cmd>lua vim.lsp.buf.hover()<cr>";
    options.desc = "Hover documentation";
  }
  {
    key = "<leader>rn";
    mode = "n";
    action = "<cmd>lua vim.lsp.buf.rename()<cr>";
    options.desc = "Rename symbol";
  }
  {
    key = "<leader>ca";
    mode = [ "n" "v" ];
    action = "<cmd>lua vim.lsp.buf.code_action()<cr>";
    options.desc = "Code action";
  }

# ----- 诊断跳转：全局 -----
  {
    key = "[d";
    mode = "n";
    action = "<cmd>lua vim.diagnostic.goto_prev()<cr>";
    options.desc = "Previous diagnostic";
  }
  {
    key = "]d";
    mode = "n";
    action = "<cmd>lua vim.diagnostic.goto_next()<cr>";
    options.desc = "Next diagnostic";
  }

# ----- 诊断跳转：仅警告 -----
  {
    key = "[w";
    mode = "n";
    action = "<cmd>lua vim.diagnostic.goto_prev({ severity = vim.diagnostic.severity.WARN })<cr>";
    options.desc = "Previous warning";
  }
  {
    key = "]w";
    mode = "n";
    action = "<cmd>lua vim.diagnostic.goto_next({ severity = vim.diagnostic.severity.WARN })<cr>";
    options.desc = "Next warning";
  }

# ----- 诊断跳转：仅错误 -----
  {
    key = "[e";
    mode = "n";
    action = "<cmd>lua vim.diagnostic.goto_prev({ severity = vim.diagnostic.severity.ERROR })<cr>";
    options.desc = "Previous error";
  }
  {
    key = "]e";
    mode = "n";
    action = "<cmd>lua vim.diagnostic.goto_next({ severity = vim.diagnostic.severity.ERROR })<cr>";
    options.desc = "Next error";
  }

# 将诊断发送到 location list（可选）
  {
    key = "<leader>qf";
    mode = "n";
    action = "<cmd>lua vim.diagnostic.setloclist()<cr>";
    options.desc = "Send diagnostics to location list";
  }
  ];
}
