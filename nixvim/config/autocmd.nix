{
  autoCmd = [
    # 保存时自动格式化
    {
      event = [ "BufWritePre" ];
      pattern = "*";
      command = "lua vim.lsp.buf.format()";
    }
    # 进入插入模式时短暂高亮所在行，退出时取消
    {
      event = [ "InsertEnter" ];
      pattern = "*";
      command = "set cursorline";
    }
    {
      event = [ "InsertLeave" ];
      pattern = "*";
      command = "set nocursorline";
    }

    # 回到上次编辑的位置（记住上次光标位置）
    {
      event = [ "BufReadPost" ];
      pattern = "*";
      command = ''
        if line("'\"") > 1 && line("'\"") <= line("$") | execute "normal! g'\"" | endif
      '';
    }

    # 终端模式自动进入插入模式
    {
      event = [ "TermOpen" ];
      pattern = "*";
      command = "startinsert";
    }

    # 退出终端模式时回到普通模式
    {
      event = [ "TermLeave" ];
      pattern = "*";
      command = "stopinsert";
    }

    # 窗口大小改变时自动等分化分屏
    {
      event = [ "VimResized" ];
      pattern = "*";
      command = "wincmd =";
    }
  ];
}
