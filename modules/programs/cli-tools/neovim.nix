# TODO: look into creating a nixpkgs overlay at the host level to expose pkgs.unstable,
# which would remove the need for inputs here and the separate nixpkgs import.
{ inputs, ... }:
{
  flake.modules.homeManager.neovim =
    { config, pkgs, ... }:
    let
      pkgs-unstable = import inputs.nixpkgs { inherit (pkgs) system; };
    in
    {
      home.packages = [ pkgs-unstable.neovim ];

      xdg.configFile."nvim".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.dotfiles/.config/nvim";
    };
}
