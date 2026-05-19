{
  plugins.nvim-autopairs = {
    enable = true;
    lazyLoad.settings.event = "DeferredUIEnter";
    settings = {
      disable_filetype = [
        "TelescopePrompt"
        "vim"
      ];
    };
  };
}
