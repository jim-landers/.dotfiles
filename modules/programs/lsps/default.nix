{ inputs, ... }:
{
  flake.modules.homeManager.lsps =
    { ... }:
    {
      imports = with inputs.self.modules.homeManager; [
        nixd
        basedpyright
        clangd
      ];
    };
}
