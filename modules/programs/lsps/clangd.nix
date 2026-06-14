{
  flake.modules.homeManager.clangd =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.clang-tools ];

      home.file.".clang-format".text = ''
        ---
        IndentWidth: 4
      '';
    };
}
