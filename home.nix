{ pkgs, username, ... }:

{
  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "25.11";
  };
  nixpkgs.config = { allowUnfree = true; };

  imports = [
    ./shell.nix
    ./nixvim/init.nix
  ];

  home.packages = with pkgs; [
    curl
    git

    nodejs

    python3

    wget
  ];
}
