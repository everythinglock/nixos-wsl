{ pkgs, username, ... }:   # 标准模块格式，接收 pkgs, lib, config 等参数

{
  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "25.11";
  nixpkgs.config = { allowUnfree = true; };

  imports = [
    ./shell.nix
    ./nixvim.nix
  ];

  home.packages = with pkgs; [
    curl
    git

    neovim
    nodejs

    wget
  ];
}
