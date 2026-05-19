{
  plugins.none-ls = {
    enable = true;
    sources = {
      diagnostics = {
        # Nix 静态分析
        statix.enable = true;
        # Go 代码质量检查
        golangci_lint.enable = true;
      };
      formatting = {
        # Nix
        nixfmt.enable = true;
        # Go
        gofmt.enable = true;
        goimports.enable = true; # 自动整理 imports
        # Python（使用 Ruff 极速格式化，替代 black/isort）
        black.enable = true;
        # C / C++
        clang_format.enable = true;
        # Rust
        rustfmt.enable = true;
      };
    };
  };
}
