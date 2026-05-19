let
  inherit (import ./settings.nix) lsp;
in
{
  plugins.lsp = {
    enable = true;
    inlayHints = true;
    servers = {
      ${lsp.c}.enable = true;
      ${lsp.lua}.enable = true;
      ${lsp.nil}.enable = true;
      ${lsp.python}.enable = true;
    };
    keymaps.lspBuf = {
      "gd" = "definition";
      "gD" = "references";
      "gt" = "type_definition";
      "gi" = "implementation";
      "K" = "hover";
    };
  };
}
