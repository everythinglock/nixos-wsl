{
  programs.nixvim = {
    enable = true;
    imports = [
      ./config
      ./plugins
    ];

    # 可选的 vi/vim 别名，让它们指向 nvim
    viAlias = true;
    vimAlias = true;
  };
}
