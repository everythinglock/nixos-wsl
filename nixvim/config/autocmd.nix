{
  autoCmd = [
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

    # 保存文件时自动删除行尾空格（对所有文件，可指定例外）
    {
      event = [ "BufWritePre" ];
      pattern = "*";
      command = ''%s/\s\+$//e'';
    }

    # 回到上次编辑的位置（记住上次光标位置）
    {
      event = [ "BufReadPost" ];
      pattern = "*";
      command = ''
        if line("'\"") > 1 && line("'\"") <= line("$") | execute "normal! g'\"" | endif
      '';
    }

    # 高亮 yank 区域（复制时短暂闪烁）
    {
      event = [ "TextYankPost" ];
      pattern = "*";
      callback.__raw = ''
        function()
          vim.highlight.on_yank({ higroup = "Visual", timeout = 150 })
        end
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
