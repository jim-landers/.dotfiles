{
  flake.modules.homeManager.clangd =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.clang-tools ];
    };
}
